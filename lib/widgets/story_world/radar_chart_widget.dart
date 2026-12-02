import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// A beautiful radar/spider chart widget for character personality traits.
/// Draws a polygon with trait labels and color-filled values.
class RadarChartWidget extends StatelessWidget {
  /// Map of trait names to values (1-10)
  final Map<String, double> traits;
  final double size;
  final Color color;

  const RadarChartWidget({
    super.key,
    required this.traits,
    this.size = 180,
    this.color = Colors.amber,
  });

  @override
  Widget build(BuildContext context) {
    if (traits.isEmpty) return const SizedBox.shrink();
    return SizedBox(
      width: size + 60,
      height: size + 60,
      child: CustomPaint(
        painter: _RadarChartPainter(
          traits: traits,
          color: color,
          isDark: Theme.of(context).brightness == Brightness.dark,
        ),
      ),
    );
  }
}

class _RadarChartPainter extends CustomPainter {
  final Map<String, double> traits;
  final Color color;
  final bool isDark;

  _RadarChartPainter({
    required this.traits,
    required this.color,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (min(size.width, size.height) / 2) - 30;
    final count = traits.length;
    final angleStep = (2 * pi) / count;

    // Draw concentric rings
    for (int ring = 1; ring <= 5; ring++) {
      final ringRadius = radius * (ring / 5);
      final ringPaint = Paint()
        ..color = isDark
            ? Colors.white.withValues(alpha: 0.06)
            : Colors.black.withValues(alpha: 0.06)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8;
      final ringPath = Path();
      for (int i = 0; i < count; i++) {
        final angle = -pi / 2 + i * angleStep;
        final x = center.dx + ringRadius * cos(angle);
        final y = center.dy + ringRadius * sin(angle);
        if (i == 0) {
          ringPath.moveTo(x, y);
        } else {
          ringPath.lineTo(x, y);
        }
      }
      ringPath.close();
      canvas.drawPath(ringPath, ringPaint);
    }

    // Draw axis lines
    final axisPaint = Paint()
      ..color = isDark
          ? Colors.white.withValues(alpha: 0.1)
          : Colors.black.withValues(alpha: 0.08)
      ..strokeWidth = 0.5;
    for (int i = 0; i < count; i++) {
      final angle = -pi / 2 + i * angleStep;
      final x = center.dx + radius * cos(angle);
      final y = center.dy + radius * sin(angle);
      canvas.drawLine(center, Offset(x, y), axisPaint);
    }

    // Draw data polygon
    final dataPath = Path();
    final values = traits.values.toList();
    final labels = traits.keys.toList();

    for (int i = 0; i < count; i++) {
      final value = (values[i] / 10).clamp(0.0, 1.0);
      final angle = -pi / 2 + i * angleStep;
      final x = center.dx + radius * value * cos(angle);
      final y = center.dy + radius * value * sin(angle);
      if (i == 0) {
        dataPath.moveTo(x, y);
      } else {
        dataPath.lineTo(x, y);
      }
    }
    dataPath.close();

    // Fill
    final fillPaint = Paint()
      ..color = color.withValues(alpha: 0.2)
      ..style = PaintingStyle.fill;
    canvas.drawPath(dataPath, fillPaint);

    // Stroke
    final strokePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;
    canvas.drawPath(dataPath, strokePaint);

    // Draw dots on vertices
    for (int i = 0; i < count; i++) {
      final value = (values[i] / 10).clamp(0.0, 1.0);
      final angle = -pi / 2 + i * angleStep;
      final x = center.dx + radius * value * cos(angle);
      final y = center.dy + radius * value * sin(angle);
      canvas.drawCircle(
        Offset(x, y),
        4,
        Paint()..color = color,
      );
      canvas.drawCircle(
        Offset(x, y),
        2,
        Paint()..color = Colors.white,
      );
    }

    // Draw labels
    for (int i = 0; i < count; i++) {
      final angle = -pi / 2 + i * angleStep;
      final labelRadius = radius + 18;
      final x = center.dx + labelRadius * cos(angle);
      final y = center.dy + labelRadius * sin(angle);

      final textPainter = TextPainter(
        text: TextSpan(
          text: labels[i],
          style: TextStyle(
            fontFamily: GoogleFonts.outfit().fontFamily,
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white60 : Colors.black54,
          ),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(x - textPainter.width / 2, y - textPainter.height / 2),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RadarChartPainter old) =>
      old.traits != traits || old.color != color || old.isDark != isDark;
}
