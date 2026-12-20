import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

/// Service for exporting stories as PDF/EPUB with full Unicode TTF support
class ExportService {
  static final ExportService _instance = ExportService._();
  factory ExportService() => _instance;
  ExportService._();

  static pw.Font? _cachedRegularFont;
  static pw.Font? _cachedBoldFont;
  static pw.Font? _cachedArabicFont;

  Future<pw.Font?> _loadCachedTtf(String fileName, String url) async {
    try {
      final supportDir = await getApplicationSupportDirectory();
      final fontFile = File('${supportDir.path}/pdf_fonts/$fileName');
      if (await fontFile.exists() && await fontFile.length() > 10000) {
        final bytes = await fontFile.readAsBytes();
        return pw.Font.ttf(ByteData.sublistView(bytes));
      }
      final resp = await http
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 12));
      if (resp.statusCode == 200 && resp.bodyBytes.length > 10000) {
        await fontFile.parent.create(recursive: true);
        await fontFile.writeAsBytes(resp.bodyBytes);
        return pw.Font.ttf(ByteData.sublistView(resp.bodyBytes));
      }
    } catch (e) {
      debugPrint('PDF Unicode font fetch skipped ($fileName): $e');
    }
    return null;
  }

  Future<pw.ThemeData?> _loadUnicodeTheme(String sampleText) async {
    _cachedRegularFont ??= await _loadCachedTtf(
      'NotoSans-Regular.ttf',
      'https://cdn.jsdelivr.net/gh/google/fonts@main/ofl/notosans/NotoSans%5Bwdth%2Cwght%5D.ttf',
    );
    _cachedBoldFont ??= _cachedRegularFont;
    final hasArabic = RegExp(r'[\u0600-\u06FF\u0750-\u077F]').hasMatch(sampleText);
    if (hasArabic && _cachedArabicFont == null) {
      _cachedArabicFont = await _loadCachedTtf(
        'NotoSansArabic-Regular.ttf',
        'https://cdn.jsdelivr.net/gh/google/fonts@main/ofl/notosansarabic/NotoSansArabic%5Bwdth%2Cwght%5D.ttf',
      );
    }
    if (_cachedRegularFont == null) return null;
    return pw.ThemeData.withFont(
      base: _cachedRegularFont!,
      bold: _cachedBoldFont ?? _cachedRegularFont!,
      fontFallback: [
        if (_cachedArabicFont != null) _cachedArabicFont!,
      ],
    );
  }

  /// Export story as PDF
  Future<File?> exportAsPdf({
    required String storyId,
    required String storyTitle,
    required String authorName,
    String chapterLabel = 'Chapter',
  }) async {
    try {
      final db = FirebaseFirestore.instance;
      final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
      final storyDoc = await db.collection('stories').doc(storyId).get();
      final storyData = storyDoc.data() ?? {};
      final bool isOriginal = storyData['isOriginal'] == true;
      final bool isPaid = storyData['isPaid'] != false;
      final int freeChapters = ((storyData['freeChapters'] as num?)?.toInt() ?? 3).clamp(0, 50);
      final String authorId = (storyData['authorId'] as String?) ?? '';
      final List<String> coAuthorIds = (storyData['coAuthorIds'] as List?)
              ?.map((e) => e.toString())
              .toList() ??
          const [];
      final bool isAuthorOrCoAuthor =
          uid.isNotEmpty && (authorId == uid || coAuthorIds.contains(uid));

      Map<String, dynamic> unlockedChapters = {};
      if (isOriginal && isPaid && uid.isNotEmpty && !isAuthorOrCoAuthor) {
        final userDoc = await db.collection('users').doc(uid).get();
        unlockedChapters =
            (userDoc.data()?['unlockedChapters'] as Map<String, dynamic>?) ??
                {};
      }

      // Fetch published chapters metadata (bounded)
      final chaptersSnap = await db
          .collection('stories')
          .doc(storyId)
          .collection('chapters')
          .orderBy('publishedDate')
          .limit(300)
          .get();

      if (chaptersSnap.docs.isEmpty) return null;

      final List<Map<String, dynamic>> exportableChapters = [];
      for (int i = 0; i < chaptersSnap.docs.length; i++) {
        final doc = chaptersSnap.docs[i];
        final chapterData = doc.data();
        if (!isAuthorOrCoAuthor && chapterData['isPublished'] == false) {
          continue;
        }
        final bool isPaidSlot = isOriginal && isPaid && i >= freeChapters;
        final bool isUnlocked =
            unlockedChapters.containsKey('${storyId}_${doc.id}');

        if (isPaidSlot && !isAuthorOrCoAuthor && !isUnlocked) {
          continue;
        }

        dynamic rawContent = chapterData['content'];
        final bool hasPrivate = chapterData['hasPrivateContent'] == true ||
            chapterData['isPaidLocked'] == true;
        if ((rawContent == null || rawContent.toString().trim().isEmpty) &&
            hasPrivate) {
          final privateDoc =
              await doc.reference.collection('private').doc('content').get();
          rawContent = privateDoc.data()?['content'] ?? '';
        }

        exportableChapters.add({
          'title': chapterData['title'] ?? '$chapterLabel ${i + 1}',
          'content': rawContent,
        });
      }

      if (exportableChapters.isEmpty) return null;

      final sampleBuffer = StringBuffer()
        ..write(storyTitle)
        ..write(' ')
        ..write(authorName);
      for (final ch in exportableChapters.take(3)) {
        sampleBuffer.write(_extractPlainText(ch['content']));
      }
      final unicodeTheme = await _loadUnicodeTheme(sampleBuffer.toString());

      String pdfSafe(String s) {
        if (unicodeTheme != null) {
          // Real Unicode TTF loaded — preserve all Turkish, Cyrillic, Greek, Arabic, etc. glyphs!
          return s.replaceAll('\u0000', '');
        }
        // Offline fallback when standard Helvetica is used.
        const map = {
          'ğ': 'g', 'Ğ': 'G', 'ş': 's', 'Ş': 'S', 'ı': 'i', 'İ': 'I',
          'ö': 'o', 'Ö': 'O', 'ü': 'u', 'Ü': 'U', 'ç': 'c', 'Ç': 'C',
          '’': "'", '‘': "'", '“': '"', '”': '"', '—': '-', '–': '-', '…': '...',
        };
        final buf = StringBuffer();
        for (final rune in s.runes) {
          final ch = String.fromCharCode(rune);
          if (map.containsKey(ch)) {
            buf.write(map[ch]);
          } else if (rune == 10 || rune == 13 || (rune >= 32 && rune <= 255)) {
            buf.write(ch);
          } else {
            buf.write(' ');
          }
        }
        return buf.toString();
      }

      final safeStoryTitle = pdfSafe(storyTitle);
      final safeAuthorName = pdfSafe(authorName);
      final pdf = unicodeTheme != null
          ? pw.Document(theme: unicodeTheme)
          : pw.Document();

      // Title page
      pdf.addPage(pw.Page(
        pageFormat: PdfPageFormat.a5,
        build: (ctx) => pw.Center(
          child: pw.Column(
            mainAxisAlignment: pw.MainAxisAlignment.center,
            children: [
              pw.Text(safeStoryTitle, style: pw.TextStyle(fontSize: 28, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 20),
              pw.Text(safeAuthorName, style: const pw.TextStyle(fontSize: 16)),
              pw.SizedBox(height: 40),
              pw.Text('Codex', style: pw.TextStyle(fontSize: 12, color: PdfColors.grey500)),
            ],
          ),
        ),
      ));

      // Chapter pages
      for (int i = 0; i < exportableChapters.length; i++) {
        final chapterData = exportableChapters[i];
        final title = pdfSafe(
            chapterData['title']?.toString() ?? '$chapterLabel ${i + 1}');
        final content = pdfSafe(_extractPlainText(chapterData['content']));

        pdf.addPage(pw.MultiPage(
          pageFormat: PdfPageFormat.a5,
          margin: const pw.EdgeInsets.all(40),
          header: (ctx) => pw.Text(safeStoryTitle, style: pw.TextStyle(fontSize: 9, color: PdfColors.grey500)),
          footer: (ctx) => pw.Align(
            alignment: pw.Alignment.centerRight,
            child: pw.Text('${ctx.pageNumber}', style: const pw.TextStyle(fontSize: 10)),
          ),
          build: (ctx) => [
            pw.Header(
              level: 1,
              child: pw.Text(title, style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
            ),
            pw.SizedBox(height: 10),
            pw.Text(content, style: const pw.TextStyle(fontSize: 11, lineSpacing: 6)),
          ],
        ));
      }

      // Save
      final dir = await getTemporaryDirectory();
      final sanitized = storyTitle
          .replaceAll(RegExp(r'[^\p{L}\p{N}\s]', unicode: true), '')
          .trim()
          .replaceAll(RegExp(r'\s+'), '_');
      final safeBase = sanitized.isEmpty ? 'story' : sanitized;
      final file = File('${dir.path}/${safeBase}_codex.pdf');
      await file.writeAsBytes(await pdf.save());
      return file;
    } catch (e) {
      debugPrint('PDF export error: $e');
      return null;
    }
  }

  /// Share exported PDF
  Future<void> shareExport(File file, String storyTitle, {AppLocalizations? l10n}) async {
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path)],
        text: l10n != null ? l10n.codexIleOlusturuldu(storyTitle) : '📖 $storyTitle - Codex',
      ),
    );
  }

  /// Extract plain text from AppFlowy JSON or raw string
  String _extractPlainText(dynamic content) {
    if (content == null) return '';
    if (content is String) {
      // Try to parse as AppFlowy JSON
      try {
        if (content.trim().startsWith('{')) {
          // Simple extraction from JSON document
          final buffer = StringBuffer();
          final regex = RegExp(r'"insert"\s*:\s*"([^"]*)"');
          for (final match in regex.allMatches(content)) {
            buffer.write(match.group(1));
          }
          final result = buffer.toString().trim();
          return result.isNotEmpty ? result : content;
        }
      } catch (_) {}
      return content;
    }
    if (content is Map) {
      // AppFlowy document format
      try {
        final buffer = StringBuffer();
        final doc = content['document'];
        if (doc is Map && doc['children'] is List) {
          for (final child in doc['children']) {
            _extractFromNode(child, buffer);
          }
        }
        return buffer.toString().trim();
      } catch (_) {
        return content.toString();
      }
    }
    return content.toString();
  }

  void _extractFromNode(dynamic node, StringBuffer buffer) {
    if (node is! Map) return;
    final delta = node['delta'];
    if (delta is List) {
      for (final op in delta) {
        if (op is Map && op['insert'] is String) {
          buffer.write(op['insert']);
        }
      }
      buffer.writeln();
    }
    final children = node['children'];
    if (children is List) {
      for (final child in children) {
        _extractFromNode(child, buffer);
      }
    }
  }
}
