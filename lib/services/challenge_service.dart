import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

/// Service for managing reading challenges (Goodreads-style)
class ChallengeService {
  static final ChallengeService _instance = ChallengeService._();
  factory ChallengeService() => _instance;
  ChallengeService._();

  final _firestore = FirebaseFirestore.instance;

  /// Create or join a reading challenge
  Future<void> joinChallenge({
    required String challengeType,
    required int target,
  }) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    final year = DateTime.now().year;
    final challengeId = '${challengeType}_$year';

    await _firestore
        .collection('users')
        .doc(uid)
        .collection('challenges')
        .doc(challengeId)
        .set({
      'type': challengeType,
      'target': target,
      'current': 0,
      'year': year,
      'startDate': FieldValue.serverTimestamp(),
      'isCompleted': false,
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

  /// Get all active challenges for current user
  Future<List<ReadingChallenge>> getActiveChallenges(AppLocalizations l10n) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return [];

    try {
      final year = DateTime.now().year;
      final snapshot = await _firestore
          .collection('users')
          .doc(uid)
          .collection('challenges')
          .where('year', isEqualTo: year)
          .get();

      return snapshot.docs.map((doc) {
        final data = doc.data();
        return ReadingChallenge(
          id: doc.id,
          type: data['type'] ?? '',
          title: _getChallengeTitle(data['type'] ?? '', l10n),
          description: _getChallengeDescription(data['type'] ?? '', l10n),
          icon: _getChallengeIcon(data['type'] ?? ''),
          target: (data['target'] as num?)?.toInt() ?? 0,
          current: (data['current'] as num?)?.toInt() ?? 0,
          year: year,
          isCompleted: data['isCompleted'] ?? false,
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
        suggestedTargets: [5, 10, 20],
      ),
      ChallengeTemplate(
        type: 'reading_hours',
        title: l10n.challengeReadingHours,
        description: l10n.challengeReadingHoursDesc,
        icon: '⏱️',
        suggestedTargets: [50, 100, 200, 500],
      ),
      ChallengeTemplate(
        type: 'chapters_read',
        title: l10n.challengeChaptersRead,
        description: l10n.challengeChaptersReadDesc,
        icon: '📖',
        suggestedTargets: [50, 100, 250, 500],
      ),
    ];
  }

  String _getChallengeTitle(String type, AppLocalizations l10n) {
    switch (type) {
      case 'yearly_books': return l10n.challengeTypeTitle1;
      case 'monthly_genres': return l10n.challengeTypeTitle2;
      case 'new_authors': return l10n.challengeTypeTitle3;
      case 'reading_hours': return l10n.challengeTypeTitle4;
      case 'chapters_read': return l10n.challengeTypeTitle5;
      default: return l10n.challengeDefault;
    }
  }

  String _getChallengeDescription(String type, AppLocalizations l10n) {
    switch (type) {
      case 'yearly_books': return l10n.challengeTypeDesc1;
      case 'monthly_genres': return l10n.challengeTypeDesc2;
      case 'new_authors': return l10n.challengeTypeDesc3;
      case 'reading_hours': return l10n.challengeTypeDesc4;
      case 'chapters_read': return l10n.challengeTypeDesc5;
      default: return l10n.challengeDefaultDesc;
    }
  }

  String _getChallengeIcon(String type) {
    switch (type) {
      case 'yearly_books': return '📚';
      case 'monthly_genres': return '🧭';
      case 'new_authors': return '✨';
      case 'reading_hours': return '⏱️';
      case 'chapters_read': return '📖';
      default: return '🎯';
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
