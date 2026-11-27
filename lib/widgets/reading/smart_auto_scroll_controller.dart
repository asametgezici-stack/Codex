import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';

/// Controller for smooth hands-free sub-pixel auto-scrolling
class SmartAutoScrollController {
  final ScrollController scrollController;
  Ticker? _ticker;
  double speedMultiplier = 1.0; // 0.5x to 3.0x
  bool isRunning = false;
  bool isPausedByUser = false;

  final VoidCallback onStateChanged;

  SmartAutoScrollController({
    required this.scrollController,
    required this.onStateChanged,
    required TickerProvider vsync,
  }) {
    _ticker = vsync.createTicker(_onTick);
  }

  void _onTick(Duration elapsed) {
    if (!isRunning || isPausedByUser || !scrollController.hasClients) return;

    final maxScroll = scrollController.position.maxScrollExtent;
    final currentScroll = scrollController.offset;

    if (currentScroll >= maxScroll) {
      stop();
      return;
    }

    // Base speed: 32 pixels per second at 1.0x (approx. 220 words per minute)
    const basePixelsPerFrame = 0.55;
    final delta = basePixelsPerFrame * speedMultiplier;

    scrollController.jumpTo((currentScroll + delta).clamp(0.0, maxScroll));
  }

  void start() {
    isRunning = true;
    isPausedByUser = false;
    _ticker?.start();
    onStateChanged();
  }

  void pause() {
    isPausedByUser = true;
    onStateChanged();
  }

  void resume() {
    isPausedByUser = false;
    if (!isRunning) {
      start();
    } else {
      onStateChanged();
    }
  }

  void toggle() {
    if (isRunning && !isPausedByUser) {
      pause();
    } else {
      resume();
    }
  }

  void setSpeed(double speed) {
    speedMultiplier = speed.clamp(0.5, 3.0);
    onStateChanged();
  }

  void stop() {
    isRunning = false;
    isPausedByUser = false;
    _ticker?.stop();
    onStateChanged();
  }

  void dispose() {
    _ticker?.dispose();
  }
}

/// Floating HUD displayed at the bottom when hands-free auto-scroll is active
class SmartAutoScrollOverlay extends StatelessWidget {
  final SmartAutoScrollController controller;
  final bool isDark;
  final VoidCallback onClose;

  const SmartAutoScrollOverlay({
    super.key,
    required this.controller,
    required this.isDark,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: isDark
                ? const Color(0xFF1E1E2E).withValues(alpha: 0.85)
                : Colors.white.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: isDark ? Colors.white.withValues(alpha: 0.15) : Colors.black.withValues(alpha: 0.08),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon tag
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.remove_red_eye_rounded, color: Colors.orange, size: 16),
              ),
              const SizedBox(width: 10),

              // Play / Pause Toggle
              IconButton(
                iconSize: 24,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: Icon(
                  controller.isRunning && !controller.isPausedByUser
                      ? Icons.pause_circle_filled_rounded
                      : Icons.play_circle_filled_rounded,
                  color: Colors.orange,
                ),
                onPressed: controller.toggle,
              ),
              const SizedBox(width: 12),

              // Speed selector buttons (0.8x, 1.0x, 1.5x, 2.0x)
              ...[0.8, 1.0, 1.5, 2.0].map((speed) {
                final isSelected = (controller.speedMultiplier - speed).abs() < 0.1;
                return GestureDetector(
                  onTap: () => controller.setSpeed(speed),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Colors.orange
                          : (isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.05)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      "${speed}x",
                      style: GoogleFonts.outfit(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: isSelected
                            ? Colors.white
                            : (isDark ? Colors.white70 : Colors.black87),
                      ),
                    ),
                  ),
                );
              }),

              const SizedBox(width: 8),
              // Close button
              IconButton(
                iconSize: 18,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: Icon(Icons.close_rounded, color: isDark ? Colors.white54 : Colors.black45),
                onPressed: () {
                  controller.stop();
                  onClose();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
