import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../services/community_poll_service.dart';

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
  String? _localVotedChoice;
  bool _isSubmitting = false;

  // Distinct accent colors for options A, B, C, D
  static const List<Color> _optionColors = [
    Color(0xFF7C4DFF), // Purple
    Color(0xFF00B0FF), // Blue
    Color(0xFFFF7043), // Coral Orange
    Color(0xFF00E676), // Emerald Green
  ];

  static const List<String> _optionLetters = ['A', 'B', 'C', 'D'];

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _handleVote(String choice, StoryChoicePoll poll) async {
    final l10n = AppLocalizations.of(context)!;
    if (_isSubmitting || _localVotedChoice != null || poll.userVotedOption != null || poll.hasExpired || poll.isClosed) {
      return;
    }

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
                const Icon(Icons.check_circle_rounded, color: Colors.white, size: 20),
                const SizedBox(width: 10),
                Expanded(child: Text(l10n.oyunuzBasariylaKaydedildiHikayenin)),
              ],
            ),
            backgroundColor: const Color(0xFF7C4DFF),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
    return StreamBuilder<StoryChoicePoll?>(
      stream: CommunityPollService.instance.streamChapterPoll(widget.storyId, widget.chapterId),
      builder: (context, snapshot) {
        final poll = snapshot.data;
        if (poll == null) return const SizedBox.shrink();

        final l10n = AppLocalizations.of(context)!;
        final effectiveUserVote = _localVotedChoice ?? poll.userVotedOption;
        final hasVoted = effectiveUserVote != null;
        final isClosed = poll.isClosed || poll.hasExpired;

        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: widget.isDark
                  ? [
                      const Color(0xFF24153E),
                      const Color(0xFF130E29),
                    ]
                  : [
                      const Color(0xFFF3EBF9),
                      Colors.white,
                    ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: const Color(0xFF7C4DFF).withValues(alpha: widget.isDark ? 0.45 : 0.3),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF7C4DFF).withValues(alpha: widget.isDark ? 0.18 : 0.10),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Tag & Timer/Status
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFF7C4DFF).withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.how_to_vote_rounded, size: 14, color: Color(0xFF7C4DFF)),
                        const SizedBox(width: 6),
                        Text(
                          l10n.chapterDecisionPoll,
                          style: GoogleFonts.outfit(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: const Color(0xFF7C4DFF),
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: isClosed
                          ? Colors.grey.withValues(alpha: 0.15)
                          : Colors.redAccent.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isClosed ? Icons.lock_clock_rounded : Icons.timer_outlined,
                          size: 13,
                          color: isClosed ? Colors.grey : Colors.redAccent,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          isClosed
                              ? l10n.pollClosed
                              : _formatRemaining(poll.expiresAt),
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: isClosed ? Colors.grey : Colors.redAccent,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Question
              Text(
                poll.question,
                style: GoogleFonts.outfit(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: widget.isDark ? Colors.white : Colors.black87,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 8),

              // Subtitle
              Text(
                l10n.pollSubtitleDesc(poll.totalVotes),
                style: GoogleFonts.outfit(
                  fontSize: 12,
                  color: widget.isDark ? Colors.white60 : Colors.black54,
                ),
              ),
              const SizedBox(height: 18),

              // Options list
              ...List.generate(poll.options.length, (idx) {
                final letterKey = idx < _optionLetters.length ? _optionLetters[idx] : '${idx + 1}';
                final choiceIndex = idx.toString();
                final title = poll.options[idx];
                final percentage = poll.getPercentage(idx);
                final votes = poll.getVotes(idx);
                final isSelected = effectiveUserVote == choiceIndex || effectiveUserVote == letterKey;
                final accentColor = _optionColors[idx % _optionColors.length];

                return Padding(
                  padding: EdgeInsets.only(bottom: idx == poll.options.length - 1 ? 0 : 10),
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
                  ),
                );
              }),
            ],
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
  }) {
    return GestureDetector(
      onTap: hasVoted ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        height: 54,
        decoration: BoxDecoration(
          color: widget.isDark ? Colors.black.withValues(alpha: 0.35) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? accentColor
                : (widget.isDark ? Colors.white12 : Colors.black12),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: accentColor.withValues(alpha: 0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ]
              : null,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Stack(
            children: [
              // Animated Percentage Bar Fill
              if (hasVoted)
                FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: (percentage / 100.0).clamp(0.0, 1.0),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          accentColor.withValues(alpha: 0.35),
                          accentColor.withValues(alpha: 0.18),
                        ],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                    ),
                  ),
                ),

              // Content row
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
                            : accentColor.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: isSelected
                            ? const Icon(Icons.check, size: 16, color: Colors.white)
                            : Text(
                                choiceKey,
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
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
                        style: GoogleFonts.outfit(
                          fontSize: 14,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                          color: widget.isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                    ),
                    if (hasVoted)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            l10n.pollVoteCount(votes),
                            style: GoogleFonts.outfit(
                              fontSize: 11,
                              color: widget.isDark ? Colors.white38 : Colors.black38,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "%${percentage.toStringAsFixed(0)}",
                            style: GoogleFonts.outfit(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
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

