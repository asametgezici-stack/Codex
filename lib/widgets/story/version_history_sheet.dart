import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../../services/chapter_version_service.dart';
import '../../utils/chapter_text_utils.dart';

/// Bottom sheet listing the saved versions of a chapter.
///
/// Pops with the [ChapterVersion] the author chose to restore, or null.
class ChapterVersionHistorySheet extends StatefulWidget {
  final String storyId;
  final String chapterId;

  /// Content currently in the editor, used to highlight what differs.
  final String currentContent;

  const ChapterVersionHistorySheet({
    super.key,
    required this.storyId,
    required this.chapterId,
    required this.currentContent,
  });

  static Future<ChapterVersion?> show(
    BuildContext context, {
    required String storyId,
    required String chapterId,
    required String currentContent,
  }) {
    return showModalBottomSheet<ChapterVersion>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ChapterVersionHistorySheet(
        storyId: storyId,
        chapterId: chapterId,
        currentContent: currentContent,
      ),
    );
  }

  @override
  State<ChapterVersionHistorySheet> createState() =>
      _ChapterVersionHistorySheetState();
}

class _ChapterVersionHistorySheetState
    extends State<ChapterVersionHistorySheet> {
  late Future<List<ChapterVersion>> _future;
  ChapterVersion? _selected;

  static const _accent = Color(0xFFFF9800);
  final _dateFormat = DateFormat('dd.MM.yyyy HH:mm');

  @override
  void initState() {
    super.initState();
    _future = ChapterVersionService.instance.list(
      storyId: widget.storyId,
      chapterId: widget.chapterId,
    );
  }

  Future<void> _confirmRestore(ChapterVersion v, AppLocalizations l10n) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(l10n.restoreVersionDialogTitle),
        content: Text(l10n.restoreVersionDialogDesc),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: _accent,
              foregroundColor: Colors.white,
            ),
            child: Text(l10n.restoreThisVersion),
          ),
        ],
      ),
    );
    if (ok == true && mounted) Navigator.pop(context, v);
  }

  String _sourceLabel(String source, AppLocalizations l10n) {
    switch (source) {
      case 'initial':
        return l10n.versionSourceInitial;
      case 'restore':
        return l10n.versionSourceRestore;
      default:
        return l10n.versionSourceSave;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? const Color(0xFF1A1A1A) : Colors.white;
    final height = MediaQuery.of(context).size.height * 0.85;

    return Container(
      height: height,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            const SizedBox(height: 10),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            _buildHeader(isDark, l10n),
            Expanded(
              child: _selected == null
                  ? _buildList(isDark, l10n)
                  : _buildPreview(_selected!, isDark, l10n),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(bool isDark, AppLocalizations l10n) {
    final inPreview = _selected != null;
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
      child: Row(
        children: [
          if (inPreview)
            IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
              onPressed: () => setState(() => _selected = null),
            )
          else
            const SizedBox(width: 12),
          Icon(Icons.history_rounded, color: _accent, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              inPreview ? l10n.versionPreview : l10n.versionHistory,
              style: GoogleFonts.outfit(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close_rounded),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Widget _buildList(bool isDark, AppLocalizations l10n) {
    return FutureBuilder<List<ChapterVersion>>(
      future: _future,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snap.hasError) {
          return _emptyState(
            Icons.error_outline_rounded,
            l10n.versionLoadFailed,
            isDark,
          );
        }
        final versions = snap.data ?? const <ChapterVersion>[];
        if (versions.isEmpty) {
          return _emptyState(
            Icons.history_toggle_off_rounded,
            l10n.versionNoHistory,
            isDark,
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          itemCount: versions.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, i) {
            final v = versions[i];
            final older = i + 1 < versions.length ? versions[i + 1] : null;
            final delta = older == null ? null : v.wordCount - older.wordCount;
            return _buildTile(v, delta, isLatest: i == 0, isDark: isDark, l10n: l10n);
          },
        );
      },
    );
  }

  Widget _buildTile(ChapterVersion v, int? delta,
      {required bool isLatest, required bool isDark, required AppLocalizations l10n}) {
    final deltaColor = (delta ?? 0) >= 0 ? Colors.green : Colors.redAccent;
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => setState(() => _selected = v),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isDark
              ? Colors.white.withValues(alpha: 0.05)
              : Colors.black.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isLatest
                ? _accent.withValues(alpha: 0.5)
                : (isDark ? Colors.white10 : Colors.black12),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: _accent.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(
                v.source == 'restore'
                    ? Icons.restore_rounded
                    : Icons.save_rounded,
                color: _accent,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          _dateFormat.format(v.createdAt),
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                      ),
                      if (isLatest) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: _accent.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            l10n.versionLatest,
                            style: GoogleFonts.outfit(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: _accent),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    [
                      _sourceLabel(v.source, l10n),
                      if (v.savedByName.isNotEmpty) v.savedByName,
                      '${v.wordCount} ${l10n.wordsUnit}',
                    ].join(' • '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      color: isDark ? Colors.white54 : Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
            if (delta != null && delta != 0)
              Text(
                '${delta > 0 ? '+' : ''}$delta',
                style: GoogleFonts.robotoMono(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  color: deltaColor,
                ),
              ),
            const SizedBox(width: 4),
            Icon(Icons.chevron_right_rounded,
                color: isDark ? Colors.white30 : Colors.black26),
          ],
        ),
      ),
    );
  }

  Widget _buildPreview(ChapterVersion v, bool isDark, AppLocalizations l10n) {
    final currentParas = ChapterTextUtils.paragraphs(widget.currentContent);
    final currentSet = currentParas.toSet();
    final versionParas = ChapterTextUtils.paragraphs(v.content);
    final currentWords = ChapterTextUtils.wordCount(widget.currentContent);
    final diffWords = v.wordCount - currentWords;
    final differing = versionParas.where((p) => !currentSet.contains(p)).length;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                v.title.isEmpty ? l10n.untitledChapter : v.title,
                style: GoogleFonts.merriweather(
                  fontSize: 17,
                  fontWeight: FontWeight.w900,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${_dateFormat.format(v.createdAt)} • ${_sourceLabel(v.source, l10n)}',
                style: GoogleFonts.outfit(
                    fontSize: 12,
                    color: isDark ? Colors.white54 : Colors.black54),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  _chip(
                    '${v.wordCount} ${l10n.wordsUnit}',
                    Colors.blueGrey,
                  ),
                  _chip(
                    '${diffWords >= 0 ? '+' : ''}$diffWords ${l10n.vsCurrentText}',
                    diffWords >= 0 ? Colors.green : Colors.redAccent,
                  ),
                  _chip(
                    l10n.differingParagraphs(differing),
                    _accent,
                  ),
                ],
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: versionParas.isEmpty
              ? _emptyState(
                  Icons.notes_rounded,
                  l10n.versionNoText,
                  isDark,
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                  itemCount: versionParas.length,
                  itemBuilder: (context, i) {
                    final p = versionParas[i];
                    final differs = !currentSet.contains(p);
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: differs
                          ? const EdgeInsets.fromLTRB(10, 8, 10, 8)
                          : EdgeInsets.zero,
                      decoration: differs
                          ? BoxDecoration(
                              color: _accent.withValues(alpha: 0.10),
                              borderRadius: BorderRadius.circular(8),
                              border: Border(
                                left: BorderSide(color: _accent, width: 3),
                              ),
                            )
                          : null,
                      child: Text(
                        p,
                        style: GoogleFonts.merriweather(
                          fontSize: 14,
                          height: 1.6,
                          color: isDark ? Colors.white70 : Colors.black87,
                        ),
                      ),
                    );
                  },
                ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              onPressed: () => _confirmRestore(v, l10n),
              icon: const Icon(Icons.restore_rounded),
              label: Text(
                l10n.restoreThisVersion,
                style: GoogleFonts.outfit(
                    fontWeight: FontWeight.bold, fontSize: 15),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: _accent,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _chip(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: GoogleFonts.outfit(
            fontSize: 11, fontWeight: FontWeight.w600, color: color),
      ),
    );
  }

  Widget _emptyState(IconData icon, String message, bool isDark) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon,
                size: 48, color: isDark ? Colors.white24 : Colors.black26),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                fontSize: 14,
                color: isDark ? Colors.white54 : Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
