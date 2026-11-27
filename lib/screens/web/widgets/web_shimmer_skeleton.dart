import 'package:flutter/material.dart';

/// 2026 Apple Glassmorphic Shimmer Skeleton Loading Placeholder
class WebShimmerSkeleton extends StatefulWidget {
  final double width;
  final double height;
  final double borderRadius;
  final EdgeInsetsGeometry? margin;

  const WebShimmerSkeleton({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius = 16.0,
    this.margin,
  });

  @override
  State<WebShimmerSkeleton> createState() => _WebShimmerSkeletonState();
}

class _WebShimmerSkeletonState extends State<WebShimmerSkeleton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          width: widget.width,
          height: widget.height,
          margin: widget.margin,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            border: Border.all(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.06)
                  : Colors.black.withValues(alpha: 0.04),
              width: 1,
            ),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              stops: [
                (_controller.value - 0.3).clamp(0.0, 1.0),
                _controller.value.clamp(0.0, 1.0),
                (_controller.value + 0.3).clamp(0.0, 1.0),
              ],
              colors: isDark
                  ? [
                      const Color(0xFF141522),
                      const Color(0xFF23253B),
                      const Color(0xFF141522),
                    ]
                  : [
                      const Color(0xFFE8EAED),
                      const Color(0xFFF8F9FA),
                      const Color(0xFFE8EAED),
                    ],
            ),
          ),
        );
      },
    );
  }
}
