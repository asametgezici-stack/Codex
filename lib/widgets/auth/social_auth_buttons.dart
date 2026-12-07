import 'dart:math' as math;
import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/app_config_service.dart';
import '../../theme/mobile_folio_theme.dart';

class SocialAuthButtons extends StatelessWidget {
  final VoidCallback onGoogleTap;
  final VoidCallback? onAppleTap;
  final bool isDark;
  final bool isLoading;

  const SocialAuthButtons({
    super.key,
    required this.onGoogleTap,
    this.onAppleTap,
    this.isDark = true,
    this.isLoading = false,
  });

  // App Store Guideline 4.8: iOS/macOS cihazlarında Sign in with Apple zorunlu;
  // Android için yalnızca Apple platformları veya Web (admin flag açıkken) gösterilir.
  bool get _showAppleButton {
    if (!kIsWeb) {
      return defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.macOS;
    }
    return AppConfig.isAppleAuthEnabled;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final showApple = _showAppleButton && onAppleTap != null;

    return Column(
      children: [
        // Google Button (bundled vector painter — never fails offline)
        _OAuthPillButton(
          label: l10n.authContinueWithGoogle,
          icon: const SizedBox(
            width: 20,
            height: 20,
            child: CustomPaint(painter: _GoogleGLogoPainter()),
          ),
          backgroundColor: t.surfaceCard,
          foregroundColor: t.inkPrimary,
          borderColor: t.borderSubtle,
          enabled: !isLoading,
          onTap: onGoogleTap,
        ),
        if (showApple) ...[
          const SizedBox(height: 10),
          _OAuthPillButton(
            label: l10n.authContinueWithApple,
            icon: Icon(
              Icons.apple_rounded,
              size: 22,
              color: t.contrastInk,
            ),
            backgroundColor: t.contrastBlock,
            foregroundColor: t.contrastInk,
            borderColor: t.contrastBlock,
            enabled: !isLoading,
            onTap: onAppleTap!,
          ),
        ],
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(child: Divider(color: t.borderSubtle, height: 1)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                l10n.authOrContinueWithEmail,
                style: FolioTypography.body(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: t.inkMuted,
                ),
              ),
            ),
            Expanded(child: Divider(color: t.borderSubtle, height: 1)),
          ],
        ),
      ],
    );
  }
}

class _OAuthPillButton extends StatelessWidget {
  final String label;
  final Widget icon;
  final Color backgroundColor;
  final Color foregroundColor;
  final Color borderColor;
  final bool enabled;
  final VoidCallback onTap;

  const _OAuthPillButton({
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.borderColor,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: enabled ? 1.0 : 0.55,
      child: Material(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        child: InkWell(
          onTap: enabled ? onTap : null,
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          child: Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              border: Border.all(
                color: borderColor,
                width: FolioMetrics.hairline,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                icon,
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.body(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: foregroundColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Crisp vector Google "G" mark painted natively — zero network dependency.
class _GoogleGLogoPainter extends CustomPainter {
  const _GoogleGLogoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.42;
    final stroke = size.width * 0.19;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.butt;

    // Red top-right arc
    paint.color = const Color(0xFFEA4335);
    canvas.drawArc(rect, -math.pi * 0.80, math.pi * 0.58, false, paint);

    // Yellow left arc
    paint.color = const Color(0xFFFBBC05);
    canvas.drawArc(rect, math.pi * 0.72, math.pi * 0.48, false, paint);

    // Green bottom arc
    paint.color = const Color(0xFF34A853);
    canvas.drawArc(rect, math.pi * 0.12, math.pi * 0.62, false, paint);

    // Blue right arc
    paint.color = const Color(0xFF4285F4);
    canvas.drawArc(rect, -math.pi * 0.04, math.pi * 0.36, false, paint);

    // Blue horizontal bar
    final barPaint = Paint()
      ..color = const Color(0xFF4285F4)
      ..style = PaintingStyle.fill;
    canvas.drawRect(
      Rect.fromLTWH(
        center.dx - stroke * 0.05,
        center.dy - stroke * 0.48,
        radius + stroke * 0.50,
        stroke * 0.96,
      ),
      barPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
