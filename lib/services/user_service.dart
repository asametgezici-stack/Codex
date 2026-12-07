import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class UserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Singleton pattern
  static final UserService instance = UserService._();
  UserService._();

  static String _trLower(String input) {
    return input
        .trim()
        .replaceAll('İ', 'i')
        .replaceAll('I', 'ı')
        .toLowerCase()
        .replaceAll('\u0307', '');
  }

  static String _foldSearch(String input) {
    return _trLower(input)
        .replaceAll('ı', 'i')
        .replaceAll('ş', 's')
        .replaceAll('ğ', 'g')
        .replaceAll('ü', 'u')
        .replaceAll('ö', 'o')
        .replaceAll('ç', 'c')
        .replaceAll('â', 'a')
        .replaceAll('î', 'i')
        .replaceAll('û', 'u');
  }

  static int _matchScore(Map<String, dynamic> data, String rawNoAt) {
    final qLower = _trLower(rawNoAt);
    final qFold = _foldSearch(rawNoAt);
    if (qFold.isEmpty) return 0;

    final name = (data['name'] ?? data['displayName'] ?? '').toString().trim();
    final username =
        (data['username'] ?? '').toString().trim().replaceFirst(RegExp(r'^@+'), '');
    final title = (data['title'] ?? '').toString().trim();

    if (name.isEmpty && username.isEmpty) return 0;

    final nameLower = _trLower(name);
    final nameFold = _foldSearch(name);
    final userLower = _trLower(username);
    final userFold = _foldSearch(username);
    final titleFold = _foldSearch(title);

    int score = 0;

    // Exact matches
    if (userLower == qLower || userFold == qFold) {
      score += 140;
    } else if (nameLower == qLower || nameFold == qFold) {
      score += 130;
    } else {
      // Prefix matches
      if (userLower.startsWith(qLower) || userFold.startsWith(qFold)) {
        score += 95;
      }
      if (nameLower.startsWith(qLower) || nameFold.startsWith(qFold)) {
        score += 85;
      }
      // Word-boundary matches inside multi-word display names
      final words = nameFold.split(RegExp(r'[\s._-]+'));
      if (words.any((w) => w.startsWith(qFold))) {
        score += 60;
      }
      // Substring matches
      if (score == 0) {
        if (userFold.contains(qFold)) {
          score += 45;
        } else if (nameFold.contains(qFold)) {
          score += 40;
        } else if (titleFold.isNotEmpty && titleFold.contains(qFold)) {
          score += 20;
        }
      }
    }

    if (score == 0) return 0;

    // Quality tie-breakers
    if (data['isVerified'] == true) score += 8;
    if (data['isFounder'] == true) score += 4;
    final followers = (data['followerCount'] as num?)?.toInt() ??
        (data['followers'] as num?)?.toInt() ??
        ((data['stats'] is Map)
            ? ((data['stats']['followers'] as num?)?.toInt() ?? 0)
            : 0);
    if (followers > 0) {
      score += (followers > 1000 ? 6 : (followers > 100 ? 4 : 2));
    }
    return score;
  }

  static bool _isValidSearchableUser(Map<String, dynamic> data) {
    if (data['isDeleted'] == true || data['deleted'] == true) return false;
    final name = (data['name'] ?? data['displayName'] ?? '').toString().trim();
    final username =
        (data['username'] ?? '').toString().trim().replaceFirst(RegExp(r'^@+'), '');
    if (name.isEmpty && username.isEmpty) return false;
    return true;
  }

  /// Multi-strategy case-insensitive & Turkish-accent-tolerant user search.
  /// Searches `name`, `name_lowercase`, `username`, `username_lowercase`,
  /// `keywords`, broad `users` scan (when signed in) and public `user_stats`
  /// fallback (so guests and zero-view readers are always searchable).
  Future<List<Map<String, dynamic>>> searchUsers(
    String query, {
    String? excludeUid,
    int limit = 30,
  }) async {
    final trimmed = query.trim();
    final rawNoAt = trimmed.replaceFirst(RegExp(r'^@+'), '').trim();
    final trLower = _trLower(rawNoAt);
    final rawLower = rawNoAt.toLowerCase();
    if (trLower.isEmpty) return [];

    final bool isSignedIn = FirebaseAuth.instance.currentUser != null;
    final Map<String, Map<String, dynamic>> mergedById = {};

    void ingestDoc(String id, Map<String, dynamic> raw, {bool preferOverride = false}) {
      if (excludeUid != null && excludeUid.isNotEmpty && id == excludeUid) return;
      final copy = Map<String, dynamic>.from(raw)..['uid'] = id;
      if (!_isValidSearchableUser(copy)) return;
      final existing = mergedById[id];
      if (existing == null || preferOverride) {
        mergedById[id] = {
          if (existing != null) ...existing,
          ...copy,
          'uid': id,
        };
      } else {
        // Fill in any missing fields (e.g., totalViews/username) without clobbering primary users data
        mergedById[id] = {
          ...copy,
          ...existing,
          'uid': id,
        };
      }
    }

    Future<QuerySnapshot<Map<String, dynamic>>?> safeGet(
      Query<Map<String, dynamic>> q,
    ) async {
      try {
        return await q.get().timeout(const Duration(seconds: 5));
      } catch (e) {
        debugPrint('UserService search sub-query skipped: $e');
        return null;
      }
    }

    final List<Future<void>> tasks = [];

    if (isSignedIn) {
      final usersCol = _firestore.collection('users');
      // 1. Prefix on name_lowercase (Turkish-normalized)
      tasks.add(
        safeGet(
          usersCol
              .orderBy('name_lowercase')
              .where('name_lowercase', isGreaterThanOrEqualTo: trLower)
              .where('name_lowercase', isLessThan: '$trLower\uf8ff')
              .limit(25),
        ).then((snap) {
          if (snap == null) return;
          for (final d in snap.docs) {
            ingestDoc(d.id, d.data(), preferOverride: true);
          }
        }),
      );

      // 2. Prefix on name_lowercase with standard Dart lowercase (in case stored with İ->i\u0307)
      if (rawLower != trLower) {
        tasks.add(
          safeGet(
            usersCol
                .orderBy('name_lowercase')
                .where('name_lowercase', isGreaterThanOrEqualTo: rawLower)
                .where('name_lowercase', isLessThan: '$rawLower\uf8ff')
                .limit(20),
          ).then((snap) {
            if (snap == null) return;
            for (final d in snap.docs) {
              ingestDoc(d.id, d.data(), preferOverride: true);
            }
          }),
        );
      }

      // 3. Prefix on username (plain & with leading @)
      tasks.add(
        safeGet(
          usersCol
              .orderBy('username')
              .where('username', isGreaterThanOrEqualTo: rawNoAt)
              .where('username', isLessThan: '$rawNoAt\uf8ff')
              .limit(25),
        ).then((snap) {
          if (snap == null) return;
          for (final d in snap.docs) {
            ingestDoc(d.id, d.data(), preferOverride: true);
          }
        }),
      );

      if (trLower != rawNoAt) {
        tasks.add(
          safeGet(
            usersCol
                .orderBy('username')
                .where('username', isGreaterThanOrEqualTo: trLower)
                .where('username', isLessThan: '$trLower\uf8ff')
                .limit(25),
          ).then((snap) {
            if (snap == null) return;
            for (final d in snap.docs) {
              ingestDoc(d.id, d.data(), preferOverride: true);
            }
          }),
        );
      }

      // 4. Prefix on username_lowercase (synced/newer docs)
      tasks.add(
        safeGet(
          usersCol
              .orderBy('username_lowercase')
              .where('username_lowercase', isGreaterThanOrEqualTo: trLower)
              .where('username_lowercase', isLessThan: '$trLower\uf8ff')
              .limit(25),
        ).then((snap) {
          if (snap == null) return;
          for (final d in snap.docs) {
            ingestDoc(d.id, d.data(), preferOverride: true);
          }
        }),
      );

      // 5. Keywords array-contains (matches surnames & multi-word name tokens)
      tasks.add(
        safeGet(
          usersCol.where('keywords', arrayContains: trLower).limit(25),
        ).then((snap) {
          if (snap == null) return;
          for (final d in snap.docs) {
            ingestDoc(d.id, d.data(), preferOverride: true);
          }
        }),
      );

      // 6. Broad users pool scan (handles missing name_lowercase, mixed-case usernames,
      //    Turkish diacritic folding & substring matches reliably)
      tasks.add(
        safeGet(usersCol.limit(180)).then((snap) {
          if (snap == null) return;
          for (final d in snap.docs) {
            ingestDoc(d.id, d.data(), preferOverride: true);
          }
        }),
      );
    }

    // 7. Public user_stats pool (always readable even for guests / unauthenticated users)
    tasks.add(
      safeGet(_firestore.collection('user_stats').limit(180)).then((snap) {
        if (snap == null) return;
        for (final d in snap.docs) {
          ingestDoc(d.id, d.data(), preferOverride: false);
        }
      }),
    );

    await Future.wait(tasks);

    final scored = <(Map<String, dynamic>, int)>[];
    for (final entry in mergedById.values) {
      final score = _matchScore(entry, rawNoAt);
      if (score > 0) {
        scored.add((entry, score));
      }
    }
    scored.sort((a, b) => b.$2.compareTo(a.$2));

    return scored.take(limit).map((e) => e.$1).toList();
  }

  /// Fetch a single user's data by their UID
  Future<Map<String, dynamic>?> getUserById(String uid) async {
    try {
      final doc = await _firestore.collection('users').doc(uid).get();
      if (doc.exists) {
        final data = doc.data();
        if (data != null) data['uid'] = doc.id;
        return data;
      }
      return null;
    } catch (e) {
      debugPrint('Error fetching user: $e');
      return null;
    }
  }

  /// Get multiple users by a list of UIDs (chunked by Firestore's 30-item whereIn limit)
  Future<List<Map<String, dynamic>>> getUsersByIds(List<String> uids) async {
    final uniqueIds = uids.where((id) => id.isNotEmpty).toSet().toList();
    if (uniqueIds.isEmpty) return [];

    try {
      final List<Map<String, dynamic>> users = [];
      for (int i = 0; i < uniqueIds.length; i += 30) {
        final chunk = uniqueIds.sublist(i, (i + 30).clamp(0, uniqueIds.length));
        final snapshot = await _firestore
            .collection('users')
            .where(FieldPath.documentId, whereIn: chunk)
            .get();

        for (final doc in snapshot.docs) {
          final data = doc.data();
          data['uid'] = doc.id;
          users.add(data);
        }
      }
      return users;
    } catch (e) {
      debugPrint('Error fetching multiple users: $e');
      return [];
    }
  }
}
