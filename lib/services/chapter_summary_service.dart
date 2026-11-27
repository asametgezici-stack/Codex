import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import '../utils/chapter_text_utils.dart';
import 'local_ai_service.dart';

class ChapterSummaryResult {
  final String summary;
  final bool isAiGenerated;
  final String source;

  const ChapterSummaryResult({
    required this.summary,
    required this.isAiGenerated,
    required this.source,
  });
}

/// Service that generates chapter summaries using on-device Codex AI with map-reduce,
/// falling back to smart extractive summarization when offline/on iOS/Web.
class ChapterSummaryService {
  ChapterSummaryService._();
  static final ChapterSummaryService instance = ChapterSummaryService._();

  final Map<String, ChapterSummaryResult> _memoryCache = {};

  String _hash(String text) => md5.convert(utf8.encode(text)).toString();

  /// Summarizes a single chapter
  Future<ChapterSummaryResult> summarizeChapter({
    required String storyId,
    required String chapterId,
    required String content,
    String language = 'tr',
  }) async {
    final plainText = ChapterTextUtils.plainText(content);
    if (plainText.trim().isEmpty) {
      return const ChapterSummaryResult(
        summary: '',
        isAiGenerated: false,
        source: 'empty',
      );
    }

    final cacheKey = '$storyId-$chapterId-${_hash(plainText)}';
    if (_memoryCache.containsKey(cacheKey)) {
      return _memoryCache[cacheKey]!;
    }

    // Check if on-device AI is ready
    bool hasLocalAi = false;
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      try {
        final available = await LocalAiService.instance.checkAvailability();
        final downloaded = await LocalAiService.instance.isModelDownloaded();
        hasLocalAi = available && downloaded;
      } catch (_) {
        hasLocalAi = false;
      }
    }

    ChapterSummaryResult result;

    if (hasLocalAi) {
      try {
        final aiSummary = await _mapReduceSummarize(plainText, language);
        if (aiSummary != null && aiSummary.trim().isNotEmpty) {
          result = ChapterSummaryResult(
            summary: aiSummary.trim(),
            isAiGenerated: true,
            source: 'local_ai',
          );
        } else {
          result = _extractiveFallback(content);
        }
      } catch (e) {
        debugPrint('Local AI summary failed, using fallback: $e');
        result = _extractiveFallback(content);
      }
    } else {
      result = _extractiveFallback(content);
    }

    _memoryCache[cacheKey] = result;
    return result;
  }

  /// Map-Reduce: splits chapter into chunks, summarizes each, then combines.
  Future<String?> _mapReduceSummarize(String fullText, String language) async {
    const int maxChunkChars = 1800;

    if (fullText.length <= maxChunkChars) {
      return await LocalAiService.instance.summarizeText(fullText, language: language);
    }

    final paragraphs = ChapterTextUtils.paragraphs(fullText);
    final chunks = <String>[];
    final currentBuffer = StringBuffer();

    for (final p in paragraphs) {
      if (currentBuffer.length + p.length > maxChunkChars && currentBuffer.isNotEmpty) {
        chunks.add(currentBuffer.toString());
        currentBuffer.clear();
      }
      currentBuffer.writeln(p);
    }
    if (currentBuffer.isNotEmpty) {
      chunks.add(currentBuffer.toString());
    }

    // Summarize each chunk
    final chunkSummaries = <String>[];
    for (final chunk in chunks.take(5)) { // Cap at 5 chunks for device responsiveness
      final subSummary = await LocalAiService.instance.summarizeText(chunk, language: language);
      if (subSummary != null && subSummary.trim().isNotEmpty) {
        chunkSummaries.add(subSummary.trim());
      }
    }

    if (chunkSummaries.isEmpty) return null;

    if (chunkSummaries.length == 1) {
      return chunkSummaries.first;
    }

    // Final reduce step
    final combinedChunks = chunkSummaries.join(' ');
    final finalSummary = await LocalAiService.instance.summarizeText(combinedChunks, language: language);
    return finalSummary ?? combinedChunks;
  }

  /// High quality extractive fallback: selects the most informational opening
  /// and climax/concluding sentences from the paragraphs.
  ChapterSummaryResult _extractiveFallback(String content) {
    final paras = ChapterTextUtils.paragraphs(content);
    if (paras.isEmpty) {
      return const ChapterSummaryResult(summary: '', isAiGenerated: false, source: 'empty');
    }

    // Pick opening paragraph, one middle event, and the ending hook
    final selected = <String>[];
    if (paras.isNotEmpty) {
      selected.add(_firstSentence(paras.first));
    }

    if (paras.length >= 4) {
      final midIndex = (paras.length / 2).floor();
      selected.add(_firstSentence(paras[midIndex]));
    }

    if (paras.length >= 2) {
      selected.add(_firstSentence(paras.last));
    }

    final summary = selected.where((s) => s.isNotEmpty).join(' ');
    return ChapterSummaryResult(
      summary: summary,
      isAiGenerated: false,
      source: 'extractive',
    );
  }

  String _firstSentence(String paragraph) {
    final clean = paragraph.trim();
    if (clean.isEmpty) return '';
    final match = RegExp(r'^.*?[.!?](\s|$)').firstMatch(clean);
    if (match != null) {
      return match.group(0)?.trim() ?? clean;
    }
    return clean.length > 120 ? '${clean.substring(0, 120)}...' : clean;
  }

  /// Generates a recap of previous chapters before currentChapterIndex
  Future<ChapterSummaryResult?> getRecapBeforeChapter({
    required String storyId,
    required int currentChapterIndex,
    String language = 'tr',
  }) async {
    if (currentChapterIndex <= 0) return null; // No previous chapter to recap

    try {
      final snap = await FirebaseFirestore.instance
          .collection('stories')
          .doc(storyId)
          .collection('chapters')
          .orderBy('index')
          .limit(currentChapterIndex)
          .get();

      if (snap.docs.isEmpty) return null;

      // Only take the last 2 previous chapters to keep recap punchy
      final relevantDocs = snap.docs.length > 2
          ? snap.docs.sublist(snap.docs.length - 2)
          : snap.docs;

      final combinedSummaries = <String>[];
      bool anyAi = false;

      for (final doc in relevantDocs) {
        final d = doc.data();
        final content = d['content'] as String? ?? '';
        final title = d['title'] as String? ?? 'Önceki Bölüm';
        final subResult = await summarizeChapter(
          storyId: storyId,
          chapterId: doc.id,
          content: content,
          language: language,
        );

        if (subResult.summary.isNotEmpty) {
          combinedSummaries.add('$title: ${subResult.summary}');
          if (subResult.isAiGenerated) anyAi = true;
        }
      }

      if (combinedSummaries.isEmpty) return null;

      return ChapterSummaryResult(
        summary: combinedSummaries.join('\n\n'),
        isAiGenerated: anyAi,
        source: 'recap',
      );
    } catch (e) {
      debugPrint('getRecapBeforeChapter error: $e');
      return null;
    }
  }
}
