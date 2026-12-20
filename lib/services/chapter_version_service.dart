import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crypto/crypto.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';

import '../utils/chapter_text_utils.dart';

/// One saved snapshot of a chapter.
class ChapterVersion {
  final String id;
  final String title;
  final String content;
  final int wordCount;
  final String status;
  final String savedBy;
  final String savedByName;
  final DateTime createdAt;
  final String source;

  const ChapterVersion({
    required this.id,
    required this.title,
    required this.content,
    required this.wordCount,
    required this.status,
    required this.savedBy,
    required this.savedByName,
    required this.createdAt,
    required this.source,
  });

  factory ChapterVersion.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final d = doc.data() ?? {};
    final ts = d['createdAt'];
    return ChapterVersion(
      id: doc.id,
      title: (d['title'] as String?) ?? '',
      content: (d['content'] as String?) ?? '',
      wordCount: (d['wordCount'] as num?)?.toInt() ?? 0,
      status: (d['status'] as String?) ?? '',
      savedBy: (d['savedBy'] as String?) ?? '',
      savedByName: (d['savedByName'] as String?) ?? '',
      createdAt: ts is Timestamp ? ts.toDate() : DateTime.now(),
      source: (d['source'] as String?) ?? 'save',
    );
  }
}

/// Stores automatic version history for chapters under
/// `stories/{storyId}/chapters/{chapterId}/versions`.
///
/// A snapshot is taken every time the author saves (draft or publish) from the
/// dashboard. Live co-author sync does NOT create versions (it fires every
/// ~1.5s while typing).
class ChapterVersionService {
  ChapterVersionService._();
  static final ChapterVersionService instance = ChapterVersionService._();

  /// Newest versions kept per chapter; older ones are pruned on write.
  static const int maxVersions = 30;

  /// Firestore documents are capped at 1 MiB; chapters themselves are stored in
  /// one document, so skip anything abnormally large instead of failing.
  static const int _maxContentLength = 900000;

  final _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _col(
          String storyId, String chapterId) =>
      _firestore
          .collection('stories')
          .doc(storyId)
          .collection('chapters')
          .doc(chapterId)
          .collection('versions');

  String _hash(String content) =>
      md5.convert(utf8.encode(content)).toString();

  /// Saves a snapshot of [content]. Never throws — version history must not
  /// break saving a chapter.
  ///
  /// [baseContent]/[baseTitle] is the chapter as it was when the editor opened.
  /// When no version exists yet it is stored first, so the very first save of
  /// an older chapter can still be undone.
  Future<void> snapshot({
    required String storyId,
    required String chapterId,
    required String title,
    required String content,
    required String status,
    String? baseContent,
    String? baseTitle,
    String source = 'save',
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null || content.trim().isEmpty) return;
    if (content.length > _maxContentLength) return;

    try {
      final col = _col(storyId, chapterId);
      final latest =
          await col.orderBy('createdAt', descending: true).limit(1).get();

      final newHash = _hash(content);
      if (latest.docs.isNotEmpty &&
          latest.docs.first.data()['contentHash'] == newHash) {
        return; // Nothing changed since the last version.
      }

      final now = DateTime.now();

      if (latest.docs.isEmpty &&
          baseContent != null &&
          baseContent.trim().isNotEmpty &&
          baseContent.length <= _maxContentLength &&
          _hash(baseContent) != newHash) {
        await col.add(_toMap(
          user: user,
          title: baseTitle ?? title,
          content: baseContent,
          status: status,
          source: 'initial',
          createdAt: now.subtract(const Duration(seconds: 1)),
        ));
      }

      await col.add(_toMap(
        user: user,
        title: title,
        content: content,
        status: status,
        source: source,
        createdAt: now,
      ));

      await _prune(col);
    } catch (e) {
      debugPrint('ChapterVersionService.snapshot error: $e');
    }
  }

  Map<String, dynamic> _toMap({
    required User user,
    required String title,
    required String content,
    required String status,
    required String source,
    required DateTime createdAt,
  }) {
    return {
      'title': title,
      'content': content,
      'contentHash': _hash(content),
      'wordCount': ChapterTextUtils.wordCount(content),
      'status': status,
      'savedBy': user.uid,
      'savedByName': user.displayName ?? '',
      'source': source,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  Future<void> _prune(CollectionReference<Map<String, dynamic>> col) async {
    // Cheap aggregation count prevents downloading 50 full-text docs on every save!
    final agg = await col.count().get();
    final total = agg.count ?? 0;
    if (total <= maxVersions + 5) return;

    final excess = (total - maxVersions).clamp(1, 25);
    final oldestSnap = await col
        .orderBy('createdAt', descending: false)
        .limit(excess)
        .get();
    if (oldestSnap.docs.isEmpty) return;

    final batch = _firestore.batch();
    for (final doc in oldestSnap.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
  }

  /// Newest first.
  Future<List<ChapterVersion>> list({
    required String storyId,
    required String chapterId,
  }) async {
    final snap = await _col(storyId, chapterId)
        .orderBy('createdAt', descending: true)
        .limit(maxVersions)
        .get();
    return snap.docs.map(ChapterVersion.fromDoc).toList();
  }
}
