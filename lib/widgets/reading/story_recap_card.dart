import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/chapter_summary_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';

/// Editorial recap card shown at the beginning of a chapter (if index > 0)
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
    final t = context.folio;

    return FutureBuilder<ChapterSummaryResult?>(
      future: _future,
      builder: (context, snapshot) {
        if (!snapshot.hasData ||
            snapshot.data == null ||
            snapshot.data!.summary.isEmpty) {
          return const SizedBox.shrink();
        }

        final recap = snapshot.data!;
        final isAi = recap.isAiGenerated;
        final Color accent = isAi ? t.petrolTeal : t.signalCoral;

        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
          child: FolioBentoCard(
            borderRadius: FolioMetrics.midRadius,
            padding: const EdgeInsets.all(14),
            backgroundColor: t.surfaceCard,
            borderColor: accent.withValues(alpha: 0.45),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: 0.14),
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.innerRadius),
                      ),
                      child: Icon(
                        isAi
                            ? Icons.auto_awesome_rounded
                            : Icons.history_edu_rounded,
                        size: 16,
                        color: accent,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.whatHappenedPreviously,
                            style: FolioTypography.body(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: t.inkPrimary,
                            ),
                          ),
                          Text(
                            isAi
                                ? l10n.onDeviceAiSummary
                                : l10n.smartRecapReminder,
                            style: FolioTypography.mono(
                              fontSize: 10,
                              color: accent,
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
                        color: t.inkPrimary,
                      ),
                      onPressed: () =>
                          setState(() => _isExpanded = !_isExpanded),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded, size: 17),
                      color: t.inkMuted,
                      onPressed: () => setState(() => _dismissed = true),
                    ),
                  ],
                ),
                if (_isExpanded) ...[
                  const SizedBox(height: 8),
                  Divider(
                    height: 1,
                    color: t.borderSubtle,
                    thickness: FolioMetrics.hairline,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    recap.summary,
                    style: GoogleFonts.merriweather(
                      fontSize: 13.5,
                      height: 1.65,
                      color: t.inkPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => setState(() => _dismissed = true),
                      child: Text(
                        l10n.recapUnderstood,
                        style: FolioTypography.mono(color: accent),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
