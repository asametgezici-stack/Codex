import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';

/// Professional VU Meter Widget with LED-style indicators (-60 to 0 dBFS).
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
    return vertical ? _buildVerticalMeter(context) : _buildHorizontalMeter(context);
  }

  Widget _buildVerticalMeter(BuildContext context) {
    final t = context.folio;
    return Container(
      width: 24,
      height: 150,
      decoration: BoxDecoration(
        color: t.surfaceElevated,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text('0',
                style: FolioTypography.mono(fontSize: 8, color: t.statusDanger)),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return _buildLEDs(t, constraints.maxHeight, true);
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text('-60',
                style: FolioTypography.mono(fontSize: 8, color: t.inkMuted)),
          ),
        ],
      ),
    );
  }

  Widget _buildHorizontalMeter(BuildContext context) {
    final t = context.folio;
    return Container(
      height: 14,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: t.surfaceElevated,
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return _buildLEDs(t, constraints.maxWidth, false);
        },
      ),
    );
  }

  Widget _buildLEDs(FolioTokens t, double size, bool isVertical) {
    const ledCount = 22;
    final ledSize = ((size / ledCount) - 1.5).clamp(2.0, 24.0);

    final normalizedLevel = ((level + 60) / 60).clamp(0.0, 1.0);
    final normalizedPeak = ((peakLevel + 60) / 60).clamp(0.0, 1.0);
    final activeLeds = (normalizedLevel * ledCount).round();
    final peakLed = (normalizedPeak * ledCount).round().clamp(0, ledCount - 1);

    final leds = <Widget>[];
    for (int i = 0; i < ledCount; i++) {
      final ledIndex = isVertical ? (ledCount - 1 - i) : i;
      final isActive = ledIndex < activeLeds;
      final isPeak = ledIndex == peakLed && isRecording && peakLevel > -54;

      Color baseColor;
      if (ledIndex >= ledCount * 0.86) {
        baseColor = t.statusDanger;
      } else if (ledIndex >= ledCount * 0.62) {
        baseColor = t.signalCoral;
      } else {
        baseColor = t.statusSuccess;
      }

      final ledColor =
          (isActive || isPeak) ? baseColor : baseColor.withValues(alpha: 0.16);

      leds.add(
        Container(
          width: isVertical ? double.infinity : ledSize,
          height: isVertical ? ledSize : double.infinity,
          margin: EdgeInsets.only(
            bottom: isVertical ? 1.5 : 0,
            right: isVertical ? 0 : 1.5,
          ),
          decoration: BoxDecoration(
            color: ledColor,
            borderRadius: BorderRadius.circular(2),
            boxShadow: (isActive || isPeak)
                ? [BoxShadow(color: baseColor.withValues(alpha: 0.45), blurRadius: 4)]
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

/// Studio Horizontal dBFS Meter with Peak Hold and Clipping Alert
class StudioLevelMeter extends StatelessWidget {
  final double dbLevel; // -60 to 0 dBFS
  final double peakDb;
  final bool isRecording;

  const StudioLevelMeter({
    super.key,
    required this.dbLevel,
    required this.peakDb,
    required this.isRecording,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final isClipping = isRecording && (dbLevel >= -2.0 || peakDb >= -1.5);
    final displayDb = dbLevel <= -58 ? '-∞ dB' : '${dbLevel.toStringAsFixed(0)} dB';

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Text(
              folioUpper(context, l10n.audioV2InputLevel),
              style: FolioTypography.mono(
                color: t.inkMuted,
                fontSize: 9.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            const Spacer(),
            if (isClipping) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
                decoration: BoxDecoration(
                  color: t.statusDanger,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  l10n.audioV2ClipWarning,
                  style: FolioTypography.mono(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 6),
            ],
            Text(
              displayDb,
              style: FolioTypography.mono(
                color: isClipping ? t.statusDanger : t.inkSecondary,
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        VUMeter(
          level: dbLevel,
          peakLevel: peakDb,
          isRecording: isRecording,
          vertical: false,
        ),
      ],
    );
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
    final t = context.folio;
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: t.borderSubtle),
      ),
      child: Column(
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('L', style: FolioTypography.mono(fontSize: 10, color: t.inkMuted)),
              const SizedBox(width: 16),
              Text('R', style: FolioTypography.mono(fontSize: 10, color: t.inkMuted)),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              VUMeter(level: leftLevel, peakLevel: leftPeak, isRecording: isRecording),
              const SizedBox(width: 8),
              VUMeter(level: rightLevel, peakLevel: rightPeak, isRecording: isRecording),
            ],
          ),
          if (isRecording) ...[
            const SizedBox(height: 8),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: t.statusDanger,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  AppLocalizations.of(context)!.podcastRecBadge,
                  style: FolioTypography.mono(
                    fontSize: 10,
                    color: t.statusDanger,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// Real-time Voice-Reactive Waveform Visualizer.
/// Expects normalized amplitudes in `0.0 .. 1.0` (auto-converts legacy negative dB values safely).
class RecordingWaveform extends StatelessWidget {
  final List<double> amplitudes;
  final bool isRecording;
  final Color activeColor;
  final Color inactiveColor;
  final double? playheadProgress; // optional 0..1 progress during review playback

  const RecordingWaveform({
    super.key,
    required this.amplitudes,
    this.isRecording = false,
    this.activeColor = const Color(0xFFF97316),
    this.inactiveColor = const Color(0xFF3A3D4A),
    this.playheadProgress,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _WaveformPainter(
        amplitudes: amplitudes,
        isRecording: isRecording,
        activeColor: activeColor,
        inactiveColor: inactiveColor,
        playheadProgress: playheadProgress,
      ),
      child: const SizedBox.expand(),
    );
  }
}

class _WaveformPainter extends CustomPainter {
  final List<double> amplitudes;
  final bool isRecording;
  final Color activeColor;
  final Color inactiveColor;
  final double? playheadProgress;

  _WaveformPainter({
    required this.amplitudes,
    required this.isRecording,
    required this.activeColor,
    required this.inactiveColor,
    this.playheadProgress,
  });

  double _normalizeValue(double raw) {
    // Handle both normalized (0.0..1.0) and legacy dBFS (-60..0) safely — NO double normalization!
    if (raw < 0) {
      return ((raw + 60.0) / 60.0).clamp(0.0, 1.0);
    }
    return raw.clamp(0.0, 1.0);
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (amplitudes.isEmpty || size.width <= 0 || size.height <= 0) return;

    final centerY = size.height / 2;
    final count = amplitudes.length;
    final step = size.width / count;
    final barWidth = (step * 0.58).clamp(2.0, 5.0);

    // Subtle baseline
    final baselinePaint = Paint()
      ..color = inactiveColor.withValues(alpha: 0.28)
      ..strokeWidth = 1;
    canvas.drawLine(Offset(0, centerY), Offset(size.width, centerY), baselinePaint);

    final barPaint = Paint()
      ..strokeWidth = barWidth
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < count; i++) {
      final norm = _normalizeValue(amplitudes[i]);
      // Expressive curve: silence stays near flat (3px), speech expands smoothly
      final shaped = norm < 0.03 ? 0.03 : norm;
      final barHeight = (shaped * size.height * 0.92).clamp(3.0, size.height);
      final ratio = i / count;

      if (playheadProgress != null) {
        barPaint.color = ratio <= playheadProgress!
            ? activeColor
            : inactiveColor.withValues(alpha: 0.45);
      } else if (isRecording) {
        final fade = 0.42 + (ratio * 0.58);
        barPaint.color = norm > 0.92
            ? const Color(0xFFEF4444)
            : activeColor.withValues(alpha: fade.clamp(0.35, 1.0));
      } else {
        barPaint.color = inactiveColor.withValues(alpha: 0.65);
      }

      final x = i * step + step / 2;
      canvas.drawLine(
        Offset(x, centerY - barHeight / 2),
        Offset(x, centerY + barHeight / 2),
        barPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _WaveformPainter oldDelegate) {
    return oldDelegate.amplitudes != amplitudes ||
        oldDelegate.isRecording != isRecording ||
        oldDelegate.activeColor != activeColor ||
        oldDelegate.playheadProgress != playheadProgress;
  }
}
