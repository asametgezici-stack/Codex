import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Service class for managing emoji reactions on story chapters
class ReactionService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  /// Available emoji reactions
  static const List<String> availableEmojis = ['😍', '🔥', '😢', '😱', '❤️', '😂', '👏', '🤯'];
  
  /// Add or update a reaction for a specific paragraph atomically.
  Future<void> addReaction({
    required String storyId,
    required String chapterId,
    required String emoji,
    required int paragraphIndex,
  }) async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return;

    final chapterRef = _firestore
        .collection('stories')
        .doc(storyId)
        .collection('chapters')
        .doc(chapterId);
    final reactionRef =
        chapterRef.collection('reactions').doc('${userId}_$paragraphIndex');

    await _firestore.runTransaction((tx) async {
      final existingSnap = await tx.get(reactionRef);
      final previousEmoji = existingSnap.data()?['emoji'] as String?;

      if (previousEmoji == emoji) return;

      tx.set(reactionRef, {
        'userId': userId,
        'emoji': emoji,
        'paragraphIndex': paragraphIndex,
        'timestamp': FieldValue.serverTimestamp(),
      });

      final chapterUpdates = <String, dynamic>{
        'reactionStats.$emoji': FieldValue.increment(1),
      };
      if (previousEmoji != null && previousEmoji.isNotEmpty) {
        chapterUpdates['reactionStats.$previousEmoji'] =
            FieldValue.increment(-1);
      } else {
        chapterUpdates['totalReactions'] = FieldValue.increment(1);
      }
      tx.update(chapterRef, chapterUpdates);
    });
  }
  
  /// Remove a reaction
  Future<void> removeReaction({
    required String storyId,
    required String chapterId,
    required int paragraphIndex,
  }) async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return;
    
    final reactionRef = _firestore
        .collection('stories')
        .doc(storyId)
        .collection('chapters')
        .doc(chapterId)
        .collection('reactions')
        .doc('${userId}_$paragraphIndex');
    
    final doc = await reactionRef.get();
    if (doc.exists) {
      final emoji = doc.data()?['emoji'] as String?;
      await reactionRef.delete();
      if (emoji != null) {
        await _updateReactionStats(storyId, chapterId, emoji, -1);
      }
    }
  }
  
  /// Get user's reaction for a specific paragraph
  Future<String?> getUserReaction({
    required String storyId,
    required String chapterId,
    required int paragraphIndex,
  }) async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return null;
    
    final doc = await _firestore
        .collection('stories')
        .doc(storyId)
        .collection('chapters')
        .doc(chapterId)
        .collection('reactions')
        .doc('${userId}_$paragraphIndex')
        .get();
    
    return doc.data()?['emoji'] as String?;
  }
  
  /// Stream reactions for a paragraph
  Stream<Map<String, int>> streamParagraphReactions({
    required String storyId,
    required String chapterId,
    required int paragraphIndex,
    int limit = 100,
  }) {
    return _firestore
        .collection('stories')
        .doc(storyId)
        .collection('chapters')
        .doc(chapterId)
        .collection('reactions')
        .where('paragraphIndex', isEqualTo: paragraphIndex)
        .limit(limit)
        .snapshots()
        .map((snapshot) {
          final counts = <String, int>{};
          for (var doc in snapshot.docs) {
            final emoji = doc.data()['emoji'] as String?;
            if (emoji != null) {
              counts[emoji] = (counts[emoji] ?? 0) + 1;
            }
          }
          return counts;
        });
  }
  
  /// Stream reactions for a chapter (grouped by paragraph, bounded to avoid unbounded doc reads)
  Stream<Map<int, Map<String, int>>> streamChapterReactions({
    required String storyId,
    required String chapterId,
    int limit = 120,
  }) {
    return _firestore
        .collection('stories')
        .doc(storyId)
        .collection('chapters')
        .doc(chapterId)
        .collection('reactions')
        .limit(limit)
        .snapshots()
        .map((snapshot) {
          final paragraphReactions = <int, Map<String, int>>{};
          for (var doc in snapshot.docs) {
            final data = doc.data();
            final paragraphIndex = data['paragraphIndex'] as int?;
            final emoji = data['emoji'] as String?;
            if (paragraphIndex != null && emoji != null) {
              paragraphReactions[paragraphIndex] ??= {};
              paragraphReactions[paragraphIndex]![emoji] = 
                  (paragraphReactions[paragraphIndex]![emoji] ?? 0) + 1;
            }
          }
          return paragraphReactions;
        });
  }
  
  /// Get top reactions for a chapter
  Future<Map<String, int>> getChapterTopReactions({
    required String storyId,
    required String chapterId,
  }) async {
    final doc = await _firestore
        .collection('stories')
        .doc(storyId)
        .collection('chapters')
        .doc(chapterId)
        .get();
    
    final reactionStats = doc.data()?['reactionStats'] as Map<String, dynamic>?;
    if (reactionStats == null) return {};
    
    return reactionStats
        .map((key, value) => MapEntry(key, (value as num?)?.toInt() ?? 0));
  }
  
  /// Update reaction statistics
  Future<void> _updateReactionStats(
    String storyId,
    String chapterId,
    String emoji,
    int delta,
  ) async {
    await _firestore
        .collection('stories')
        .doc(storyId)
        .collection('chapters')
        .doc(chapterId)
        .update({
          'reactionStats.$emoji': FieldValue.increment(delta),
          'totalReactions': FieldValue.increment(delta),
        });
  }
}
