import 'package:flutter/material.dart';
import 'mobile_folio_theme.dart';

class ChannelTheme {
  // Harmonized with Kinetic Folio (FolioTokens)
  static const Color darkBackground = Color(0xFF0A0B0D);
  static const Color matteSurface = Color(0xFF141619);
  static const Color matteElevated = Color(0xFF1C1F24);
  static const Color matteBorder = Color(0xFF282C33);
  static const Color accentColor = Color(0xFFE84A27);
  static const Color secondaryAccent = Color(0xFF0E4D64);
  static const Color textPrimary = Color(0xFFF5F5F0);
  static const Color textSecondary = Color(0xFF8C929C);
  static const Color textMuted = Color(0xFF6D737C);

  static Color bg(BuildContext context) => context.folio.bgCanvas;
  static Color surface(BuildContext context) => context.folio.surfaceCard;
  static Color elevated(BuildContext context) => context.folio.surfaceElevated;
  static Color border(BuildContext context) => context.folio.borderSubtle;
  static Color primaryText(BuildContext context) => context.folio.inkPrimary;
  static Color secondaryText(BuildContext context) => context.folio.inkSecondary;
  static Color mutedText(BuildContext context) => context.folio.inkMuted;

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFFE84A27), Color(0xFFFF623D)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static List<BoxShadow> sharpShadow = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.18),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ];

  static BoxDecoration matteDecoration({
    BuildContext? context,
    double borderRadius = FolioMetrics.midRadius,
    Color? borderOverlay,
    Color? color,
  }) {
    final t = context != null ? context.folio : FolioTokens.dark;
    return BoxDecoration(
      color: color ?? t.surfaceCard,
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(
        color: borderOverlay ?? t.borderSubtle,
        width: FolioMetrics.hairline,
      ),
    );
  }

  static const TextStyle headerStyle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    letterSpacing: -0.5,
    color: textPrimary,
  );

  static const TextStyle subHeaderStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: textSecondary,
    letterSpacing: 0.2,
  );

  static const TextStyle bodyStyle = TextStyle(
    fontSize: 15,
    color: textPrimary,
    height: 1.4,
  );

  static const TextStyle metaStyle = TextStyle(
    fontSize: 11,
    color: textMuted,
    fontWeight: FontWeight.w500,
  );

  static InputDecoration inputDecoration({
    required String label,
    String? hint,
    IconData? icon,
    BuildContext? context,
  }) {
    final t = context != null ? context.folio : FolioTokens.dark;
    return InputDecoration(
      labelText: label,
      hintText: hint,
      labelStyle: FolioTypography.body(color: t.inkMuted, fontSize: 13),
      hintStyle: FolioTypography.body(color: t.inkMuted, fontSize: 13),
      prefixIcon:
          icon != null ? Icon(icon, color: t.inkSecondary, size: 20) : null,
      filled: true,
      fillColor: t.surfaceElevated,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        borderSide: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        borderSide: BorderSide(color: t.signalCoral, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        borderSide: BorderSide(color: t.statusDanger.withValues(alpha: 0.6)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        borderSide: BorderSide(color: t.statusDanger),
      ),
    );
  }
}
