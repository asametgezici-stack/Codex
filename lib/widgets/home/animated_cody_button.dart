import 'package:flutter/material.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';

/// High-contrast Neo-Swiss entrance card launching the vertical "Cody's" short-form
/// story feed (`DiscoverFeedScreen`). Features a bespoke layered story-deck emblem.
class AnimatedCodyButton extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final t = context.folio;

    return FolioBentoCard(
      onTap: onTap,
      backgroundColor: t.contrastBlock,
      borderColor: t.borderSubtle,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      child: Row(
        children: [
          _CodysDeckEmblem(t: t),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    FolioMonoBadge(
                      label: "CODY'S",
                      backgroundColor: t.petrolTeal.withValues(alpha: 0.24),
                      textColor: t.contrastInk,
                      borderColor: t.petrolTeal.withValues(alpha: 0.48),
                      fontSize: 9,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FolioTypography.display(
                    color: t.contrastInk,
                    fontSize: 16.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.35,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FolioTypography.body(
                    color: t.contrastInk.withValues(alpha: 0.70),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: t.contrastInk.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(FolioMetrics.innerRadius + 2),
            ),
            child: Icon(
              Icons.arrow_forward_rounded,
              color: t.contrastInk,
              size: 16,
            ),
          ),
        ],
      ),
    );
  }
}

/// Custom Codex swipe-card deck mark replacing video-play iconography.
class _CodysDeckEmblem extends StatelessWidget {
  final FolioTokens t;

  const _CodysDeckEmblem({required this.t});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: t.petrolTeal.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(FolioMetrics.innerRadius + 4),
        border: Border.all(
          color: t.petrolTeal.withValues(alpha: 0.45),
          width: FolioMetrics.hairline,
        ),
      ),
      child: CustomPaint(
        painter: _CodysDeckPainter(
          backCardColor: t.petrolTeal,
          frontCardColor: t.contrastInk,
          accentColor: t.signalCoral,
          inkLineColor: t.contrastBlock.withValues(alpha: 0.45),
        ),
      ),
    );
  }
}

class _CodysDeckPainter extends CustomPainter {
  final Color backCardColor;
  final Color frontCardColor;
  final Color accentColor;
  final Color inkLineColor;

  _CodysDeckPainter({
    required this.backCardColor,
    required this.frontCardColor,
    required this.accentColor,
    required this.inkLineColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    // Back tilted story card
    canvas.save();
    canvas.translate(cx - 3, cy + 1);
    canvas.rotate(-0.22);
    final backRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-10, -14, 20, 27),
      const Radius.circular(4),
    );
    canvas.drawRRect(backRect, Paint()..color = backCardColor);
    canvas.restore();

    // Front upright story page card
    canvas.save();
    canvas.translate(cx + 2.5, cy + 1);
    canvas.rotate(0.06);
    final frontRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-10.5, -14, 21, 28),
      const Radius.circular(4.5),
    );
    canvas.drawRRect(frontRect, Paint()..color = frontCardColor);

    // Mini page text rules inside the front card
    final linePaint = Paint()
      ..color = inkLineColor
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(-6.5, -3), const Offset(6.5, -3), linePaint);
    canvas.drawLine(const Offset(-6.5, 2), const Offset(5.0, 2), linePaint);
    canvas.drawLine(const Offset(-6.5, 7), const Offset(2.5, 7), linePaint);

    // Coral bookmark ribbon notch on top-left of front card
    final bookmark = Path()
      ..moveTo(-7.5, -14)
      ..lineTo(-1.5, -14)
      ..lineTo(-1.5, -7.5)
      ..lineTo(-4.5, -9.8)
      ..lineTo(-7.5, -7.5)
      ..close();
    canvas.drawPath(bookmark, Paint()..color = accentColor);

    // Spark diamond at top-right signifying quick story burst
    final spark = Path()
      ..moveTo(8, -16)
      ..lineTo(9.8, -12.5)
      ..lineTo(13.3, -10.8)
      ..lineTo(9.8, -9.1)
      ..lineTo(8, -5.6)
      ..lineTo(6.2, -9.1)
      ..lineTo(2.7, -10.8)
      ..lineTo(6.2, -12.5)
      ..close();
    canvas.drawPath(spark, Paint()..color = accentColor);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _CodysDeckPainter oldDelegate) =>
      oldDelegate.backCardColor != backCardColor ||
      oldDelegate.frontCardColor != frontCardColor ||
      oldDelegate.accentColor != accentColor ||
      oldDelegate.inkLineColor != inkLineColor;
}
