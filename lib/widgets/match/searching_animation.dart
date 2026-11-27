import 'package:flutter/material.dart';
import 'dart:ui' as ui;

class SearchingAnimation extends StatefulWidget {
  const SearchingAnimation({super.key});

  @override
  State<SearchingAnimation> createState() => _SearchingAnimationState();
}

class _SearchingAnimationState extends State<SearchingAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _SearchingPainter(_controller),
      child: const SizedBox(
        width: 150,
        height: 150,
      ),
    );
  }
}

class _SearchingPainter extends CustomPainter {
  final Animation<double> _animation;

  _SearchingPainter(this._animation) : super(repaint: _animation);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = size.width / 2;

    for (int i = 0; i < 4; i++) {
      final double progress = (_animation.value + (i / 4.0)) % 1.0;
      final double radius = maxRadius * progress;
      final double opacity = (1.0 - progress).clamp(0.0, 0.8);

      final paint = Paint()
        ..shader = ui.Gradient.radial(
          center,
          radius,
          [
            Colors.orange.withOpacity(opacity),
            Colors.orange.withOpacity(0),
          ],
          [0.8, 1.0],
        )
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.0;

      canvas.drawCircle(center, radius, paint);
    }

    // Simplified glow without MaskFilter.blur
    final glowPaint = Paint()
      ..color = Colors.orange.withOpacity(0.2)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, maxRadius * 0.45, glowPaint);

    final iconPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFFFF6B6B), Color(0xFFFF8E53)],
      ).createShader(Rect.fromCircle(center: center, radius: maxRadius * 0.3))
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, maxRadius * 0.3, iconPaint);

    final icon = Icons.favorite_rounded;
    final textPainter = TextPainter(
      text: TextSpan(
        text: String.fromCharCode(icon.codePoint),
        style: TextStyle(
          fontSize: maxRadius * 0.4,
          fontFamily: icon.fontFamily,
          package: icon.fontPackage,
          color: Colors.white,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(center.dx - textPainter.width / 2, center.dy - textPainter.height / 2),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
