import 'dart:math';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../services/xp_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_buttons.dart';

/// Animated reader level badge with gradient ring that wraps around
/// the user's profile photo. The ring colour changes per level.
class ReaderLevelBadge extends StatelessWidget {
  final Widget child; // typically CircleAvatar
  final int xp;
  final double size;
  final bool showLabel;

  const ReaderLevelBadge({
    super.key,
    required this.child,
    required this.xp,
    this.size = 80,
    this.showLabel = true,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final level = ReaderLevel.fromXp(xp);
    final progress = ReaderLevel.progressToNext(xp);
    final color = Color(level.color);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (!kIsWeb) {
      final t = context.folio;
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: size + 8,
            height: size + 8,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: size + 8,
                  height: size + 8,
                  child: CustomPaint(
                    painter: _LevelRingPainter(
                      progress: progress,
                      color: color,
                      backgroundColor: t.borderSubtle,
                    ),
                  ),
                ),
                SizedBox(
                  width: size - 4,
                  height: size - 4,
                  child: child,
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: t.contrastBlock,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: t.bgCanvas, width: 1.5),
                    ),
                    child: Text(
                      'Lv.${level.level}',
                      style: FolioTypography.mono(
                        color: t.contrastInk,
                        fontSize: 9.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (showLabel) ...[
            const SizedBox(height: 4),
            Text(
              level.localizedName(l10n),
              style: FolioTypography.mono(
                color: color,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ],
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: size + 8,
          height: size + 8,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Progress ring
              SizedBox(
                width: size + 8,
                height: size + 8,
                child: CustomPaint(
                  painter: _LevelRingPainter(
                    progress: progress,
                    color: color,
                    backgroundColor: isDark
                        ? Colors.white.withValues(alpha: 0.1)
                        : Colors.black.withValues(alpha: 0.08),
                  ),
                ),
              ),
              // Profile photo
              SizedBox(
                width: size - 4,
                height: size - 4,
                child: child,
              ),
              // Level number badge
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [color, color.withValues(alpha: 0.8)],
                    ),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: isDark ? Colors.black : Colors.white,
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: color.withValues(alpha: 0.4),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    'Lv.${level.level}',
                    style: GoogleFonts.outfit(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (showLabel) ...[
          const SizedBox(height: 4),
          Text(
            level.localizedName(l10n),
            style: GoogleFonts.outfit(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: color,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ],
    );
  }
}

/// XP progress bar with animated fill — shows XP / next level requirement.
class XpProgressBar extends StatelessWidget {
  final int xp;
  final double width;

  const XpProgressBar({
    super.key,
    required this.xp,
    this.width = 200,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final level = ReaderLevel.fromXp(xp);
    final next = ReaderLevel.nextLevel(xp);
    final progress = ReaderLevel.progressToNext(xp);
    final color = Color(level.color);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (!kIsWeb) {
      final t = context.folio;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$xp XP',
                style: FolioTypography.mono(
                  color: color,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              if (next != null) ...[
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    l10n.readerLevelNextXp(
                      next.localizedName(l10n),
                      next.requiredXp.toString(),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.end,
                    style: FolioTypography.mono(
                      color: t.inkMuted,
                      fontSize: 10.5,
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 6),
          Container(
            width: width,
            height: 7,
            decoration: BoxDecoration(
              color: t.surfaceElevated,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: t.borderSubtle, width: 0.6),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: progress,
              child: Container(
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(3.5),
                ),
              ),
            ),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '$xp XP',
              style: GoogleFonts.outfit(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
            if (next != null) ...[
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  l10n.readerLevelNextXp(
                    next.localizedName(l10n),
                    next.requiredXp.toString(),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                  style: GoogleFonts.outfit(
                    fontSize: 11,
                    color: isDark ? Colors.white54 : Colors.black45,
                  ),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 6),
        Container(
          width: width,
          height: 8,
          decoration: BoxDecoration(
            color: isDark ? Colors.white12 : Colors.black.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(4),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: progress,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [color, color.withValues(alpha: 0.7)],
                ),
                borderRadius: BorderRadius.circular(4),
                boxShadow: [
                  BoxShadow(
                    color: color.withValues(alpha: 0.3),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Level-up celebration dialog
class LevelUpDialog extends StatelessWidget {
  final ReaderLevel newLevel;

  const LevelUpDialog({
    super.key,
    required this.newLevel,
  });

  @override
  Widget build(BuildContext context) {
    final color = Color(newLevel.color);
    final l10n = AppLocalizations.of(context)!;

    if (!kIsWeb) {
      final t = context.folio;
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        backgroundColor: t.surfaceCard,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Container(
              width: 92,
              height: 92,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: color, width: 2.5),
              ),
              child: Center(
                child: Text(
                  '${newLevel.level}',
                  style: FolioTypography.display(
                    color: color,
                    fontSize: 40,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.seviyeAtladin,
              style: FolioTypography.display(
                color: t.inkPrimary,
                fontSize: 21,
                letterSpacing: 0.6,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              newLevel.localizedName(l10n),
              style: FolioTypography.body(
                color: color,
                fontSize: 16.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.yeniProfilCercevenAktif,
              textAlign: TextAlign.center,
              style: FolioTypography.body(
                color: t.inkSecondary,
                fontSize: 13,
              ),
            ),
          ],
        ),
        actions: [
          Center(
            child: FolioTactileButton(
              label: l10n.harikaExclamation,
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      );
    }

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 8),
          // Glow ring
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: color.withValues(alpha: 0.5), blurRadius: 30),
              ],
              border: Border.all(color: color, width: 4),
            ),
            child: Center(
              child: Text(
                '${newLevel.level}',
                style: GoogleFonts.outfit(
                  fontSize: 42,
                  fontWeight: FontWeight.w900,
                  color: color,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l10n.seviyeAtladin,
            style: GoogleFonts.outfit(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            newLevel.localizedName(l10n),
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.yeniProfilCercevenAktif,
            style: GoogleFonts.outfit(
              fontSize: 13,
              color: Colors.grey,
            ),
          ),
        ],
      ),
      actions: [
        Center(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: color,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
            ),
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.harikaExclamation,
                style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }
}

/// Ring painter for the level badge
class _LevelRingPainter extends CustomPainter {
  final double progress;
  final Color color;
  final Color backgroundColor;

  _LevelRingPainter({
    required this.progress,
    required this.color,
    required this.backgroundColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width, size.height) / 2;
    const strokeWidth = 3.5;

    // Background ring
    final bgPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, radius - strokeWidth / 2, bgPaint);

    // Progress arc
    final progressPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - strokeWidth / 2),
      -pi / 2,
      2 * pi * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _LevelRingPainter old) =>
      old.progress != progress || old.color != color;
}
