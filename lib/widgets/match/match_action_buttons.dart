import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

class MatchActionButtons extends StatelessWidget {
  final CardSwiperController controller;
  final VoidCallback onUndo;
  const MatchActionButtons({
    super.key,
    required this.controller,
    required this.onUndo,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(bottom: 24, left: 24, right: 24),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isDark ? Colors.white.withOpacity(0.03) : Colors.black.withOpacity(0.01),
          borderRadius: BorderRadius.circular(40),
          border: Border.all(
            color: isDark ? Colors.white.withOpacity(0.08) : Colors.black.withOpacity(0.03),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: isDark ? Colors.black26 : Colors.grey.withOpacity(0.03),
              blurRadius: 20,
              offset: const Offset(0, 10),
            )
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Undo (Reload)
            ScaleButton(
              onPressed: () {
                HapticFeedback.lightImpact();
                onUndo();
              },
              icon: Icons.undo_rounded,
              color: const Color(0xFFF7D12D), // Yellow
              size: 45,
              iconSize: 22,
              isDark: isDark,
            ),

            // Dislike (Pass)
            ScaleButton(
              onPressed: () {
                HapticFeedback.mediumImpact();
                controller.swipe(CardSwiperDirection.left);
              },
              icon: Icons.close_rounded,
              color: const Color(0xFFFF4458), // Red
              size: 60,
              iconSize: 32,
              isDark: isDark,
            ),

            // Super Like
            ScaleButton(
              onPressed: () {
                HapticFeedback.heavyImpact();
                controller.swipe(CardSwiperDirection.top);
              },
              icon: Icons.star_rounded,
              color: const Color(0xFF21D4FD), // Cyan
              size: 50,
              iconSize: 26,
              isDark: isDark,
            ),

            // Like
            ScaleButton(
              onPressed: () {
                HapticFeedback.mediumImpact();
                controller.swipe(CardSwiperDirection.right);
              },
              icon: Icons.favorite_rounded,
              color: const Color(0xFF24FE41), // Green
              size: 60,
              iconSize: 32,
              isDark: isDark,
            ),
          ],
        ),
      ),
    );
  }
}

class ScaleButton extends StatefulWidget {
  final VoidCallback onPressed;
  final IconData icon;
  final Color color;
  final double size;
  final double iconSize;
  final bool hasShadow;
  final bool isDark;
  final bool isMinimal;

  const ScaleButton({
    super.key,
    required this.onPressed,
    required this.icon,
    required this.color,
    required this.size,
    required this.iconSize,
    this.hasShadow = true,
    required this.isDark,
    this.isMinimal = false,
  });

  @override
  State<ScaleButton> createState() => _ScaleButtonState();
}

class _ScaleButtonState extends State<ScaleButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 100));
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.85)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    _controller.forward();
  }

  void _onTapUp(TapUpDetails details) {
    _controller.reverse();
    widget.onPressed();
  }

  void _onTapCancel() {
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) => Transform.scale(
          scale: _scaleAnimation.value,
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: widget.isDark ? Colors.white.withOpacity(0.06) : Colors.white,
              border: Border.all(color: widget.color.withOpacity(0.24), width: 1.5),
              boxShadow: widget.hasShadow
                  ? [
                      BoxShadow(
                        color: widget.color.withOpacity(0.15), // Color-matched glowing halo!
                        blurRadius: 18,
                        offset: const Offset(0, 6),
                      ),
                    ]
                  : null,
            ),
            child: Icon(widget.icon,
                color: widget.color, // Pure matching color
                size: widget.iconSize),
          ),
        ),
      ),
    );
  }
}
