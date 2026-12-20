import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_theme.dart';

/// Semantic color and surface tokens for the mobile-only **Kinetic Folio**
/// design system (Neo-Swiss editorial typography + dual-radius Bento surfaces).
///
/// Strictly isolated from Web (`CodexTokens` in `app_theme.dart` remains untouched).
@immutable
class FolioTokens extends ThemeExtension<FolioTokens> {
  final Color bgCanvas;
  final Color surfaceCard;
  final Color surfaceElevated;
  final Color borderSubtle;
  final Color inkPrimary;
  final Color inkSecondary;
  final Color inkMuted;
  final Color signalCoral;
  final Color petrolTeal;
  final Color contrastBlock;
  final Color contrastInk;
  final Color statusSuccess;
  final Color statusWarning;
  final Color statusDanger;

  const FolioTokens({
    required this.bgCanvas,
    required this.surfaceCard,
    required this.surfaceElevated,
    required this.borderSubtle,
    required this.inkPrimary,
    required this.inkSecondary,
    required this.inkMuted,
    required this.signalCoral,
    required this.petrolTeal,
    required this.contrastBlock,
    required this.contrastInk,
    required this.statusSuccess,
    required this.statusWarning,
    required this.statusDanger,
  });

  /// Light mode: Warm Ivory Parchment (`#FAF7F2`) & Burnt Amber (`#EA580C`).
  static const light = FolioTokens(
    bgCanvas: Color(0xFFFAF7F2),
    surfaceCard: Color(0xFFFFFFFF),
    surfaceElevated: Color(0xFFF2ECE2),
    borderSubtle: Color(0xFFE2D9C9),
    inkPrimary: Color(0xFF0E1017),
    inkSecondary: Color(0xFF4B4E59),
    inkMuted: Color(0xFF7E818C),
    signalCoral: Color(0xFFEA580C),
    petrolTeal: Color(0xFF0E4D64),
    contrastBlock: Color(0xFF0E1017),
    contrastInk: Color(0xFFFAF7F2),
    statusSuccess: Color(0xFF1F7A4D),
    statusWarning: Color(0xFFD97706),
    statusDanger: Color(0xFFD12C2C),
  );

  /// Dark mode: Midnight Charcoal (`#0E1017`) & Luminous Codex Orange (`#F97316`).
  static const dark = FolioTokens(
    bgCanvas: Color(0xFF0E1017),
    surfaceCard: Color(0xFF161923),
    surfaceElevated: Color(0xFF202433),
    borderSubtle: Color(0xFF2C3245),
    inkPrimary: Color(0xFFFAF7F2),
    inkSecondary: Color(0xFFB2B7C4),
    inkMuted: Color(0xFF72788A),
    signalCoral: Color(0xFFF97316),
    petrolTeal: Color(0xFF3FA7B8),
    contrastBlock: Color(0xFFFAF7F2),
    contrastInk: Color(0xFF0E1017),
    statusSuccess: Color(0xFF34C77B),
    statusWarning: Color(0xFFF59E0B),
    statusDanger: Color(0xFFF05252),
  );

  static FolioTokens of(BuildContext context) {
    final ext = Theme.of(context).extension<FolioTokens>();
    if (ext != null) return ext;
    return Theme.of(context).brightness == Brightness.dark ? dark : light;
  }

  /// Bridges Kinetic Folio colors into `CodexTokens` for mobile screens not yet
  /// migrated from `context.codex` so Web `CodexTokens` stays 100% isolated.
  CodexTokens toLegacyBridgeTokens() => CodexTokens(
        bgCanvas: bgCanvas,
        surfaceCard: surfaceCard,
        surfaceElevated: surfaceElevated,
        borderSubtle: borderSubtle,
        textPrimary: inkPrimary,
        textSecondary: inkSecondary,
        textMuted: inkMuted,
        accentPrimary: signalCoral,
        accentText: signalCoral,
        accentSecondary: petrolTeal,
        statusSuccess: statusSuccess,
        statusWarning: statusWarning,
        statusDanger: statusDanger,
      );

  @override
  FolioTokens copyWith({
    Color? bgCanvas,
    Color? surfaceCard,
    Color? surfaceElevated,
    Color? borderSubtle,
    Color? inkPrimary,
    Color? inkSecondary,
    Color? inkMuted,
    Color? signalCoral,
    Color? petrolTeal,
    Color? contrastBlock,
    Color? contrastInk,
    Color? statusSuccess,
    Color? statusWarning,
    Color? statusDanger,
  }) {
    return FolioTokens(
      bgCanvas: bgCanvas ?? this.bgCanvas,
      surfaceCard: surfaceCard ?? this.surfaceCard,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      inkPrimary: inkPrimary ?? this.inkPrimary,
      inkSecondary: inkSecondary ?? this.inkSecondary,
      inkMuted: inkMuted ?? this.inkMuted,
      signalCoral: signalCoral ?? this.signalCoral,
      petrolTeal: petrolTeal ?? this.petrolTeal,
      contrastBlock: contrastBlock ?? this.contrastBlock,
      contrastInk: contrastInk ?? this.contrastInk,
      statusSuccess: statusSuccess ?? this.statusSuccess,
      statusWarning: statusWarning ?? this.statusWarning,
      statusDanger: statusDanger ?? this.statusDanger,
    );
  }

  @override
  FolioTokens lerp(ThemeExtension<FolioTokens>? other, double t) {
    if (other is! FolioTokens) return this;
    return FolioTokens(
      bgCanvas: Color.lerp(bgCanvas, other.bgCanvas, t)!,
      surfaceCard: Color.lerp(surfaceCard, other.surfaceCard, t)!,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      borderSubtle: Color.lerp(borderSubtle, other.borderSubtle, t)!,
      inkPrimary: Color.lerp(inkPrimary, other.inkPrimary, t)!,
      inkSecondary: Color.lerp(inkSecondary, other.inkSecondary, t)!,
      inkMuted: Color.lerp(inkMuted, other.inkMuted, t)!,
      signalCoral: Color.lerp(signalCoral, other.signalCoral, t)!,
      petrolTeal: Color.lerp(petrolTeal, other.petrolTeal, t)!,
      contrastBlock: Color.lerp(contrastBlock, other.contrastBlock, t)!,
      contrastInk: Color.lerp(contrastInk, other.contrastInk, t)!,
      statusSuccess: Color.lerp(statusSuccess, other.statusSuccess, t)!,
      statusWarning: Color.lerp(statusWarning, other.statusWarning, t)!,
      statusDanger: Color.lerp(statusDanger, other.statusDanger, t)!,
    );
  }
}

/// Geometry and spacing constants establishing Kinetic Folio's dual-radius
/// tension: generous 22dp outer Bento containers paired with crisp 6dp inner
/// technical tags and counters.
class FolioMetrics {
  const FolioMetrics._();

  static const double outerRadius = 22.0;
  static const double midRadius = 14.0;
  static const double innerRadius = 6.0;
  static const double capsuleRadius = 32.0;
  static const double hairline = 1.0;
  static const double gridGap = 12.0;
  static const double horizontalMargin = 16.0;
}

/// Expressive literary typography pairing bold editorial serif headings
/// (`Playfair Display` 700), crisp sans-serif body (`Inter` 500), and
/// technical tabular numbers (`JetBrains Mono`).
class FolioTypography {
  const FolioTypography._();

  static TextStyle display({
    required Color color,
    double fontSize = 22,
    FontWeight fontWeight = FontWeight.w700,
    double letterSpacing = -0.3,
    double height = 1.18,
  }) {
    return GoogleFonts.playfairDisplay(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  static TextStyle body({
    required Color color,
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w500,
    double height = 1.48,
  }) {
    return GoogleFonts.inter(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: height,
    );
  }

  static TextStyle mono({
    required Color color,
    double fontSize = 11,
    FontWeight fontWeight = FontWeight.w600,
    double letterSpacing = 0.6,
    double height = 1.2,
  }) {
    return GoogleFonts.jetBrainsMono(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      height: height,
    );
  }
}

extension FolioContextX on BuildContext {
  FolioTokens get folio => FolioTokens.of(this);
  bool get isDarkFolio => Theme.of(this).brightness == Brightness.dark;
}

/// Builds complete Light and Dark `ThemeData` instances exclusively for mobile
/// (`!kIsWeb`), leaving `AppTheme` untouched for Web.
class MobileFolioTheme {
  const MobileFolioTheme._();

  static TextTheme _buildTextTheme(FolioTokens t) {
    return GoogleFonts.interTextTheme(
      TextTheme(
        displayLarge: FolioTypography.display(color: t.inkPrimary, fontSize: 34, letterSpacing: -0.6),
        displayMedium: FolioTypography.display(color: t.inkPrimary, fontSize: 28, letterSpacing: -0.5),
        displaySmall: FolioTypography.display(color: t.inkPrimary, fontSize: 24, letterSpacing: -0.4),
        headlineLarge: FolioTypography.display(color: t.inkPrimary, fontSize: 22),
        headlineMedium: FolioTypography.display(color: t.inkPrimary, fontSize: 19),
        headlineSmall: FolioTypography.display(color: t.inkPrimary, fontSize: 17, fontWeight: FontWeight.w700),
        titleLarge: FolioTypography.display(color: t.inkPrimary, fontSize: 17, fontWeight: FontWeight.w700, letterSpacing: -0.2),
        titleMedium: GoogleFonts.inter(color: t.inkPrimary, fontWeight: FontWeight.w600, fontSize: 15),
        titleSmall: GoogleFonts.inter(color: t.inkPrimary, fontWeight: FontWeight.w600, fontSize: 13.5),
        bodyLarge: GoogleFonts.inter(color: t.inkPrimary, fontWeight: FontWeight.w500, fontSize: 15.5),
        bodyMedium: GoogleFonts.inter(color: t.inkPrimary, fontWeight: FontWeight.w500, fontSize: 14),
        bodySmall: GoogleFonts.inter(color: t.inkSecondary, fontWeight: FontWeight.w400, fontSize: 12.5),
        labelLarge: GoogleFonts.inter(color: t.inkPrimary, fontWeight: FontWeight.w600, fontSize: 14),
        labelMedium: GoogleFonts.inter(color: t.inkSecondary, fontWeight: FontWeight.w500, fontSize: 12),
        labelSmall: FolioTypography.mono(color: t.inkMuted, fontSize: 10.5),
      ),
    );
  }

  static InputDecorationTheme _inputTheme(FolioTokens t) {
    return InputDecorationTheme(
      filled: true,
      fillColor: t.surfaceElevated,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        borderSide: BorderSide(color: t.borderSubtle),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        borderSide: BorderSide(color: t.borderSubtle),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        borderSide: BorderSide(color: t.signalCoral, width: 1.8),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        borderSide: BorderSide(color: t.statusDanger),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        borderSide: BorderSide(color: t.statusDanger, width: 1.8),
      ),
      hintStyle: GoogleFonts.inter(color: t.inkMuted),
      labelStyle: GoogleFonts.inter(color: t.inkSecondary),
    );
  }

  static ThemeData lightTheme() {
    const t = FolioTokens.light;
    final bridge = t.toLegacyBridgeTokens();
    return ThemeData(
      brightness: Brightness.light,
      useMaterial3: true,
      primaryColor: t.signalCoral,
      scaffoldBackgroundColor: t.bgCanvas,
      cardColor: t.surfaceCard,
      dividerColor: t.borderSubtle,
      textTheme: _buildTextTheme(t),
      extensions: [t, bridge],
      colorScheme: ColorScheme.fromSeed(
        seedColor: t.signalCoral,
        brightness: Brightness.light,
        primary: t.signalCoral,
        secondary: t.petrolTeal,
        surface: t.surfaceCard,
        onSurface: t.inkPrimary,
        error: t.statusDanger,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: t.bgCanvas,
        foregroundColor: t.inkPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        titleTextStyle: FolioTypography.display(color: t.inkPrimary, fontSize: 19),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: t.signalCoral,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          ),
          textStyle: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 14.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: t.contrastBlock,
          foregroundColor: t.contrastInk,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          ),
          textStyle: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 14.5),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: t.inkPrimary,
          side: BorderSide(color: t.borderSubtle, width: 1.2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          ),
          textStyle: GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 14),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: t.signalCoral,
          textStyle: GoogleFonts.outfit(fontWeight: FontWeight.w700),
        ),
      ),
      inputDecorationTheme: _inputTheme(t),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: t.surfaceCard,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(FolioMetrics.outerRadius)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: t.surfaceCard,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle),
        ),
      ),
      cardTheme: CardThemeData(
        color: t.surfaceCard,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle),
        ),
      ),
      dividerTheme: DividerThemeData(color: t.borderSubtle, thickness: 1),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: t.contrastBlock,
        contentTextStyle: GoogleFonts.outfit(color: t.contrastInk, fontSize: 13.5),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        ),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: t.inkPrimary,
        unselectedLabelColor: t.inkMuted,
        indicatorColor: t.signalCoral,
        labelStyle: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w700, fontSize: 13.5),
        unselectedLabelStyle: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w500, fontSize: 13.5),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: t.surfaceElevated,
        selectedColor: t.signalCoral.withValues(alpha: 0.14),
        side: BorderSide(color: t.borderSubtle),
        labelStyle: GoogleFonts.outfit(color: t.inkPrimary, fontSize: 12.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
        ),
      ),
    );
  }

  static ThemeData darkTheme() {
    const t = FolioTokens.dark;
    final bridge = t.toLegacyBridgeTokens();
    return ThemeData(
      brightness: Brightness.dark,
      useMaterial3: true,
      primaryColor: t.signalCoral,
      scaffoldBackgroundColor: t.bgCanvas,
      cardColor: t.surfaceCard,
      dividerColor: t.borderSubtle,
      textTheme: _buildTextTheme(t),
      extensions: [t, bridge],
      colorScheme: ColorScheme.fromSeed(
        seedColor: t.signalCoral,
        brightness: Brightness.dark,
        primary: t.signalCoral,
        secondary: t.petrolTeal,
        surface: t.surfaceCard,
        onSurface: t.inkPrimary,
        error: t.statusDanger,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: t.bgCanvas,
        foregroundColor: t.inkPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        titleTextStyle: FolioTypography.display(color: t.inkPrimary, fontSize: 19),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: t.signalCoral,
          foregroundColor: const Color(0xFF0A0B0D),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          ),
          textStyle: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 14.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: t.contrastBlock,
          foregroundColor: t.contrastInk,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          ),
          textStyle: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 14.5),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: t.inkPrimary,
          side: BorderSide(color: t.borderSubtle, width: 1.2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          ),
          textStyle: GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 14),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: t.signalCoral,
          textStyle: GoogleFonts.outfit(fontWeight: FontWeight.w700),
        ),
      ),
      inputDecorationTheme: _inputTheme(t),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: t.surfaceCard,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(FolioMetrics.outerRadius)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: t.surfaceCard,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle),
        ),
      ),
      cardTheme: CardThemeData(
        color: t.surfaceCard,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle),
        ),
      ),
      dividerTheme: DividerThemeData(color: t.borderSubtle, thickness: 1),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: t.surfaceElevated,
        contentTextStyle: GoogleFonts.outfit(color: t.inkPrimary, fontSize: 13.5),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          side: BorderSide(color: t.borderSubtle),
        ),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: t.inkPrimary,
        unselectedLabelColor: t.inkMuted,
        indicatorColor: t.signalCoral,
        labelStyle: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w700, fontSize: 13.5),
        unselectedLabelStyle: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w500, fontSize: 13.5),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: t.surfaceElevated,
        selectedColor: t.signalCoral.withValues(alpha: 0.20),
        side: BorderSide(color: t.borderSubtle),
        labelStyle: GoogleFonts.outfit(color: t.inkPrimary, fontSize: 12.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
        ),
      ),
    );
  }
}
