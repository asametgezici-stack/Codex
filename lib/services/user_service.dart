import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class UserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Singleton pattern
  static final UserService instance = UserService._();
  UserService._();

  /// Search users by name or username (case-insensitive search using lowercase fields)
  Future<List<Map<String, dynamic>>> searchUsers(String query) async {
    final cleanQuery = query.trim().toLowerCase();
    if (cleanQuery.isEmpty) return [];

    try {
      // Searching by name_lowercase using prefix matching
      final snapshot = await _firestore
          .collection('users')
          .orderBy('name_lowercase')
          .where('name_lowercase', isGreaterThanOrEqualTo: cleanQuery)
          .where('name_lowercase', isLessThan: '$cleanQuery\uf8ff')
          .limit(20)
          .get();

      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['uid'] = doc.id;
        return data;
      }).toList();
    } catch (e) {
      debugPrint('Error searching users: $e');
      return [];
    }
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
