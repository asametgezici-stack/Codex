import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import '../../theme/mobile_folio_theme.dart';

/// Controller for smooth hands-free sub-pixel auto-scrolling
class SmartAutoScrollController {
  final ScrollController scrollController;
  Ticker? _ticker;
  Duration? _lastElapsed;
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
    if (!isRunning || isPausedByUser || !scrollController.hasClients) {
      _lastElapsed = elapsed;
      return;
    }

    final double dtSeconds;
    if (_lastElapsed == null) {
      dtSeconds = 1.0 / 60.0;
    } else {
      dtSeconds =
          ((elapsed - _lastElapsed!).inMicroseconds / 1000000.0).clamp(0.0, 0.05);
    }
    _lastElapsed = elapsed;

    final maxScroll = scrollController.position.maxScrollExtent;
    final currentScroll = scrollController.offset;

    if (currentScroll >= maxScroll) {
      stop();
      return;
    }

    // Time-based speed: 33 px/s at 1.0x across 60Hz, 90Hz, and 120Hz displays
    const basePixelsPerSecond = 33.0;
    final delta = basePixelsPerSecond * speedMultiplier * dtSeconds;

    scrollController.jumpTo((currentScroll + delta).clamp(0.0, maxScroll));
  }

  void start() {
    isRunning = true;
    isPausedByUser = false;
    _lastElapsed = null;
    _ticker?.start();
    onStateChanged();
  }

  void pause() {
    isPausedByUser = true;
    _lastElapsed = null;
    onStateChanged();
  }

  void resume() {
    isPausedByUser = false;
    _lastElapsed = null;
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
    _lastElapsed = null;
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
    final t = context.folio;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: t.contrastBlock,
        borderRadius: BorderRadius.circular(FolioMetrics.capsuleRadius),
        border: Border.all(
          color: t.contrastBlock,
          width: FolioMetrics.hairline,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.22),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: t.signalCoral.withValues(alpha: 0.18),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.remove_red_eye_rounded,
                color: t.signalCoral, size: 15),
          ),
          const SizedBox(width: 6),
          IconButton(
            iconSize: 26,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            style: IconButton.styleFrom(
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              minimumSize: const Size(30, 30),
              padding: EdgeInsets.zero,
            ),
            icon: Icon(
              controller.isRunning && !controller.isPausedByUser
                  ? Icons.pause_circle_filled_rounded
                  : Icons.play_circle_filled_rounded,
              color: t.signalCoral,
            ),
            onPressed: () {
              HapticFeedback.lightImpact();
              controller.toggle();
            },
          ),
          const SizedBox(width: 6),
          Flexible(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [0.8, 1.0, 1.5, 2.0].map((speed) {
                  final isSelected =
                      (controller.speedMultiplier - speed).abs() < 0.1;
                  return GestureDetector(
                    onTap: () {
                      HapticFeedback.selectionClick();
                      controller.setSpeed(speed);
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 2.5),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7.5, vertical: 4),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? t.signalCoral
                            : t.contrastInk.withValues(alpha: 0.1),
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.innerRadius),
                      ),
                      child: Text(
                        "${speed}x",
                        style: FolioTypography.mono(
                          fontSize: 11,
                          color: isSelected ? Colors.white : t.contrastInk,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(width: 6),
          IconButton(
            iconSize: 18,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            style: IconButton.styleFrom(
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              minimumSize: const Size(28, 28),
              padding: EdgeInsets.zero,
            ),
            icon: Icon(Icons.close_rounded,
                color: t.contrastInk.withValues(alpha: 0.7)),
            onPressed: () {
              controller.stop();
              onClose();
            },
          ),
        ],
      ),
    );
  }
}
