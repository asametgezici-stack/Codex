import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class StoryChoicePoll {
  final String pollId;
  final String question;
  final List<String> options;
  final Map<String, int> votes;
  final int totalVotes;
  final DateTime expiresAt;
  final bool isClosed;
  final String? userVotedOption;

  const StoryChoicePoll({
    required this.pollId,
    required this.question,
    required this.options,
    required this.votes,
    required this.totalVotes,
    required this.expiresAt,
    this.isClosed = false,
    this.userVotedOption,
  });

  // Backward-compatibility getters
  String get optionA => options.isNotEmpty ? options[0] : '';
  String get optionB => options.length > 1 ? options[1] : '';

  int get votesA => votes['0'] ?? votes['A'] ?? 0;
  int get votesB => votes['1'] ?? votes['B'] ?? 0;

  double get percentageA => getPercentage(0);
  double get percentageB => getPercentage(1);

  bool get hasExpired => DateTime.now().isAfter(expiresAt);

  double getPercentage(int index) {
    if (totalVotes <= 0) return 0.0;
    final keyIndex = index.toString();
    final letterKey = index == 0 ? 'A' : index == 1 ? 'B' : index == 2 ? 'C' : 'D';
    final count = votes[keyIndex] ?? votes[letterKey] ?? 0;
    return (count / totalVotes) * 100.0;
  }

  int getVotes(int index) {
    final keyIndex = index.toString();
    final letterKey = index == 0 ? 'A' : index == 1 ? 'B' : index == 2 ? 'C' : 'D';
    return votes[keyIndex] ?? votes[letterKey] ?? 0;
  }

  factory StoryChoicePoll.fromMap(String id, Map<String, dynamic> data, String? currentUserId) {
    final votesMap = data['userVotes'] as Map<String, dynamic>? ?? {};
    final dynamic rawUserVote = currentUserId != null ? votesMap[currentUserId] : null;
    final String? userVote = rawUserVote?.toString();

    final expTimestamp = data['expiresAt'] as Timestamp?;
    final expDate = expTimestamp?.toDate() ?? DateTime.now().add(const Duration(days: 30));

    // Resolve options (supports List or legacy optionA/optionB)
    List<String> resolvedOptions = [];
    if (data['options'] is List) {
      resolvedOptions = (data['options'] as List).map((e) => e.toString().trim()).where((e) => e.isNotEmpty).toList();
    } else if (data['pollOptions'] is List) {
      resolvedOptions = (data['pollOptions'] as List).map((e) => e.toString().trim()).where((e) => e.isNotEmpty).toList();
    }
    if (resolvedOptions.isEmpty) {
      if (data['optionA'] != null) resolvedOptions.add(data['optionA'].toString().trim());
      if (data['optionB'] != null) resolvedOptions.add(data['optionB'].toString().trim());
    }
    if (resolvedOptions.isEmpty) {
      resolvedOptions = ['Seçenek 1', 'Seçenek 2'];
    }

    // Resolve votes map
    Map<String, int> resolvedVotes = {};
    if (data['votes'] is Map) {
      (data['votes'] as Map).forEach((k, v) {
        resolvedVotes[k.toString()] = (v as num?)?.toInt() ?? 0;
      });
    } else if (data['pollVotes'] is Map) {
      (data['pollVotes'] as Map).forEach((k, v) {
        resolvedVotes[k.toString()] = (v as num?)?.toInt() ?? 0;
      });
    }

    if (!resolvedVotes.containsKey('0') && data['votesA'] != null) {
      resolvedVotes['0'] = (data['votesA'] as num?)?.toInt() ?? 0;
      resolvedVotes['A'] = resolvedVotes['0']!;
    }
    if (!resolvedVotes.containsKey('1') && data['votesB'] != null) {
      resolvedVotes['1'] = (data['votesB'] as num?)?.toInt() ?? 0;
      resolvedVotes['B'] = resolvedVotes['1']!;
    }

    int total = (data['totalVotes'] as num?)?.toInt() ?? 0;
    if (total == 0) {
      for (int i = 0; i < resolvedOptions.length; i++) {
        total += resolvedVotes[i.toString()] ?? 0;
      }
    }

    return StoryChoicePoll(
      pollId: id,
      question: (data['question'] ?? data['pollQuestion'] ?? '').toString().trim(),
      options: resolvedOptions,
      votes: resolvedVotes,
      totalVotes: total,
      expiresAt: expDate,
      isClosed: data['isClosed'] == true,
      userVotedOption: userVote,
    );
  }
}

class CommunityPollService {
  static final CommunityPollService instance = CommunityPollService._();
  CommunityPollService._();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Stream poll for a chapter. Returns null if author hasn't created a poll.
  Stream<StoryChoicePoll?> streamChapterPoll(String storyId, String chapterId) {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;

    return _firestore
        .collection('stories')
        .doc(storyId)
        .collection('chapters')
        .doc(chapterId)
        .collection('polls')
        .doc('active_poll')
        .snapshots()
        .map((doc) {
      if (!doc.exists || doc.data() == null) {
        return null;
      }
      final data = doc.data()!;
      final question = (data['question'] ?? data['pollQuestion'] ?? '').toString().trim();
      if (question.isEmpty) return null;

      return StoryChoicePoll.fromMap(doc.id, data, currentUserId);
    });
  }

  /// Reader voting with atomic Firestore transaction
  Future<bool> castVote({
    required String storyId,
    required String chapterId,
    required String choice, // can be '0', '1', '2', '3' or 'A', 'B'
    int coinBoost = 0,
  }) async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return false;

    // Normalize choice index
    String choiceIndex = choice;
    if (choice == 'A') choiceIndex = '0';
    if (choice == 'B') choiceIndex = '1';
    if (choice == 'C') choiceIndex = '2';
    if (choice == 'D') choiceIndex = '3';

    try {
      final pollDocRef = _firestore
          .collection('stories')
          .doc(storyId)
          .collection('chapters')
          .doc(chapterId)
          .collection('polls')
          .doc('active_poll');

      final chapterDocRef = _firestore
          .collection('stories')
          .doc(storyId)
          .collection('chapters')
          .doc(chapterId);

      await _firestore.runTransaction((transaction) async {
        final snapshot = await transaction.get(pollDocRef);
        if (!snapshot.exists || snapshot.data() == null) return;

        final data = snapshot.data()!;
        final userVotes = Map<String, dynamic>.from(data['userVotes'] as Map? ?? {});

        // Prevent double voting
        if (userVotes.containsKey(userId)) {
          return;
        }

        userVotes[userId] = choiceIndex;

        final Map<String, dynamic> pollUpdates = {
          'userVotes': userVotes,
          'totalVotes': FieldValue.increment(1),
          'votes.$choiceIndex': FieldValue.increment(1),
        };

        if (choiceIndex == '0') {
          pollUpdates['votesA'] = FieldValue.increment(1);
        } else if (choiceIndex == '1') {
          pollUpdates['votesB'] = FieldValue.increment(1);
        } else if (choiceIndex == '2') {
          pollUpdates['votesC'] = FieldValue.increment(1);
        } else if (choiceIndex == '3') {
          pollUpdates['votesD'] = FieldValue.increment(1);
        }

        transaction.update(pollDocRef, pollUpdates);

        // Also sync counter on chapter doc for summary queries
        transaction.update(chapterDocRef, {
          'pollVotes.$choiceIndex': FieldValue.increment(1),
        });
      });

      return true;
    } catch (e) {
      debugPrint("Vote error: $e");
      return false;
    }
  }

  /// Author creates or updates a poll for a chapter
  Future<void> createOrUpdatePoll({
    required String storyId,
    required String chapterId,
    required String question,
    required List<String> options,
    Duration duration = const Duration(days: 30),
  }) async {
    final cleanOptions = options.map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
    if (question.trim().isEmpty || cleanOptions.length < 2) return;

    final pollDocRef = _firestore
        .collection('stories')
        .doc(storyId)
        .collection('chapters')
        .doc(chapterId)
        .collection('polls')
        .doc('active_poll');

    final existingDoc = await pollDocRef.get();
    final bool exists = existingDoc.exists;

    final pollData = <String, dynamic>{
      'question': question.trim(),
      'options': cleanOptions,
      'optionA': cleanOptions.isNotEmpty ? cleanOptions[0] : '',
      'optionB': cleanOptions.length > 1 ? cleanOptions[1] : '',
      'isClosed': false,
      'expiresAt': Timestamp.fromDate(DateTime.now().add(duration)),
      'updatedAt': FieldValue.serverTimestamp(),
    };

    if (!exists) {
      pollData['createdAt'] = FieldValue.serverTimestamp();
      pollData['totalVotes'] = 0;
      pollData['userVotes'] = <String, dynamic>{};
      pollData['votes'] = {for (int i = 0; i < cleanOptions.length; i++) i.toString(): 0};
      pollData['votesA'] = 0;
      pollData['votesB'] = 0;
      await pollDocRef.set(pollData);
    } else {
      await pollDocRef.set(pollData, SetOptions(merge: true));
    }
  }

  /// Author deletes poll for a chapter
  Future<void> deletePoll({
    required String storyId,
    required String chapterId,
  }) async {
    try {
      await _firestore
          .collection('stories')
          .doc(storyId)
          .collection('chapters')
          .doc(chapterId)
          .collection('polls')
          .doc('active_poll')
          .delete();
    } catch (e) {
      debugPrint("Delete poll error: $e");
    }
  }
}

