import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

/// Service for exporting stories as PDF/EPUB
class ExportService {
  static final ExportService _instance = ExportService._();
  factory ExportService() => _instance;
  ExportService._();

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
      final int freeChapters = (storyData['freeChapters'] as num?)?.toInt() ?? 3;
      final String authorId = (storyData['authorId'] as String?) ?? '';

      Map<String, dynamic> unlockedChapters = {};
      if (isOriginal && uid.isNotEmpty && authorId != uid) {
        final userDoc = await db.collection('users').doc(uid).get();
        unlockedChapters =
            (userDoc.data()?['unlockedChapters'] as Map<String, dynamic>?) ??
                {};
      }

      // Fetch all chapters metadata
      final chaptersSnap = await db
          .collection('stories')
          .doc(storyId)
          .collection('chapters')
          .orderBy('publishedDate')
          .get();

      if (chaptersSnap.docs.isEmpty) return null;

      final List<Map<String, dynamic>> exportableChapters = [];
      for (int i = 0; i < chaptersSnap.docs.length; i++) {
        final doc = chaptersSnap.docs[i];
        final chapterData = doc.data();
        final bool isPaidSlot = isOriginal && i >= freeChapters;
        final bool isOwner = uid.isNotEmpty && authorId == uid;
        final bool isUnlocked =
            unlockedChapters.containsKey('${storyId}_${doc.id}');

        if (isPaidSlot && !isOwner && !isUnlocked) {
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

      final pdf = pw.Document();

      // Title page
      pdf.addPage(pw.Page(
        pageFormat: PdfPageFormat.a5,
        build: (ctx) => pw.Center(
          child: pw.Column(
            mainAxisAlignment: pw.MainAxisAlignment.center,
            children: [
              pw.Text(storyTitle, style: pw.TextStyle(fontSize: 28, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 20),
              pw.Text(authorName, style: const pw.TextStyle(fontSize: 16)),
              pw.SizedBox(height: 40),
              pw.Text('Codex', style: pw.TextStyle(fontSize: 12, color: PdfColors.grey500)),
            ],
          ),
        ),
      ));

      // Chapter pages
      for (int i = 0; i < exportableChapters.length; i++) {
        final chapterData = exportableChapters[i];
        final title =
            chapterData['title']?.toString() ?? '$chapterLabel ${i + 1}';
        final content = _extractPlainText(chapterData['content']);

        pdf.addPage(pw.MultiPage(
          pageFormat: PdfPageFormat.a5,
          margin: const pw.EdgeInsets.all(40),
          header: (ctx) => pw.Text(storyTitle, style: pw.TextStyle(fontSize: 9, color: PdfColors.grey500)),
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
      final sanitized = storyTitle.replaceAll(RegExp(r'[^\w\s]'), '').replaceAll(' ', '_');
      final file = File('${dir.path}/${sanitized}_codex.pdf');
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
