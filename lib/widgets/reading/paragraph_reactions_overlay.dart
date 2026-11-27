import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/reaction_service.dart';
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
  Map<int, Map<String, int>> _paragraphReactions = {};
  int? _showingPickerForParagraph;
  Offset? _pickerPosition;

  @override
  void initState() {
    super.initState();
    _loadReactions();
  }

  void _loadReactions() {
    _reactionService
        .streamChapterReactions(
      storyId: widget.storyId,
      chapterId: widget.chapterId,
    )
        .listen((reactions) {
      if (mounted) {
        setState(() => _paragraphReactions = reactions);
      }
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final totalReactions =
        reactions.values.fold(0, (sum, count) => sum + count);

    // Sort by count
    final sortedReactions = reactions.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[900] : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppLocalizations.of(context)!.reactionsLabel,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${totalReactions} ${AppLocalizations.of(context)!.totalLabel}',
                  style: TextStyle(
                    color: Colors.orange[700],
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Reaction list
          ...sortedReactions.map((entry) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Text(entry.key, style: const TextStyle(fontSize: 28)),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: entry.value / totalReactions,
                          backgroundColor: Colors.grey.withOpacity(0.2),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            _getEmojiColor(entry.key),
                          ),
                          minHeight: 8,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${entry.value}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white70 : Colors.black54,
                      ),
                    ),
                  ],
                ),
              )),

          const SizedBox(height: 20),

          // Add reaction button
          Center(
            child: EmojiReactionBar(
              storyId: storyId,
              chapterId: chapterId,
              paragraphIndex: paragraphIndex,
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Color _getEmojiColor(String emoji) {
    switch (emoji) {
      case '😍':
        return Colors.pink;
      case '🔥':
        return Colors.orange;
      case '😢':
        return Colors.blue;
      case '😱':
        return Colors.purple;
      case '❤️':
        return Colors.red;
      case '😂':
        return Colors.yellow[700]!;
      case '👏':
        return Colors.teal;
      case '🤯':
        return Colors.deepPurple;
      default:
        return Colors.grey;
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
          onTap: _togglePicker,
          onLongPress: widget.onLongPress,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _currentEmoji != null
                  ? Colors.orange.withOpacity(0.1)
                  : Colors.grey.withOpacity(0.1),
              shape: BoxShape.circle,
              border: Border.all(
                color: _currentEmoji != null
                    ? Colors.orange
                    : Colors.grey.withOpacity(0.3),
                width: 2,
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
