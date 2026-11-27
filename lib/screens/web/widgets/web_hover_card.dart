import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// 2026 Apple Glassmorphic Hover Card for Web & Desktop.
/// Adds interactive elevation, translateY, glow border, and click cursor.
class WebHoverCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double hoverElevation;
  final double hoverTranslateY;
  final double hoverScale;
  final Color? glowColor;
  final BorderRadius? borderRadius;
  final Duration duration;
  final bool enableGlow;
  final EdgeInsetsGeometry? margin;

  const WebHoverCard({
    super.key,
    required this.child,
    this.onTap,
    this.hoverElevation = 16.0,
    this.hoverTranslateY = -4.0,
    this.hoverScale = 1.015,
    this.glowColor,
    this.borderRadius,
    this.duration = const Duration(milliseconds: 220),
    this.enableGlow = true,
    this.margin,
  });

  @override
  State<WebHoverCard> createState() => _WebHoverCardState();
}

class _WebHoverCardState extends State<WebHoverCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    // If running on touch/mobile, render without hover transforms
    if (!kIsWeb) {
      return GestureDetector(
        onTap: widget.onTap,
        child: widget.child,
      );
    }

    final radius = widget.borderRadius ?? BorderRadius.circular(16);
    final accent = widget.glowColor ?? const Color(0xFFFF9800);

    return MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: widget.duration,
          curve: Curves.easeOutCubic,
          margin: widget.margin,
          transform: Matrix4.identity()
            ..translate(0.0, _isHovered ? widget.hoverTranslateY : 0.0)
            ..scale(_isHovered ? widget.hoverScale : 1.0),
          decoration: BoxDecoration(
            borderRadius: radius,
            boxShadow: _isHovered
                ? [
                    BoxShadow(
                      color: widget.enableGlow
                          ? accent.withValues(alpha: 0.28)
                          : Colors.black.withValues(alpha: 0.18),
                      blurRadius: widget.hoverElevation,
                      spreadRadius: widget.enableGlow ? 1.0 : 0.0,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : [],
          ),
          child: widget.child,
        ),
      ),
    );
  }
}
