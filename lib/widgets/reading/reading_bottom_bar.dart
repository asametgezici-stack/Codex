import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Premium Reading Bottom Bar with enhanced features
class ReadingBottomBar extends StatefulWidget {
  final Color bgColor;
  final Color textColor;
  final bool isLiked;
  final bool isBookmarked;
  final int likesCount;
  final int commentsCount;
  final bool hasPrevious;
  final bool hasNext;
  final VoidCallback onToggleLike;
  final VoidCallback onComment;

  final VoidCallback? onGift;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback? onCollection;
  final VoidCallback? onBookmark;
  final Widget? adWidget;

  const ReadingBottomBar({
    super.key,
    required this.bgColor,
    required this.textColor,
    required this.isLiked,
    this.isBookmarked = false,
    required this.likesCount,
    required this.commentsCount,
    required this.hasPrevious,
    required this.hasNext,
    required this.onToggleLike,
    required this.onComment,
    this.onGift,
    required this.onPrevious,
    required this.onNext,
    this.onCollection,
    this.onBookmark,
    this.adWidget,
  });

  @override
  State<ReadingBottomBar> createState() => _ReadingBottomBarState();
}

class _ReadingBottomBarState extends State<ReadingBottomBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _heartController;
  bool _showHeartAnimation = false;

  @override
  void initState() {
    super.initState();
    _heartController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _heartController.dispose();
    super.dispose();
  }

  void _handleLikeTap() {
    HapticFeedback.lightImpact();
    if (!widget.isLiked) {
      setState(() => _showHeartAnimation = true);
      _heartController.forward(from: 0).then((_) {
        Future.delayed(const Duration(milliseconds: 200), () {
          if (mounted) setState(() => _showHeartAnimation = false);
        });
      });
    }
    widget.onToggleLike();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.bgColor.computeLuminance() < 0.5;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8)
          .copyWith(bottom: MediaQuery.of(context).padding.bottom + 8),
      decoration: BoxDecoration(
        color: widget.bgColor.withOpacity(0.98),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, -8),
          ),
        ],
        border: Border(
          top: BorderSide(
            color: widget.textColor.withOpacity(0.08),
          ),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Main action bar
          Row(
            children: [
              // Previous chapter
              _buildNavButton(
                icon: Icons.arrow_back_ios_new_rounded,
                isEnabled: widget.hasPrevious,
                onTap: widget.onPrevious,
              ),
              
              // Main actions container
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isDark
                          ? [
                              Colors.white.withOpacity(0.05),
                              Colors.white.withOpacity(0.02),
                            ]
                          : [
                              Colors.black.withOpacity(0.03),
                              Colors.black.withOpacity(0.01),
                            ],
                    ),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: widget.textColor.withOpacity(0.05),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Like button with animation
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          _buildActionButton(
                            icon: widget.isLiked 
                                ? Icons.favorite 
                                : Icons.favorite_border_rounded,
                            label: _formatCount(widget.likesCount),
                            color: widget.isLiked ? Colors.red : widget.textColor,
                            onTap: _handleLikeTap,
                            isActive: widget.isLiked,
                          ),
                          // Heart animation
                          if (_showHeartAnimation)
                            Positioned.fill(
                              child: ScaleTransition(
                                scale: Tween<double>(begin: 1.0, end: 2.0)
                                    .animate(_heartController),
                                child: FadeTransition(
                                  opacity: Tween<double>(begin: 1.0, end: 0.0)
                                      .animate(_heartController),
                                  child: const Icon(
                                    Icons.favorite,
                                    color: Colors.red,
                                    size: 22,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                      
                      _buildDivider(),

                      // Comment button
                      _buildActionButton(
                        icon: Icons.chat_bubble_outline_rounded,
                        label: _formatCount(widget.commentsCount),
                        color: widget.textColor,
                        onTap: widget.onComment,
                      ),
                      
                      _buildDivider(),

                      // Gift button - Shows only if onGift is not null
                      if (widget.onGift != null) ...[
                        _buildActionButton(
                          icon: Icons.card_giftcard_rounded,
                          label: '',
                          color: Colors.pinkAccent,
                          onTap: () {
                            HapticFeedback.mediumImpact();
                            widget.onGift!();
                          },
                          showGlow: true,
                        ),
                        _buildDivider(),
                      ],

                      // Collection button
                      if (widget.onCollection != null)
                        _buildActionButton(
                          icon: Icons.library_add_outlined,
                          label: '',
                          color: Colors.teal,
                          onTap: () {
                            HapticFeedback.lightImpact();
                            widget.onCollection!();
                          },
                        ),
                      
                      if (widget.onBookmark != null) ...[
                        _buildDivider(),
                        // Bookmark button
                        _buildActionButton(
                          icon: widget.isBookmarked 
                              ? Icons.bookmark 
                              : Icons.bookmark_border_rounded,
                          label: '',
                          color: widget.isBookmarked 
                              ? Colors.amber 
                              : widget.textColor,
                          onTap: () {
                            HapticFeedback.lightImpact();
                            widget.onBookmark!();
                          },
                          isActive: widget.isBookmarked,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              
              // Next chapter
              _buildNavButton(
                icon: Icons.arrow_forward_ios_rounded,
                isEnabled: widget.hasNext,
                onTap: widget.onNext,
              ),
            ],
          ),
          
          // Ad widget if present
          if (widget.adWidget != null) ...[
            const SizedBox(height: 0),
            widget.adWidget!,
          ],
        ],
      ),
    );
  }

  Widget _buildNavButton({
    required IconData icon,
    required bool isEnabled,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: isEnabled ? () {
        HapticFeedback.selectionClick();
        onTap();
      } : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: isEnabled 
              ? widget.textColor.withOpacity(0.08) 
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          size: 18,
          color: isEnabled 
              ? widget.textColor 
              : widget.textColor.withOpacity(0.2),
        ),
      ),
    );
  }

  Widget _buildActionButton({
    Key? key,
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
    bool isActive = false,
    bool showGlow = false,
  }) {
    return GestureDetector(
      key: key,
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              children: [
                if (showGlow)
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: color.withOpacity(0.4),
                            blurRadius: 8,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                    ),
                  ),
                AnimatedScale(
                  scale: isActive ? 1.1 : 1.0,
                  duration: const Duration(milliseconds: 200),
                  child: Icon(icon, color: color, size: 22),
                ),
              ],
            ),
            if (label.isNotEmpty) ...[
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 20,
      width: 1,
      color: widget.textColor.withOpacity(0.1),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return count.toString();
  }
}
