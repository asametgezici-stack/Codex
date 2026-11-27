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

  /// Get multiple users by a list of UIDs
  Future<List<Map<String, dynamic>>> getUsersByIds(List<String> uids) async {
    if (uids.isEmpty) return [];
    
    try {
      // Firebase whereIn limits to 10-30 items depending on SDK version
      // For co-authors, the list is usually small.
      final snapshot = await _firestore
          .collection('users')
          .where(FieldPath.documentId, whereIn: uids.take(30).toList())
          .get();

      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['uid'] = doc.id;
        return data;
      }).toList();
    } catch (e) {
      debugPrint('Error fetching multiple users: $e');
      return [];
    }
  }
}
