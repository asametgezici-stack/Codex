import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/foundation.dart';

/// Represents engagement and retention metrics for a single paragraph
class ParagraphHeatmapData {
  final int paragraphIndex;
  final int viewCount;
  final double averageDwellSeconds;
  final int dropOffCount;
  final int highlightCount;

  const ParagraphHeatmapData({
    required this.paragraphIndex,
    this.viewCount = 0,
    this.averageDwellSeconds = 0.0,
    this.dropOffCount = 0,
    this.highlightCount = 0,
  });

  /// Heatmap category based on dwell time and drop-off rate
  HeatmapCategory get category {
    if (dropOffCount > 5 && (dropOffCount / (viewCount > 0 ? viewCount : 1)) > 0.25) {
      return HeatmapCategory.dropOff; // Kırmızı: Okurların sıkılıp bıraktığı yer
    }
    if (highlightCount > 3 || averageDwellSeconds > 18.0) {
      return HeatmapCategory.climax; // Altın: Climax / En çok odaklanılan ve alıntılanan
    }
    if (averageDwellSeconds < 2.5 && viewCount > 5) {
      return HeatmapCategory.fastSkimmed; // Turuncu: Hızlıca kaydırılıp atlanan
    }
    return HeatmapCategory.normal; // Normal dengeli akış
  }

  factory ParagraphHeatmapData.fromMap(int index, Map<String, dynamic> data) {
    return ParagraphHeatmapData(
      paragraphIndex: index,
      viewCount: data['views'] ?? 0,
      averageDwellSeconds: (data['dwellSeconds'] ?? 0.0).toDouble(),
      dropOffCount: data['dropOffs'] ?? 0,
      highlightCount: data['highlights'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'views': viewCount,
      'dwellSeconds': averageDwellSeconds,
      'dropOffs': dropOffCount,
      'highlights': highlightCount,
    };
  }
}

enum HeatmapCategory {
  climax,       // Altın Parıltı (Zirve Noktası)
  dropOff,      // Kırmızı (Terk Noktası)
  fastSkimmed,  // Sarı/Turuncu (Hızlı Atlanan)
  normal        // Standart Mavi/Yeşil Dengeli Akış
}

class ReaderAnalyticsService {
  static final ReaderAnalyticsService instance = ReaderAnalyticsService._();
  ReaderAnalyticsService._();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Track session metrics locally during reading
  final Map<int, DateTime> _paragraphEnterTimes = {};
  final Map<int, double> _accumulatedDwellTimes = {};
  int _lastActiveParagraph = 0;

  void onParagraphVisible(int paragraphIndex) {
    _lastActiveParagraph = paragraphIndex;
    if (!_paragraphEnterTimes.containsKey(paragraphIndex)) {
      _paragraphEnterTimes[paragraphIndex] = DateTime.now();
    }
  }

  void onParagraphHidden(int paragraphIndex) {
    if (_paragraphEnterTimes.containsKey(paragraphIndex)) {
      final enteredAt = _paragraphEnterTimes.remove(paragraphIndex)!;
      final duration = DateTime.now().difference(enteredAt).inMilliseconds / 1000.0;
      _accumulatedDwellTimes[paragraphIndex] =
          (_accumulatedDwellTimes[paragraphIndex] ?? 0.0) + duration;
    }
  }

  /// Flushes anonymized reading session metrics to Firestore
  Future<void> flushSessionMetrics({
    required String storyId,
    required String chapterId,
    required bool reachedEnd,
    required int totalParagraphs,
  }) async {
    // Process any lingering visible paragraphs
    final now = DateTime.now();
    _paragraphEnterTimes.forEach((idx, enteredAt) {
      final duration = now.difference(enteredAt).inMilliseconds / 1000.0;
      _accumulatedDwellTimes[idx] = (_accumulatedDwellTimes[idx] ?? 0.0) + duration;
    });
    _paragraphEnterTimes.clear();

    if (_accumulatedDwellTimes.isEmpty) return;

    try {
      final dwellByParagraph = <String, double>{};
      _accumulatedDwellTimes.forEach((idx, seconds) {
        if (seconds > 0.5 && seconds < 300.0) {
          dwellByParagraph['$idx'] = seconds;
        }
      });
      if (dwellByParagraph.isEmpty) return;

      await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('recordReaderAnalytics')
          .call({
        'storyId': storyId,
        'chapterId': chapterId,
        'dwellByParagraph': dwellByParagraph,
        'reachedEnd': reachedEnd,
        'lastActiveParagraph': _lastActiveParagraph,
        'totalParagraphs': totalParagraphs,
      });

      _accumulatedDwellTimes.clear();
    } catch (e) {
      debugPrint("ReaderAnalytics flush error (non-fatal): $e");
    }
  }

  /// Streams heatmap data for an author's chapter
  Stream<Map<int, ParagraphHeatmapData>> streamChapterHeatmap(
      String storyId, String chapterId) {
    return _firestore
        .collection('stories')
        .doc(storyId)
        .collection('chapters')
        .doc(chapterId)
        .collection('analytics')
        .doc('heatmap')
        .snapshots()
        .map((snapshot) {
      if (!snapshot.exists || snapshot.data() == null) return {};

      final data = snapshot.data()!;
      final paragraphsRaw = data['paragraphs'] as Map<String, dynamic>? ?? {};
      final result = <int, ParagraphHeatmapData>{};

      paragraphsRaw.forEach((key, val) {
        final index = int.tryParse(key);
        if (index != null && val is Map<String, dynamic>) {
          final views = val['views'] ?? 1;
          final totalDwell = (val['totalDwell'] ?? 0.0).toDouble();
          final dropOffs = val['dropOffs'] ?? 0;
          final highlights = val['highlights'] ?? 0;

          result[index] = ParagraphHeatmapData(
            paragraphIndex: index,
            viewCount: views,
            averageDwellSeconds: views > 0 ? (totalDwell / views) : 0.0,
            dropOffCount: dropOffs,
            highlightCount: highlights,
          );
        }
      });

      return result;
    });
  }
}
