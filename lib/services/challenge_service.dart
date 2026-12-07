import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

/// Service for managing Growth & Motivation reading goals, synced with live real reading data
/// so Mobile and Web display identical real progress.
class ChallengeService {
  static final ChallengeService _instance = ChallengeService._();
  factory ChallengeService() => _instance;
  ChallengeService._();

  final _firestore = FirebaseFirestore.instance;

  static const Map<String, int> _defaultTargets = {
    'yearly_books': 24,
    'chapters_read': 120,
    'reading_hours': 50,
    'monthly_genres': 8,
    'new_authors': 15,
  };

  /// Create or update a reading challenge goal (preserving real current progress)
  Future<void> joinChallenge({
    required String challengeType,
    required int target,
    int? liveCurrent,
  }) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    final year = DateTime.now().year;
    final challengeId = '${challengeType}_$year';
    final ref = _firestore
        .collection('users')
        .doc(uid)
        .collection('challenges')
        .doc(challengeId);

    final existing = await ref.get();
    final storedCurrent =
        ((existing.data()?['current'] as num?) ?? 0).toInt();
    final effectiveCurrent =
        (liveCurrent != null && liveCurrent > storedCurrent)
            ? liveCurrent
            : storedCurrent;

    await ref.set({
      'type': challengeType,
      'target': target.clamp(1, 10000),
      'current': effectiveCurrent,
      'year': year,
      if (!existing.exists) 'startDate': FieldValue.serverTimestamp(),
      'isCompleted': effectiveCurrent >= target,
      'lastUpdated': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  /// Increment challenge progress
  Future<void> incrementProgress({
    required String challengeType,
    int increment = 1,
  }) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    final year = DateTime.now().year;
    final challengeId = '${challengeType}_$year';
    final ref = _firestore
        .collection('users')
        .doc(uid)
        .collection('challenges')
        .doc(challengeId);

    try {
      await _firestore.runTransaction((tx) async {
        final doc = await tx.get(ref);
        if (!doc.exists) return;

        final data = doc.data()!;
        final current = ((data['current'] as num?) ?? 0).toInt() + increment;
        final target = ((data['target'] as num?) ?? 0).toInt();

        tx.update(ref, {
          'current': current,
          'isCompleted': current >= target,
          'lastUpdated': FieldValue.serverTimestamp(),
        });
      });
    } catch (e) {
      debugPrint('ChallengeService increment error: $e');
    }
  }

  /// Computes REAL live reading progress directly from `users/{uid}.stats` and
  /// `users/{uid}/library` reading activity (matching Web `challenges/page.tsx`).
  Future<Map<String, int>> _computeLiveProgress(String uid, int year) async {
    try {
      final results = await Future.wait([
        _firestore.collection('users').doc(uid).get(),
        _firestore.collection('users').doc(uid).collection('library').get(),
      ]);

      final userSnap = results[0] as DocumentSnapshot;
      final libSnap = results[1] as QuerySnapshot;
      final userData = (userSnap.data() as Map<String, dynamic>?) ?? {};
      final stats = (userData['stats'] as Map<String, dynamic>?) ?? {};

      final genreSet = <String>{};
      final authorSet = <String>{};
      final rawAffinity = stats['genre_affinity'];
      if (rawAffinity is Map) {
        rawAffinity.forEach((k, v) {
          if ((v is num && v > 0) && k.toString().trim().isNotEmpty) {
            genreSet.add(k.toString().trim().toLowerCase());
          }
        });
      }

      int yearlyBooks = 0;
      int chaptersFromLib = 0;
      final missingMetaStoryIds = <String>[];

      for (final doc in libSnap.docs) {
        final data = doc.data() as Map<String, dynamic>? ?? {};
        final readChapters = (data['readChapters'] as List?) ?? const [];
        final lastReadTs =
            (data['lastReadAt'] ?? data['updatedAt']) as Timestamp?;
        final hasLastChapter = data['lastChapterId'] != null &&
            data['lastChapterId'].toString().isNotEmpty;
        final wasRead =
            readChapters.isNotEmpty || hasLastChapter || lastReadTs != null;
        if (!wasRead) continue;

        if (lastReadTs == null || lastReadTs.toDate().year == year) {
          yearlyBooks++;
        }
        chaptersFromLib += readChapters.isNotEmpty ? readChapters.length : 1;

        final cachedAuthor = (data['authorId'] ?? '').toString().trim();
        final cachedCat = (data['category'] ?? '').toString().trim();
        if (cachedAuthor.isNotEmpty) authorSet.add(cachedAuthor);
        if (cachedCat.isNotEmpty) genreSet.add(cachedCat.toLowerCase());
        if (cachedAuthor.isEmpty || cachedCat.isEmpty) {
          missingMetaStoryIds.add((data['storyId'] ?? doc.id).toString());
        }
      }

      if (missingMetaStoryIds.isNotEmpty) {
        await Future.wait(
          missingMetaStoryIds.take(40).map((sid) async {
            try {
              final sDoc =
                  await _firestore.collection('stories').doc(sid).get();
              if (!sDoc.exists) return;
              final sd = sDoc.data() ?? {};
              final aid = (sd['authorId'] ?? '').toString().trim();
              if (aid.isNotEmpty) authorSet.add(aid);
              final cats = sd['categories'] as List?;
              final cat = (sd['category'] ??
                      (cats != null && cats.isNotEmpty ? cats.first : '') ??
                      '')
                  .toString()
                  .trim();
              if (cat.isNotEmpty) genreSet.add(cat.toLowerCase());
            } catch (_) {}
          }),
        );
      }

      final statsChapters = ((stats['chapters'] as num?) ?? 0).toInt();
      final totalReadMinutes =
          ((stats['total_read_minutes'] as num?) ?? 0).toDouble().round();

      return {
        'yearly_books': yearlyBooks,
        'chapters_read':
            statsChapters > chaptersFromLib ? statsChapters : chaptersFromLib,
        'reading_hours': (totalReadMinutes / 60).floor(),
        'monthly_genres': genreSet.length,
        'new_authors': authorSet.length,
      };
    } catch (e) {
      debugPrint('ChallengeService live progress error: $e');
      return {};
    }
  }

  /// Get all active challenges for current user enriched with live real progress
  /// (returns all 5 annual goals synced with Web, never stuck at 0).
  Future<List<ReadingChallenge>> getActiveChallenges(
      AppLocalizations l10n) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return [];

    try {
      final year = DateTime.now().year;
      final results = await Future.wait([
        _firestore
            .collection('users')
            .doc(uid)
            .collection('challenges')
            .where('year', isEqualTo: year)
            .get(),
        _computeLiveProgress(uid, year),
      ]);

      final snapshot = results[0] as QuerySnapshot;
      final liveMap = results[1] as Map<String, int>;

      final savedByType = <String, Map<String, dynamic>>{};
      for (final doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>? ?? {};
        final type = (data['type'] ?? '').toString();
        if (type.isNotEmpty) savedByType[type] = data;
      }

      final orderedTypes = [
        'yearly_books',
        'chapters_read',
        'reading_hours',
        'monthly_genres',
        'new_authors',
      ];

      return orderedTypes.map((type) {
        final saved = savedByType[type];
        final target =
            (saved?['target'] as num?)?.toInt() ?? (_defaultTargets[type] ?? 10);
        final storedCurrent = (saved?['current'] as num?)?.toInt() ?? 0;
        final liveCurrent = liveMap[type] ?? 0;
        final effectiveCurrent =
            liveCurrent > storedCurrent ? liveCurrent : storedCurrent;
        return ReadingChallenge(
          id: '${type}_$year',
          type: type,
          title: _getChallengeTitle(type, l10n),
          description: _getChallengeDescription(type, l10n),
          icon: _getChallengeIcon(type),
          target: target,
          current: effectiveCurrent,
          year: year,
          isCompleted: effectiveCurrent >= target,
        );
      }).toList();
    } catch (e) {
      debugPrint('ChallengeService getActive error: $e');
      return [];
    }
  }

  /// Get predefined challenge templates
  List<ChallengeTemplate> getTemplates(AppLocalizations l10n) {
    final year = DateTime.now().year;
    return [
      ChallengeTemplate(
        type: 'yearly_books',
        title: l10n.challengeYearlyBooks(year),
        description: l10n.challengeYearlyBooksDesc,
        icon: '📚',
        suggestedTargets: [12, 24, 52, 100],
      ),
      ChallengeTemplate(
        type: 'chapters_read',
        title: l10n.challengeChaptersRead,
        description: l10n.challengeChaptersReadDesc,
        icon: '📖',
        suggestedTargets: [50, 120, 250, 500],
      ),
      ChallengeTemplate(
        type: 'reading_hours',
        title: l10n.challengeReadingHours,
        description: l10n.challengeReadingHoursDesc,
        icon: '⏱️',
        suggestedTargets: [50, 100, 200, 500],
      ),
      ChallengeTemplate(
        type: 'monthly_genres',
        title: l10n.challengeMonthlyGenres,
        description: l10n.challengeMonthlyGenresDesc,
        icon: '🧭',
        suggestedTargets: [3, 5, 8],
      ),
      ChallengeTemplate(
        type: 'new_authors',
        title: l10n.challengeNewAuthors,
        description: l10n.challengeNewAuthorsDesc,
        icon: '✨',
        suggestedTargets: [5, 10, 15, 25],
      ),
    ];
  }

  String _getChallengeTitle(String type, AppLocalizations l10n) {
    switch (type) {
      case 'yearly_books':
        return l10n.challengeTypeTitle1;
      case 'monthly_genres':
        return l10n.challengeTypeTitle2;
      case 'new_authors':
        return l10n.challengeTypeTitle3;
      case 'reading_hours':
        return l10n.challengeTypeTitle4;
      case 'chapters_read':
        return l10n.challengeTypeTitle5;
      default:
        return l10n.challengeDefault;
    }
  }

  String _getChallengeDescription(String type, AppLocalizations l10n) {
    switch (type) {
      case 'yearly_books':
        return l10n.challengeTypeDesc1;
      case 'monthly_genres':
        return l10n.challengeTypeDesc2;
      case 'new_authors':
        return l10n.challengeTypeDesc3;
      case 'reading_hours':
        return l10n.challengeTypeDesc4;
      case 'chapters_read':
        return l10n.challengeTypeDesc5;
      default:
        return l10n.challengeDefaultDesc;
    }
  }

  String _getChallengeIcon(String type) {
    switch (type) {
      case 'yearly_books':
        return '📚';
      case 'monthly_genres':
        return '🧭';
      case 'new_authors':
        return '✨';
      case 'reading_hours':
        return '⏱️';
      case 'chapters_read':
        return '📖';
      default:
        return '🎯';
    }
  }
}

class ReadingChallenge {
  final String id;
  final String type;
  final String title;
  final String description;
  final String icon;
  final int target;
  final int current;
  final int year;
  final bool isCompleted;

  const ReadingChallenge({
    required this.id,
    required this.type,
    required this.title,
    required this.description,
    required this.icon,
    required this.target,
    required this.current,
    required this.year,
    required this.isCompleted,
  });

  double get progress => target > 0 ? (current / target).clamp(0.0, 1.0) : 0.0;
}

class ChallengeTemplate {
  final String type;
  final String title;
  final String description;
  final String icon;
  final List<int> suggestedTargets;

  const ChallengeTemplate({
    required this.type,
    required this.title,
    required this.description,
    required this.icon,
    required this.suggestedTargets,
  });
}
