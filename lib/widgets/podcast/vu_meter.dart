import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

/// Professional VU Meter Widget with LED-style indicators
class VUMeter extends StatelessWidget {
  final double level; // -60 to 0 dB range
  final double peakLevel;
  final bool isRecording;
  final bool vertical;

  const VUMeter({
    super.key,
    required this.level,
    this.peakLevel = -60,
    this.isRecording = false,
    this.vertical = true,
  });

  @override
  Widget build(BuildContext context) {
    return vertical ? _buildVerticalMeter() : _buildHorizontalMeter();
  }

  Widget _buildVerticalMeter() {
    return Container(
      width: 24,
      height: 150,
      decoration: BoxDecoration(
        color: const Color(0xFF0A0A0A),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: const Color(0xFF333333), width: 1),
      ),
      child: Column(
        children: [
          // dB Labels
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text('0', style: TextStyle(fontSize: 8, color: Colors.red[300])),
          ),
          // LED Bars
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return _buildLEDs(constraints.maxHeight, true);
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text('-60', style: TextStyle(fontSize: 8, color: Colors.grey[600])),
          ),
        ],
      ),
    );
  }

  Widget _buildHorizontalMeter() {
    return Container(
      height: 20,
      decoration: BoxDecoration(
        color: const Color(0xFF0A0A0A),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: const Color(0xFF333333), width: 1),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return _buildLEDs(constraints.maxWidth, false);
        },
      ),
    );
  }

  Widget _buildLEDs(double size, bool isVertical) {
    const ledCount = 20;
    final ledSize = size / ledCount - 1;
    
    // Convert dB to 0-1 range (approximate)
    // -60 dB = 0, 0 dB = 1
    final normalizedLevel = ((level + 60) / 60).clamp(0.0, 1.0);
    final normalizedPeak = ((peakLevel + 60) / 60).clamp(0.0, 1.0);
    final activeLeds = (normalizedLevel * ledCount).floor();
    final peakLed = (normalizedPeak * ledCount).floor();

    List<Widget> leds = [];
    for (int i = 0; i < ledCount; i++) {
      final ledIndex = isVertical ? (ledCount - 1 - i) : i;
      final isActive = ledIndex < activeLeds;
      final isPeak = ledIndex == peakLed && isRecording;
      
      Color ledColor;
      if (ledIndex >= ledCount * 0.85) {
        // Red zone (top 15%)
        ledColor = isActive || isPeak ? Colors.red : Colors.red.withValues(alpha: 0.15);
      } else if (ledIndex >= ledCount * 0.65) {
        // Yellow zone (65-85%)
        ledColor = isActive || isPeak ? Colors.amber : Colors.amber.withValues(alpha: 0.15);
      } else {
        // Green zone (bottom 65%)
        ledColor = isActive || isPeak ? const Color(0xFF00FF00) : const Color(0xFF00FF00).withValues(alpha: 0.15);
      }

      leds.add(
        AnimatedContainer(
          duration: const Duration(milliseconds: 50),
          width: isVertical ? double.infinity : ledSize,
          height: isVertical ? ledSize : double.infinity,
          margin: EdgeInsets.only(
            bottom: isVertical ? 1 : 0,
            right: isVertical ? 0 : 1,
          ),
          decoration: BoxDecoration(
            color: ledColor,
            borderRadius: BorderRadius.circular(1),
            boxShadow: isActive || isPeak
                ? [BoxShadow(color: ledColor.withValues(alpha: 0.5), blurRadius: 4)]
                : null,
          ),
        ),
      );
    }

    return isVertical
        ? Column(mainAxisAlignment: MainAxisAlignment.end, children: leds)
        : Row(children: leds);
  }
}

/// Dual Channel VU Meter (Left/Right)
class DualVUMeter extends StatelessWidget {
  final double leftLevel;
  final double rightLevel;
  final double leftPeak;
  final double rightPeak;
  final bool isRecording;

  const DualVUMeter({
    super.key,
    required this.leftLevel,
    required this.rightLevel,
    this.leftPeak = -60,
    this.rightPeak = -60,
    this.isRecording = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFF0D0D0D),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF2A2A2A)),
      ),
      child: Column(
        children: [
          // Labels
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('L', style: TextStyle(fontSize: 10, color: Colors.grey[500], fontWeight: FontWeight.bold)),
              const SizedBox(width: 16),
              Text('R', style: TextStyle(fontSize: 10, color: Colors.grey[500], fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 4),
          // Meters
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              VUMeter(
                level: leftLevel,
                peakLevel: leftPeak,
                isRecording: isRecording,
              ),
              const SizedBox(width: 8),
              VUMeter(
                level: rightLevel,
                peakLevel: rightPeak,
                isRecording: isRecording,
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Recording indicator
          if (isRecording)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.red,
                    boxShadow: [
                      BoxShadow(color: Colors.red.withValues(alpha: 0.5), blurRadius: 8),
                    ],
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  AppLocalizations.of(context)!.podcastRecBadge,
                  style: TextStyle(fontSize: 10, color: Colors.red[400], fontWeight: FontWeight.bold),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

/// Animated waveform visualizer for recording
class RecordingWaveform extends StatefulWidget {
  final List<double> amplitudes;
  final bool isRecording;
  final Color activeColor;
  final Color inactiveColor;

  const RecordingWaveform({
    super.key,
    required this.amplitudes,
    this.isRecording = false,
    this.activeColor = Colors.redAccent,
    this.inactiveColor = const Color(0xFF333333),
  });

  @override
  State<RecordingWaveform> createState() => _RecordingWaveformState();
}

class _RecordingWaveformState extends State<RecordingWaveform>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        return CustomPaint(
          painter: _WaveformPainter(
            amplitudes: widget.amplitudes,
            isRecording: widget.isRecording,
            activeColor: widget.activeColor,
            inactiveColor: widget.inactiveColor,
            pulseValue: widget.isRecording ? _pulseController.value : 0,
          ),
          child: Container(),
        );
      },
    );
  }
}

class _WaveformPainter extends CustomPainter {
  final List<double> amplitudes;
  final bool isRecording;
  final Color activeColor;
  final Color inactiveColor;
  final double pulseValue;

  _WaveformPainter({
    required this.amplitudes,
    required this.isRecording,
    required this.activeColor,
    required this.inactiveColor,
    required this.pulseValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    final barWidth = size.width / amplitudes.length;
    final centerY = size.height / 2;

    for (int i = 0; i < amplitudes.length; i++) {
      // Normalize amplitude from dB (-160 to 0) to 0-1 range
      final normalizedAmp = ((amplitudes[i] + 160) / 160).clamp(0.0, 1.0);
      final barHeight = normalizedAmp * size.height * 0.8;

      // Gradient effect based on position and recording state
      final progress = i / amplitudes.length;
      if (isRecording) {
        paint.color = Color.lerp(
          activeColor.withValues(alpha: 0.5 + pulseValue * 0.3),
          activeColor,
          progress,
        )!;
      } else {
        paint.color = inactiveColor;
      }

      final x = i * barWidth + barWidth / 2;
      canvas.drawLine(
        Offset(x, centerY - barHeight / 2),
        Offset(x, centerY + barHeight / 2),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _WaveformPainter oldDelegate) {
    return oldDelegate.amplitudes != amplitudes ||
        oldDelegate.isRecording != isRecording ||
        oldDelegate.pulseValue != pulseValue;
  }
}
