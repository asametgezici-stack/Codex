import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MicroInteractionHelper {
  // Trigger standard medium haptic feedback
  static Future<void> triggerHaptic() async {
    try {
      await HapticFeedback.mediumImpact();
    } catch (_) {}
  }

  // Spawns a floating icon at [globalPosition] and animates it upwards and fades it out
  static void showFloatingIcon({
    required BuildContext context,
    required Offset globalPosition,
    required IconData icon,
    required Color color,
  }) {
    // Trigger vibration
    triggerHaptic();

    // Spawn overlay entry
    final OverlayState overlayState = Overlay.of(context);
    late OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) => _FloatingIconAnimator(
        position: globalPosition,
        icon: icon,
        color: color,
        onComplete: () {
          try {
            overlayEntry.remove();
          } catch (_) {}
        },
      ),
    );

    overlayState.insert(overlayEntry);
  }

  static void triggerLike(BuildContext context, Offset globalPosition) {
    showFloatingIcon(
      context: context,
      globalPosition: globalPosition,
      icon: Icons.favorite_rounded,
      color: Colors.redAccent,
    );
  }

  static void triggerLibrary(BuildContext context, Offset globalPosition) {
    showFloatingIcon(
      context: context,
      globalPosition: globalPosition,
      icon: Icons.bookmark_rounded,
      color: Colors.greenAccent.shade700,
    );
  }
}

class _FloatingIconAnimator extends StatefulWidget {
  final Offset position;
  final IconData icon;
  final Color color;
  final VoidCallback onComplete;

  const _FloatingIconAnimator({
    required this.position,
    required this.icon,
    required this.color,
    required this.onComplete,
  });

  @override
  State<_FloatingIconAnimator> createState() => _FloatingIconAnimatorState();
}

class _FloatingIconAnimatorState extends State<_FloatingIconAnimator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacityAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _translationYAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _opacityAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween<double>(begin: 0.0, end: 1.0), weight: 15),
      TweenSequenceItem(tween: ConstantTween<double>(1.0), weight: 55),
      TweenSequenceItem(tween: Tween<double>(begin: 1.0, end: 0.0), weight: 30),
    ]).animate(_controller);

    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween<double>(begin: 0.2, end: 1.4), weight: 20),
      TweenSequenceItem(tween: Tween<double>(begin: 1.4, end: 1.0), weight: 15),
      TweenSequenceItem(tween: ConstantTween<double>(1.0), weight: 65),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _translationYAnimation = Tween<double>(
      begin: 0.0,
      end: -80.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _controller.forward().then((_) => widget.onComplete());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: widget.position.dx - 24, // Center 48px icon on touch coordinate
      top: widget.position.dy - 48,  // Offset slightly higher for thumb visibility
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(0, _translationYAnimation.value),
              child: Transform.scale(
                scale: _scaleAnimation.value,
                child: Opacity(
                  opacity: _opacityAnimation.value,
                  child: Icon(
                    widget.icon,
                    size: 48,
                    color: widget.color,
                    shadows: [
                      Shadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
