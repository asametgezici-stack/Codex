import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AnimatedCodyButton extends StatefulWidget {
  final VoidCallback onTap;
  final String title;
  final String subtitle;

  const AnimatedCodyButton({
    super.key,
    required this.onTap,
    required this.title,
    required this.subtitle,
  });

  @override
  State<AnimatedCodyButton> createState() => _AnimatedCodyButtonState();
}

class _AnimatedCodyButtonState extends State<AnimatedCodyButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 24),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final double t = _controller.value * 2 * math.pi;

          return Container(
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.purple.withOpacity(0.3 + 0.2 * math.sin(t)),
                  blurRadius: 12 + 4 * math.cos(t * 1.2),
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                children: [
                  Container(color: const Color(0xFFfd1d1d)),
                  Positioned(
                    left: -30 + 60 * math.sin(t),
                    top: -30 + 40 * math.cos(t * 2),
                    child: Container(
                      width: 150,
                      height: 150,
                      decoration: const BoxDecoration(
                          shape: BoxShape.circle, color: Color(0xFFfcb045)),
                    ),
                  ),
                  Positioned(
                    right: -40 + 50 * math.cos(t),
                    bottom: -20 + 30 * math.sin(t * 2),
                    child: Container(
                      width: 170,
                      height: 170,
                      decoration: const BoxDecoration(
                          shape: BoxShape.circle, color: Color(0xFF833ab4)),
                    ),
                  ),
                  Positioned(
                    left: 60 + 80 * math.sin(t * 2),
                    top: -10 + 50 * math.cos(t),
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: const BoxDecoration(
                          shape: BoxShape.circle, color: Color(0xFFff0080)),
                    ),
                  ),
                  Positioned(
                    right: 40 + 40 * math.cos(t * 2),
                    top: 10 + 30 * math.sin(t * 3),
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: const BoxDecoration(
                          shape: BoxShape.circle, color: Color(0xFFfcb045)),
                    ),
                  ),
                  Positioned.fill(
                    child: BackdropFilter(
                      filter: ui.ImageFilter.blur(sigmaX: 25, sigmaY: 25),
                      child: Container(color: Colors.transparent),
                    ),
                  ),
                  Positioned.fill(
                    child: child!,
                  ),
                ],
              ),
            ),
          );
        },
        child: Row(
          children: [
            const SizedBox(width: 20),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.play_circle_fill,
                  color: Colors.white, size: 32),
            ),
            const SizedBox(width: 16),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  widget.subtitle,
                  style: GoogleFonts.outfit(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios,
                color: Colors.white70, size: 16),
            const SizedBox(width: 20),
          ],
        ),
      ),
    );
  }
}
