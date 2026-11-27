import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../services/reaction_service.dart';

/// Floating emoji reaction bar widget
class EmojiReactionBar extends StatefulWidget {
  final String storyId;
  final String chapterId;
  final int paragraphIndex;
  final String? currentEmoji;
  final VoidCallback? onClose;
  final Function(String emoji)? onReactionSelected;

  const EmojiReactionBar({
    super.key,
    required this.storyId,
    required this.chapterId,
    required this.paragraphIndex,
    this.currentEmoji,
    this.onClose,
    this.onReactionSelected,
  });

  @override
  State<EmojiReactionBar> createState() => _EmojiReactionBarState();
}

class _EmojiReactionBarState extends State<EmojiReactionBar>
    with SingleTickerProviderStateMixin {
  final ReactionService _reactionService = ReactionService();
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  String? _selectedEmoji;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _selectedEmoji = widget.currentEmoji;
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _selectEmoji(String emoji) async {
    if (_isLoading) return;
    
    HapticFeedback.lightImpact();
    
    setState(() => _isLoading = true);
    
    try {
      if (_selectedEmoji == emoji) {
        // Remove reaction if same emoji tapped
        await _reactionService.removeReaction(
          storyId: widget.storyId,
          chapterId: widget.chapterId,
          paragraphIndex: widget.paragraphIndex,
        );
        setState(() => _selectedEmoji = null);
      } else {
        // Add new reaction
        await _reactionService.addReaction(
          storyId: widget.storyId,
          chapterId: widget.chapterId,
          emoji: emoji,
          paragraphIndex: widget.paragraphIndex,
        );
        setState(() => _selectedEmoji = emoji);
      }
      
      widget.onReactionSelected?.call(emoji);
    } catch (e) {
      debugPrint('Error selecting reaction: $e');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
    
    // Auto close after selection
    Future.delayed(const Duration(milliseconds: 300), () {
      widget.onClose?.call();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isDark ? Colors.grey[900] : Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...ReactionService.availableEmojis.map((emoji) => _buildEmojiButton(emoji)),
          ],
        ),
      ),
    );
  }

  Widget _buildEmojiButton(String emoji) {
    final isSelected = _selectedEmoji == emoji;
    
    return GestureDetector(
      onTap: () => _selectEmoji(emoji),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isSelected 
              ? Colors.orange.withOpacity(0.2)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: AnimatedScale(
          scale: isSelected ? 1.3 : 1.0,
          duration: const Duration(milliseconds: 200),
          child: Text(
            emoji,
            style: const TextStyle(fontSize: 24),
          ),
        ),
      ),
    );
  }
}

/// Compact reaction display widget for showing reaction counts
class ReactionCountsDisplay extends StatelessWidget {
  final Map<String, int> reactions;
  final VoidCallback? onTap;
  final bool compact;

  const ReactionCountsDisplay({
    super.key,
    required this.reactions,
    this.onTap,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    if (reactions.isEmpty) return const SizedBox.shrink();
    
    // Sort by count and take top 3
    final sortedEmojis = reactions.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final topEmojis = sortedEmojis.take(3).toList();
    final totalCount = reactions.values.fold(0, (sum, count) => sum + count);
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 6 : 8,
          vertical: compact ? 2 : 4,
        ),
        decoration: BoxDecoration(
          color: Colors.grey.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...topEmojis.map((entry) => Padding(
              padding: const EdgeInsets.only(right: 2),
              child: Text(
                entry.key,
                style: TextStyle(fontSize: compact ? 12 : 14),
              ),
            )),
            if (totalCount > 0) ...[
              const SizedBox(width: 4),
              Text(
                '$totalCount',
                style: TextStyle(
                  fontSize: compact ? 10 : 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Floating emoji picker popup
class EmojiPickerPopup extends StatelessWidget {
  final String storyId;
  final String chapterId;
  final int paragraphIndex;
  final String? currentEmoji;
  final Offset position;
  final VoidCallback onClose;

  const EmojiPickerPopup({
    super.key,
    required this.storyId,
    required this.chapterId,
    required this.paragraphIndex,
    required this.position,
    required this.onClose,
    this.currentEmoji,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Dismiss backdrop
        Positioned.fill(
          child: GestureDetector(
            onTap: onClose,
            child: Container(color: Colors.transparent),
          ),
        ),
        // Emoji bar
        Positioned(
          left: position.dx - 120,
          top: position.dy - 60,
          child: EmojiReactionBar(
            storyId: storyId,
            chapterId: chapterId,
            paragraphIndex: paragraphIndex,
            currentEmoji: currentEmoji,
            onClose: onClose,
          ),
        ),
      ],
    );
  }
}
