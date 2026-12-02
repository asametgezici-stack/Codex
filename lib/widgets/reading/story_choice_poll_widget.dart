import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../services/community_poll_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';

/// Interactive community choice / prediction poll displayed at the end of a chapter
class StoryChoicePollWidget extends StatefulWidget {
  final String storyId;
  final String chapterId;
  final bool isDark;

  const StoryChoicePollWidget({
    super.key,
    required this.storyId,
    required this.chapterId,
    required this.isDark,
  });

  @override
  State<StoryChoicePollWidget> createState() => _StoryChoicePollWidgetState();
}

class _StoryChoicePollWidgetState extends State<StoryChoicePollWidget> {
  Timer? _timer;
  final ValueNotifier<DateTime> _nowNotifier =
      ValueNotifier<DateTime>(DateTime.now());
  String? _localVotedChoice;
  bool _isSubmitting = false;

  static const List<String> _optionLetters = ['A', 'B', 'C', 'D'];

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        _nowNotifier.value = DateTime.now();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _nowNotifier.dispose();
    super.dispose();
  }

  Future<void> _handleVote(String choice, StoryChoicePoll poll) async {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    if (_isSubmitting ||
        _localVotedChoice != null ||
        poll.userVotedOption != null ||
        poll.hasExpired ||
        poll.isClosed) {
      return;
    }

    HapticFeedback.lightImpact();
    setState(() {
      _isSubmitting = true;
      _localVotedChoice = choice;
    });

    final success = await CommunityPollService.instance.castVote(
      storyId: widget.storyId,
      chapterId: widget.chapterId,
      choice: choice,
    );

    if (mounted) {
      setState(() => _isSubmitting = false);
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle_rounded,
                    color: Colors.white, size: 20),
                const SizedBox(width: 10),
                Expanded(
                    child: Text(l10n.oyunuzBasariylaKaydedildiHikayenin)),
              ],
            ),
            backgroundColor: t.statusSuccess,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius)),
          ),
        );
      }
    }
  }

  String _formatRemaining(DateTime expiresAt) {
    final now = DateTime.now();
    if (now.isAfter(expiresAt)) return "00:00:00";
    final diff = expiresAt.difference(now);

    final days = diff.inDays;
    final hours = diff.inHours % 24;
    final minutes = diff.inMinutes % 60;
    final seconds = diff.inSeconds % 60;

    String twoDigits(int n) => n.toString().padLeft(2, '0');

    if (days > 0) {
      return "${days}d ${twoDigits(hours)}:${twoDigits(minutes)}:${twoDigits(seconds)}";
    }
    return "${twoDigits(hours)}:${twoDigits(minutes)}:${twoDigits(seconds)}";
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final List<Color> optionColors = [
      t.signalCoral,
      t.petrolTeal,
      t.statusWarning,
      t.statusSuccess,
    ];

    return StreamBuilder<StoryChoicePoll?>(
      stream: CommunityPollService.instance
          .streamChapterPoll(widget.storyId, widget.chapterId),
      builder: (context, snapshot) {
        final poll = snapshot.data;
        if (poll == null) return const SizedBox.shrink();

        final l10n = AppLocalizations.of(context)!;
        final effectiveUserVote = _localVotedChoice ?? poll.userVotedOption;
        final hasVoted = effectiveUserVote != null;
        final isClosed = poll.isClosed || poll.hasExpired;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: FolioBentoCard(
            borderRadius: FolioMetrics.outerRadius,
            padding: const EdgeInsets.all(20),
            backgroundColor: t.surfaceCard,
            borderColor: t.borderSubtle,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    FolioMonoBadge(
                      label: l10n.chapterDecisionPoll,
                      icon: Icons.how_to_vote_rounded,
                      backgroundColor: t.signalCoral.withValues(alpha: 0.14),
                      textColor: t.signalCoral,
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: isClosed
                            ? t.surfaceElevated
                            : t.statusDanger.withValues(alpha: 0.12),
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.innerRadius),
                        border: Border.all(
                          color: isClosed
                              ? t.borderSubtle
                              : t.statusDanger.withValues(alpha: 0.35),
                          width: FolioMetrics.hairline,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isClosed
                                ? Icons.lock_clock_rounded
                                : Icons.timer_outlined,
                            size: 13,
                            color: isClosed ? t.inkMuted : t.statusDanger,
                          ),
                          const SizedBox(width: 4),
                          ValueListenableBuilder<DateTime>(
                            valueListenable: _nowNotifier,
                            builder: (context, _, __) {
                              return Text(
                                isClosed
                                    ? l10n.pollClosed
                                    : _formatRemaining(poll.expiresAt),
                                style: FolioTypography.mono(
                                  fontWeight: FontWeight.w700,
                                  color: isClosed ? t.inkMuted : t.statusDanger,
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  poll.question,
                  style: FolioTypography.display(
                    fontSize: 18,
                    color: t.inkPrimary,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.pollSubtitleDesc(poll.totalVotes),
                  style: FolioTypography.body(
                      fontSize: 12.5, color: t.inkSecondary),
                ),
                const SizedBox(height: 16),
                ...List.generate(poll.options.length, (idx) {
                  final letterKey = idx < _optionLetters.length
                      ? _optionLetters[idx]
                      : '${idx + 1}';
                  final choiceIndex = idx.toString();
                  final title = poll.options[idx];
                  final percentage = poll.getPercentage(idx);
                  final votes = poll.getVotes(idx);
                  final isSelected = effectiveUserVote == choiceIndex ||
                      effectiveUserVote == letterKey;
                  final accentColor = optionColors[idx % optionColors.length];

                  return Padding(
                    padding: EdgeInsets.only(
                        bottom: idx == poll.options.length - 1 ? 0 : 10),
                    child: _buildChoiceCard(
                      choiceKey: letterKey,
                      title: title,
                      percentage: percentage,
                      votes: votes,
                      hasVoted: hasVoted || isClosed,
                      isSelected: isSelected,
                      accentColor: accentColor,
                      onTap: () => _handleVote(choiceIndex, poll),
                      l10n: l10n,
                      t: t,
                    ),
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildChoiceCard({
    required String choiceKey,
    required String title,
    required double percentage,
    required int votes,
    required bool hasVoted,
    required bool isSelected,
    required Color accentColor,
    required VoidCallback onTap,
    required AppLocalizations l10n,
    required FolioTokens t,
  }) {
    return GestureDetector(
      onTap: hasVoted ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 280),
        height: 54,
        decoration: BoxDecoration(
          color: t.bgCanvas,
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          border: Border.all(
            color: isSelected ? accentColor : t.borderSubtle,
            width: isSelected ? 1.8 : FolioMetrics.hairline,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          child: Stack(
            children: [
              if (hasVoted)
                FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: (percentage / 100.0).clamp(0.0, 1.0),
                  child: Container(
                    color: accentColor.withValues(alpha: 0.16),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Row(
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? accentColor
                            : accentColor.withValues(alpha: 0.14),
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.innerRadius),
                      ),
                      child: Center(
                        child: isSelected
                            ? const Icon(Icons.check_rounded,
                                size: 16, color: Colors.white)
                            : Text(
                                choiceKey,
                                style: FolioTypography.mono(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: accentColor,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.body(
                          fontSize: 13.5,
                          color: t.inkPrimary,
                          fontWeight:
                              isSelected ? FontWeight.w700 : FontWeight.w600,
                        ),
                      ),
                    ),
                    if (hasVoted)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            l10n.pollVoteCount(votes),
                            style: FolioTypography.mono(color: t.inkMuted),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "%${percentage.toStringAsFixed(0)}",
                            style: FolioTypography.mono(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: accentColor,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

