import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/chapter_summary_service.dart';

/// Glassmorphic recap banner shown at the beginning of a chapter (if index > 0)
/// summarizing what happened in prior chapters so readers never lose track.
class StoryRecapCard extends StatefulWidget {
  final String storyId;
  final int chapterIndex;

  const StoryRecapCard({
    super.key,
    required this.storyId,
    required this.chapterIndex,
  });

  @override
  State<StoryRecapCard> createState() => _StoryRecapCardState();
}

class _StoryRecapCardState extends State<StoryRecapCard> {
  bool _isExpanded = false;
  bool _dismissed = false;
  Future<ChapterSummaryResult?>? _future;

  @override
  void initState() {
    super.initState();
    if (widget.chapterIndex > 0) {
      _future = ChapterSummaryService.instance.getRecapBeforeChapter(
        storyId: widget.storyId,
        currentChapterIndex: widget.chapterIndex,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.chapterIndex <= 0 || _dismissed || _future == null) {
      return const SizedBox.shrink();
    }

    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return FutureBuilder<ChapterSummaryResult?>(
      future: _future,
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data == null || snapshot.data!.summary.isEmpty) {
          return const SizedBox.shrink();
        }

        final recap = snapshot.data!;
        final isAi = recap.isAiGenerated;

        return Container(
          margin: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isAi
                  ? Colors.purpleAccent.withValues(alpha: isDark ? 0.35 : 0.45)
                  : Colors.orange.withValues(alpha: isDark ? 0.3 : 0.4),
              width: 1.1,
            ),
            boxShadow: [
              BoxShadow(
                color: (isAi ? Colors.purple : Colors.orange)
                    .withValues(alpha: isDark ? 0.12 : 0.08),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: isDark
                        ? [
                            (isAi ? const Color(0xFF261A35) : const Color(0xFF251E18))
                                .withValues(alpha: 0.85),
                            (isAi ? const Color(0xFF191322) : const Color(0xFF17131A))
                                .withValues(alpha: 0.92),
                          ]
                        : [
                            Colors.white.withValues(alpha: 0.95),
                            const Color(0xFFFFFBF5),
                          ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: (isAi ? Colors.purpleAccent : Colors.orange)
                                .withValues(alpha: 0.18),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            isAi ? Icons.auto_awesome : Icons.history_edu_rounded,
                            size: 16,
                            color: isAi ? Colors.purpleAccent : Colors.orange,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.whatHappenedPreviously,
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                  color: isDark ? Colors.white : Colors.black87,
                                ),
                              ),
                              Text(
                                isAi ? l10n.onDeviceAiSummary : l10n.smartRecapReminder,
                                style: GoogleFonts.outfit(
                                  fontSize: 10,
                                  color: isAi ? Colors.purpleAccent : Colors.orange,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            _isExpanded
                                ? Icons.keyboard_arrow_up_rounded
                                : Icons.keyboard_arrow_down_rounded,
                            color: isDark ? Colors.white70 : Colors.black54,
                          ),
                          onPressed: () => setState(() => _isExpanded = !_isExpanded),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close_rounded, size: 16),
                          color: isDark ? Colors.white38 : Colors.black38,
                          onPressed: () => setState(() => _dismissed = true),
                        ),
                      ],
                    ),
                    if (_isExpanded) ...[
                      const SizedBox(height: 8),
                      const Divider(height: 1),
                      const SizedBox(height: 10),
                      Text(
                        recap.summary,
                        style: GoogleFonts.merriweather(
                          fontSize: 13,
                          height: 1.6,
                          color: isDark ? Colors.white70 : Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () => setState(() => _dismissed = true),
                          child: Text(
                            l10n.recapUnderstood,
                            style: GoogleFonts.outfit(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: isAi ? Colors.purpleAccent : Colors.orange,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
