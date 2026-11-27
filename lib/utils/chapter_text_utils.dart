import 'dart:convert';

/// Helpers for turning stored chapter content (AppFlowy JSON or legacy plain
/// text) into plain text. Used by version history and AI summarization.
class ChapterTextUtils {
  ChapterTextUtils._();

  /// Returns the chapter text split into non-empty paragraphs.
  static List<String> paragraphs(String? raw) {
    if (raw == null || raw.trim().isEmpty) return const [];

    final trimmed = raw.trim();
    if (trimmed.startsWith('{')) {
      try {
        final decoded = jsonDecode(trimmed);
        if (decoded is Map) {
          final doc = decoded['document'] is Map ? decoded['document'] : decoded;
          final result = <String>[];
          _collect(doc, result);
          return result;
        }
      } catch (_) {
        // Not JSON after all — fall through to plain-text handling.
      }
    }

    return raw
        .split(RegExp(r'\r?\n'))
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty)
        .toList();
  }

  /// Chapter text as paragraphs joined with newlines.
  static String plainText(String? raw) => paragraphs(raw).join('\n');

  /// Real word count (unlike splitting the raw JSON string on whitespace).
  static int wordCount(String? raw) => countWords(plainText(raw));

  static int countWords(String text) {
    if (text.trim().isEmpty) return 0;
    return text.trim().split(RegExp(r'\s+')).where((s) => s.isNotEmpty).length;
  }

  static void _collect(dynamic node, List<String> out) {
    if (node is! Map) return;

    final data = node['data'];
    if (data is Map && data['delta'] is List) {
      final text = (data['delta'] as List)
          .map((d) => d is Map ? (d['insert']?.toString() ?? '') : '')
          .join()
          .trim();
      if (text.isNotEmpty) out.add(text);
    }

    final children = node['children'];
    if (children is List) {
      for (final child in children) {
        _collect(child, out);
      }
    }
  }
}
