import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ReadingListService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // 1. Yeni Liste Oluştur
  Future<void> createList(String listName, String description,
      {bool isPublic = true}) async {
    final user = _auth.currentUser;
    if (user == null) return;

    await _firestore.collection('reading_lists').add({
      'name': listName,
      'description': description,
      'creatorId': user.uid,
      'creatorName': user.displayName ?? 'Anonim',
      'storyIds': [],
      'coverUrl': null,
      'isPublic': isPublic,
      'likes': 0,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> toggleStoryInList(
      String listId, String storyId, bool add) async {
    if (add) {
      await _firestore.collection('reading_lists').doc(listId).update({
        'storyIds': FieldValue.arrayUnion([storyId])
      });
    } else {
      await _firestore.collection('reading_lists').doc(listId).update({
        'storyIds': FieldValue.arrayRemove([storyId])
      });
    }
  }

  Stream<QuerySnapshot> getUserLists() {
    final user = _auth.currentUser;
    if (user == null) return const Stream.empty();

    return _firestore
        .collection('reading_lists')
        .where('creatorId', isEqualTo: user.uid)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }
}
