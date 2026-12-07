import 'dart:convert';
import 'package:flutter/material.dart';

class CoAuthorEntry {
  final String uid;
  final String name;
  final String photoUrl;
  final String colorHex;
  final Color color;
  final bool isPrimary;

  const CoAuthorEntry({
    required this.uid,
    required this.name,
    required this.photoUrl,
    required this.colorHex,
    required this.color,
    required this.isPrimary,
  });
}

/// Shared Co-Author utilities for deterministic author color coding,
/// safe cross-platform `coAuthorNames` parsing (List or Map),
/// and diff-preserving paragraph-level attribution.
class CoAuthorHelper {
  static const List<String> paletteHex = [
    '#E84A27', // Primary Author — Signal Coral
    '#2563EB', // Co-Author 1 — Cobalt Ink Blue
    '#0F766E', // Co-Author 2 — Petrol Teal
    '#7C3AED', // Co-Author 3 — Royal Violet
    '#D97706', // Co-Author 4 — Warm Amber
    '#DB2777', // Co-Author 5 — Editorial Rose
  ];

  static Color hexToColor(String? hex, {Color fallback = const Color(0xFFE84A27)}) {
    if (hex == null || hex.isEmpty) return fallback;
    final clean = hex.replaceAll('#', '').trim();
    if (clean.length == 6) {
      final parsed = int.tryParse('FF$clean', radix: 16);
      if (parsed != null) return Color(parsed);
    } else if (clean.length == 8) {
      final parsed = int.tryParse(clean, radix: 16);
      if (parsed != null) return Color(parsed);
    }
    return fallback;
  }

  static List<String> parseCoAuthorIds(Map<String, dynamic>? storyData) {
    if (storyData == null) return const [];
    final raw = storyData['coAuthorIds'];
    if (raw is! List) return const [];
    final seen = <String>{};
    final out = <String>[];
    for (final item in raw) {
      final uid = item?.toString().trim() ?? '';
      if (uid.isNotEmpty && seen.add(uid)) {
        out.add(uid);
      }
    }
    return out;
  }

  /// Safely parses `coAuthorNames` whether stored as a `List<String>` (legacy Mobile)
  /// or `Map<String, String>` (canonical cross-platform). Prevents `TypeError` crashes.
  static List<String> parseCoAuthorNamesList(dynamic raw) {
    if (raw == null) return const [];
    if (raw is List) {
      return raw
          .map((e) => e?.toString().trim() ?? '')
          .where((s) => s.isNotEmpty)
          .toList();
    }
    if (raw is Map) {
      return raw.values
          .map((e) => e?.toString().trim() ?? '')
          .where((s) => s.isNotEmpty)
          .toList();
    }
    return const [];
  }

  static Map<String, String> parseCoAuthorNamesMap(Map<String, dynamic>? storyData) {
    if (storyData == null) return const {};
    final ids = parseCoAuthorIds(storyData);
    final raw = storyData['coAuthorNames'];
    final map = <String, String>{};
    if (raw is Map) {
      raw.forEach((k, v) {
        final uid = k.toString().trim();
        final name = v?.toString().trim() ?? '';
        if (uid.isNotEmpty && name.isNotEmpty) {
          map[uid] = name;
        }
      });
    } else if (raw is List) {
      for (int i = 0; i < ids.length && i < raw.length; i++) {
        final name = raw[i]?.toString().trim() ?? '';
        if (name.isNotEmpty) {
          map[ids[i]] = name;
        }
      }
    }
    final rawList = storyData['coAuthorList'];
    if (rawList is List) {
      for (final item in rawList) {
        if (item is Map) {
          final uid = item['uid']?.toString().trim() ?? '';
          final name = item['name']?.toString().trim() ?? '';
          if (uid.isNotEmpty && name.isNotEmpty && !map.containsKey(uid)) {
            map[uid] = name;
          }
        }
      }
    }
    return map;
  }

  static bool isCoAuthored(Map<String, dynamic>? storyData) {
    if (storyData == null) return false;
    if (parseCoAuthorIds(storyData).isNotEmpty) return true;
    return storyData['isDuet'] == true;
  }

  static bool isAuthorOrCoAuthor(Map<String, dynamic>? storyData, String uid) {
    if (storyData == null || uid.isEmpty) return false;
    if (storyData['authorId']?.toString() == uid) return true;
    return parseCoAuthorIds(storyData).contains(uid);
  }

  static Map<String, String> resolveColorHexMap(Map<String, dynamic>? storyData) {
    if (storyData == null) return const {};
    final primaryId = storyData['authorId']?.toString().trim() ?? '';
    final coIds = parseCoAuthorIds(storyData);
    final ordered = <String>[
      if (primaryId.isNotEmpty) primaryId,
      ...coIds.where((id) => id != primaryId),
    ];

    final existingRaw = storyData['coAuthorColors'];
    final existing = <String, String>{};
    if (existingRaw is Map) {
      existingRaw.forEach((k, v) {
        final key = k.toString().trim();
        final val = v?.toString().trim() ?? '';
        if (key.isNotEmpty && RegExp(r'^#[0-9A-Fa-f]{6}$').hasMatch(val)) {
          existing[key] = val;
        }
      });
    }

    final used = <String>{};
    final result = <String, String>{};
    for (final uid in ordered) {
      final prev = existing[uid];
      if (prev != null && !used.contains(prev.toUpperCase())) {
        result[uid] = prev;
        used.add(prev.toUpperCase());
      }
    }
    for (final uid in ordered) {
      if (result.containsKey(uid)) continue;
      final nextHex = paletteHex.firstWhere(
        (c) => !used.contains(c.toUpperCase()),
        orElse: () => paletteHex[result.length % paletteHex.length],
      );
      result[uid] = nextHex;
      used.add(nextHex.toUpperCase());
    }
    return result;
  }

  static String getAuthorColorHex(String uid, Map<String, dynamic>? storyData) {
    final map = resolveColorHexMap(storyData);
    return map[uid] ?? paletteHex.first;
  }

  static Color getAuthorColor(String uid, Map<String, dynamic>? storyData) {
    return hexToColor(getAuthorColorHex(uid, storyData));
  }

  static List<CoAuthorEntry> getAuthorsRoster(Map<String, dynamic>? storyData) {
    if (storyData == null) return const [];
    final primaryId = storyData['authorId']?.toString().trim() ?? '';
    final primaryName = (storyData['authorName']?.toString().trim().isNotEmpty ?? false)
        ? storyData['authorName'].toString().trim()
        : 'Yazar';
    final primaryPic = (storyData['authorImage'] ?? '').toString().trim();

    final coIds = parseCoAuthorIds(storyData);
    final namesMap = parseCoAuthorNamesMap(storyData);
    final colorsMap = resolveColorHexMap(storyData);

    final photoMap = <String, String>{};
    final rawList = storyData['coAuthorList'];
    if (rawList is List) {
      for (final item in rawList) {
        if (item is Map) {
          final uid = item['uid']?.toString().trim() ?? '';
          final pic = item['photoUrl']?.toString().trim() ?? '';
          if (uid.isNotEmpty && pic.isNotEmpty) photoMap[uid] = pic;
        }
      }
    }

    final roster = <CoAuthorEntry>[];
    if (primaryId.isNotEmpty) {
      final hex = colorsMap[primaryId] ?? paletteHex[0];
      roster.add(CoAuthorEntry(
        uid: primaryId,
        name: primaryName,
        photoUrl: primaryPic,
        colorHex: hex,
        color: hexToColor(hex),
        isPrimary: true,
      ));
    }

    for (final coUid in coIds) {
      if (coUid == primaryId) continue;
      final hex = colorsMap[coUid] ?? paletteHex[roster.length % paletteHex.length];
      roster.add(CoAuthorEntry(
        uid: coUid,
        name: namesMap[coUid] ?? 'Ortak Yazar',
        photoUrl: photoMap[coUid] ?? '',
        colorHex: hex,
        color: hexToColor(hex),
        isPrimary: false,
      ));
    }
    return roster;
  }

  /// Extracts non-empty normalized paragraph texts from either AppFlowy JSON
  /// or plain text / Markdown content.
  static List<String> extractParagraphTexts(String rawContent) {
    final trimmed = rawContent.trim();
    if (trimmed.isEmpty) return const [];

    if (trimmed.startsWith('{')) {
      try {
        final decoded = jsonDecode(trimmed);
        final out = <String>[];
        void walk(dynamic node) {
          if (node is Map) {
            final data = node['data'];
            if (data is Map && data['delta'] is List) {
              final buf = StringBuffer();
              for (final op in data['delta'] as List) {
                if (op is Map && op['insert'] is String) {
                  buf.write(op['insert']);
                }
              }
              final text = buf.toString().trim();
              if (text.isNotEmpty) out.add(text);
            }
            if (node['document'] != null) walk(node['document']);
            if (node['children'] is List) {
              for (final child in node['children'] as List) {
                walk(child);
              }
            }
          }
        }
        walk(decoded);
        if (out.isNotEmpty) return out;
      } catch (_) {}
    }

    return trimmed
        .split(RegExp(r'\r?\n+'))
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();
  }

  /// Computes updated `paragraphAuthors` array aligned 1:1 with `nextParagraphs`.
  /// Unchanged paragraphs keep their previous author; modified or newly inserted
  /// paragraphs are attributed to `editorUid`.
  static List<String> computeParagraphAuthors({
    required List<String> prevParagraphs,
    required List<String> prevAuthors,
    required List<String> nextParagraphs,
    required String editorUid,
    required String fallbackAuthorUid,
  }) {
    if (nextParagraphs.isEmpty) return const [];
    final safeFallback = fallbackAuthorUid.isNotEmpty ? fallbackAuthorUid : editorUid;

    // Build queue of previous authors per exact normalized paragraph text
    final buckets = <String, List<String>>{};
    for (int i = 0; i < prevParagraphs.length; i++) {
      final key = prevParagraphs[i].trim();
      if (key.isEmpty) continue;
      final author = (i < prevAuthors.length && prevAuthors[i].trim().isNotEmpty)
          ? prevAuthors[i].trim()
          : safeFallback;
      buckets.putIfAbsent(key, () => <String>[]).add(author);
    }

    final result = <String>[];
    for (int i = 0; i < nextParagraphs.length; i++) {
      final key = nextParagraphs[i].trim();
      final queue = buckets[key];
      if (queue != null && queue.isNotEmpty) {
        result.add(queue.removeAt(0));
      } else {
        result.add(editorUid.isNotEmpty ? editorUid : safeFallback);
      }
    }
    return result;
  }
}
