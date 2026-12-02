import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/reaction_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import 'emoji_reaction_bar.dart';

/// Overlay widget that displays reactions alongside paragraphs
class ParagraphReactionsOverlay extends StatefulWidget {
  final String storyId;
  final String chapterId;
  final int paragraphCount;
  final ScrollController? scrollController;
  final List<GlobalKey> paragraphKeys;
  final Color textColor;
  final Color backgroundColor;

  const ParagraphReactionsOverlay({
    super.key,
    required this.storyId,
    required this.chapterId,
    required this.paragraphCount,
    required this.paragraphKeys,
    this.scrollController,
    this.textColor = Colors.black87,
    this.backgroundColor = Colors.white,
  });

  @override
  State<ParagraphReactionsOverlay> createState() =>
      _ParagraphReactionsOverlayState();
}

class _ParagraphReactionsOverlayState extends State<ParagraphReactionsOverlay> {
  final ReactionService _reactionService = ReactionService();
  StreamSubscription<Map<int, Map<String, int>>>? _reactionsSub;
  Map<int, Map<String, int>> _paragraphReactions = {};
  int? _showingPickerForParagraph;
  Offset? _pickerPosition;

  @override
  void initState() {
    super.initState();
    _loadReactions();
  }

  @override
  void didUpdateWidget(ParagraphReactionsOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.storyId != widget.storyId ||
        oldWidget.chapterId != widget.chapterId) {
      _loadReactions();
    }
  }

  @override
  void dispose() {
    _reactionsSub?.cancel();
    super.dispose();
  }

  void _loadReactions() {
    _reactionsSub?.cancel();
    _reactionsSub = _reactionService
        .streamChapterReactions(
      storyId: widget.storyId,
      chapterId: widget.chapterId,
    )
        .listen((reactions) {
      if (mounted) {
        setState(() => _paragraphReactions = reactions);
      }
    }, onError: (Object e) {
      debugPrint('ParagraphReactionsOverlay stream error: $e');
    });
  }

  void _showEmojiPicker(int paragraphIndex, Offset position) {
    setState(() {
      _showingPickerForParagraph = paragraphIndex;
      _pickerPosition = position;
    });
  }

  void _hideEmojiPicker() {
    setState(() {
      _showingPickerForParagraph = null;
      _pickerPosition = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Reaction indicators on the side
        ..._buildReactionIndicators(),

        // Emoji picker popup
        if (_showingPickerForParagraph != null && _pickerPosition != null)
          EmojiPickerPopup(
            storyId: widget.storyId,
            chapterId: widget.chapterId,
            paragraphIndex: _showingPickerForParagraph!,
            position: _pickerPosition!,
            onClose: _hideEmojiPicker,
          ),
      ],
    );
  }

  List<Widget> _buildReactionIndicators() {
    final indicators = <Widget>[];

    for (int i = 0; i < widget.paragraphCount; i++) {
      final reactions = _paragraphReactions[i];
      if (reactions != null && reactions.isNotEmpty) {
        // Calculate position based on paragraph key
        if (i < widget.paragraphKeys.length) {
          final key = widget.paragraphKeys[i];
          final renderBox =
              key.currentContext?.findRenderObject() as RenderBox?;
          if (renderBox != null) {
            final position = renderBox.localToGlobal(Offset.zero);
            indicators.add(
              Positioned(
                right: 8,
                top: position.dy,
                child: ReactionCountsDisplay(
                  reactions: reactions,
                  compact: true,
                  onTap: () => _showEmojiPicker(i, position),
                ),
              ),
            );
          }
        }
      }
    }

    return indicators;
  }
}

/// Bottom sheet for viewing all reactions on a paragraph
class ParagraphReactionsSheet extends StatelessWidget {
  final String storyId;
  final String chapterId;
  final int paragraphIndex;
  final Map<String, int> reactions;

  const ParagraphReactionsSheet({
    super.key,
    required this.storyId,
    required this.chapterId,
    required this.paragraphIndex,
    required this.reactions,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final totalReactions =
        reactions.values.fold(0, (sum, count) => sum + count);

    final sortedReactions = reactions.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Container(
      padding: EdgeInsets.fromLTRB(
          20, 14, 20, MediaQuery.of(context).padding.bottom + 20),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: const BorderRadius.vertical(
            top: Radius.circular(FolioMetrics.outerRadius)),
        border: Border.all(
            color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: t.borderSubtle,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppLocalizations.of(context)!.reactionsLabel,
                style: FolioTypography.display(fontSize: 20, color: t.inkPrimary),
              ),
              FolioMonoBadge(
                label:
                    '$totalReactions ${AppLocalizations.of(context)!.totalLabel}',
                backgroundColor: t.signalCoral.withValues(alpha: 0.14),
                textColor: t.signalCoral,
              ),
            ],
          ),
          const SizedBox(height: 18),
          ...sortedReactions.map((entry) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Text(entry.key, style: const TextStyle(fontSize: 26)),
                    const SizedBox(width: 14),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: totalReactions > 0
                              ? entry.value / totalReactions
                              : 0,
                          backgroundColor: t.surfaceElevated,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            _getEmojiColor(entry.key, t),
                          ),
                          minHeight: 8,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${entry.value}',
                      style: FolioTypography.mono(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: t.inkPrimary,
                      ),
                    ),
                  ],
                ),
              )),
          const SizedBox(height: 16),
          Center(
            child: EmojiReactionBar(
              storyId: storyId,
              chapterId: chapterId,
              paragraphIndex: paragraphIndex,
            ),
          ),
        ],
      ),
    );
  }

  Color _getEmojiColor(String emoji, FolioTokens t) {
    switch (emoji) {
      case '😍':
      case '❤️':
        return t.signalCoral;
      case '🔥':
        return t.statusWarning;
      case '😢':
      case '👏':
        return t.petrolTeal;
      case '😂':
        return t.statusSuccess;
      default:
        return t.inkSecondary;
    }
  }
}

/// Floating reaction button for quick access
class QuickReactionButton extends StatefulWidget {
  final String storyId;
  final String chapterId;
  final int paragraphIndex;
  final VoidCallback? onLongPress;

  const QuickReactionButton({
    super.key,
    required this.storyId,
    required this.chapterId,
    required this.paragraphIndex,
    this.onLongPress,
  });

  @override
  State<QuickReactionButton> createState() => _QuickReactionButtonState();
}

class _QuickReactionButtonState extends State<QuickReactionButton>
    with SingleTickerProviderStateMixin {
  bool _showPicker = false;
  String? _currentEmoji;
  late AnimationController _bounceController;

  @override
  void initState() {
    super.initState();
    _bounceController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _loadCurrentReaction();
  }

  @override
  void dispose() {
    _bounceController.dispose();
    super.dispose();
  }

  Future<void> _loadCurrentReaction() async {
    final emoji = await ReactionService().getUserReaction(
      storyId: widget.storyId,
      chapterId: widget.chapterId,
      paragraphIndex: widget.paragraphIndex,
    );
    if (mounted) setState(() => _currentEmoji = emoji);
  }

  void _togglePicker() {
    setState(() => _showPicker = !_showPicker);
    if (_showPicker) {
      _bounceController.forward();
    } else {
      _bounceController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_showPicker)
          EmojiReactionBar(
            storyId: widget.storyId,
            chapterId: widget.chapterId,
            paragraphIndex: widget.paragraphIndex,
            currentEmoji: _currentEmoji,
            onClose: _togglePicker,
            onReactionSelected: (emoji) {
              setState(() => _currentEmoji = emoji);
            },
          ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () {
            HapticFeedback.selectionClick();
            _togglePicker();
          },
          onLongPress: widget.onLongPress,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: _currentEmoji != null
                  ? t.signalCoral.withValues(alpha: 0.14)
                  : t.surfaceCard,
              shape: BoxShape.circle,
              border: Border.all(
                color: _currentEmoji != null ? t.signalCoral : t.borderSubtle,
                width: 1.5,
              ),
            ),
            child: Text(
              _currentEmoji ?? '😊',
              style: const TextStyle(fontSize: 20),
            ),
          ),
        ),
      ],
    );
  }
}
