import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

/// Unified Light ("Warm Editorial") & Dark ("Midnight Paper") design tokens.
@immutable
class CodexTokens extends ThemeExtension<CodexTokens> {
  final Color bgCanvas;
  final Color surfaceCard;
  final Color surfaceElevated;
  final Color borderSubtle;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color accentPrimary;
  final Color accentText;
  final Color accentSecondary;
  final Color statusSuccess;
  final Color statusWarning;
  final Color statusDanger;

  const CodexTokens({
    required this.bgCanvas,
    required this.surfaceCard,
    required this.surfaceElevated,
    required this.borderSubtle,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.accentPrimary,
    required this.accentText,
    required this.accentSecondary,
    required this.statusSuccess,
    required this.statusWarning,
    required this.statusDanger,
  });

  /// Dark Mode ("Midnight Charcoal" — official Codex nocturnal literary palette)
  static const CodexTokens dark = CodexTokens(
    bgCanvas: Color(0xFF0E1017),
    surfaceCard: Color(0xFF161923),
    surfaceElevated: Color(0xFF202433),
    borderSubtle: Color(0x1EFFFFFF),
    textPrimary: Color(0xFFFAF7F2),
    textSecondary: Color(0xFFB2B7C4),
    textMuted: Color(0xFF72788A),
    accentPrimary: Color(0xFFF97316),
    accentText: Color(0xFFFB923C),
    accentSecondary: Color(0xFFEA580C),
    statusSuccess: Color(0xFF22C55E),
    statusWarning: Color(0xFFF59E0B),
    statusDanger: Color(0xFFEF4444),
  );

  /// Light Mode ("Warm Ivory Parchment" — official Codex daylight literary palette)
  static const CodexTokens light = CodexTokens(
    bgCanvas: Color(0xFFFAF7F2),
    surfaceCard: Color(0xFFFFFFFF),
    surfaceElevated: Color(0xFFF2ECE2),
    borderSubtle: Color(0x1F0E1017),
    textPrimary: Color(0xFF0E1017),
    textSecondary: Color(0xFF4B4E59),
    textMuted: Color(0xFF7E818C),
    accentPrimary: Color(0xFFF97316),
    accentText: Color(0xFFEA580C),
    accentSecondary: Color(0xFFEA580C),
    statusSuccess: Color(0xFF16A34A),
    statusWarning: Color(0xFFD97706),
    statusDanger: Color(0xFFEF4444),
  );

  static CodexTokens of(BuildContext context) {
    final ext = Theme.of(context).extension<CodexTokens>();
    if (ext != null) return ext;
    return Theme.of(context).brightness == Brightness.dark ? dark : light;
  }

  @override
  CodexTokens copyWith({
    Color? bgCanvas,
    Color? surfaceCard,
    Color? surfaceElevated,
    Color? borderSubtle,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? accentPrimary,
    Color? accentText,
    Color? accentSecondary,
    Color? statusSuccess,
    Color? statusWarning,
    Color? statusDanger,
  }) {
    return CodexTokens(
      bgCanvas: bgCanvas ?? this.bgCanvas,
      surfaceCard: surfaceCard ?? this.surfaceCard,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      accentPrimary: accentPrimary ?? this.accentPrimary,
      accentText: accentText ?? this.accentText,
      accentSecondary: accentSecondary ?? this.accentSecondary,
      statusSuccess: statusSuccess ?? this.statusSuccess,
      statusWarning: statusWarning ?? this.statusWarning,
      statusDanger: statusDanger ?? this.statusDanger,
    );
  }

  @override
  CodexTokens lerp(ThemeExtension<CodexTokens>? other, double t) {
    if (other is! CodexTokens) return this;
    return CodexTokens(
      bgCanvas: Color.lerp(bgCanvas, other.bgCanvas, t)!,
      surfaceCard: Color.lerp(surfaceCard, other.surfaceCard, t)!,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      borderSubtle: Color.lerp(borderSubtle, other.borderSubtle, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      accentPrimary: Color.lerp(accentPrimary, other.accentPrimary, t)!,
      accentText: Color.lerp(accentText, other.accentText, t)!,
      accentSecondary: Color.lerp(accentSecondary, other.accentSecondary, t)!,
      statusSuccess: Color.lerp(statusSuccess, other.statusSuccess, t)!,
      statusWarning: Color.lerp(statusWarning, other.statusWarning, t)!,
      statusDanger: Color.lerp(statusDanger, other.statusDanger, t)!,
    );
  }
}

extension CodexThemeContextX on BuildContext {
  CodexTokens get codex => CodexTokens.of(this);
  bool get isDarkCodex => Theme.of(this).brightness == Brightness.dark;
}

/// Zero-latency instant transition for web — 0ms overhead, instant swap.
class _InstantPageTransitionsBuilder extends PageTransitionsBuilder {
  const _InstantPageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return child;
  }
}

class AppTheme {
  /// Web-optimized page transition theme — instant 0ms transitions.
  static const _webPageTransitions = PageTransitionsTheme(
    builders: {
      TargetPlatform.android: _InstantPageTransitionsBuilder(),
      TargetPlatform.iOS: _InstantPageTransitionsBuilder(),
      TargetPlatform.linux: _InstantPageTransitionsBuilder(),
      TargetPlatform.macOS: _InstantPageTransitionsBuilder(),
      TargetPlatform.windows: _InstantPageTransitionsBuilder(),
      TargetPlatform.fuchsia: _InstantPageTransitionsBuilder(),
    },
  );

  // ── Brand & Surface Aliases ──
  static const Color accent = Color(0xFFFF7A1A);
  static const Color accentSecondary = Color(0xFF6366F1);

  // Midnight Paper (Dark)
  static const Color darkBackground = Color(0xFF0E1017);
  static const Color darkSurface = Color(0xFF161923);
  static const Color darkCard = Color(0xFF1F2433);
  static const Color darkDivider = Color(0x14FFFFFF);

  // Warm Editorial (Light)
  static const Color lightBackground = Color(0xFFFAF8F5);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFF2EFE9);
  static const Color lightDivider = Color(0x141E1915);

  // ── Design Tokens: Border Radius ──
  static const double radiusSmall = 12;
  static const double radiusMedium = 16;
  static const double radiusLarge = 20;
  static const double radiusXL = 28;
  static const double radiusPill = 35;

  // ── Shared Outfit TextTheme ──
  static TextTheme _outfitTextTheme(CodexTokens tokens) {
    return GoogleFonts.outfitTextTheme(
      TextTheme(
        displayLarge: TextStyle(color: tokens.textPrimary, fontWeight: FontWeight.w700),
        displayMedium: TextStyle(color: tokens.textPrimary, fontWeight: FontWeight.w700),
        displaySmall: TextStyle(color: tokens.textPrimary, fontWeight: FontWeight.w700),
        headlineLarge: TextStyle(color: tokens.textPrimary, fontWeight: FontWeight.w700),
        headlineMedium: TextStyle(color: tokens.textPrimary, fontWeight: FontWeight.w700),
        headlineSmall: TextStyle(color: tokens.textPrimary, fontWeight: FontWeight.w600),
        titleLarge: TextStyle(color: tokens.textPrimary, fontWeight: FontWeight.w600),
        titleMedium: TextStyle(color: tokens.textPrimary, fontWeight: FontWeight.w600),
        titleSmall: TextStyle(color: tokens.textPrimary, fontWeight: FontWeight.w600),
        bodyLarge: TextStyle(color: tokens.textPrimary, fontWeight: FontWeight.w400),
        bodyMedium: TextStyle(color: tokens.textPrimary, fontWeight: FontWeight.w400),
        bodySmall: TextStyle(color: tokens.textSecondary, fontWeight: FontWeight.w400),
        labelLarge: TextStyle(color: tokens.textPrimary, fontWeight: FontWeight.w600),
        labelMedium: TextStyle(color: tokens.textSecondary, fontWeight: FontWeight.w500),
        labelSmall: TextStyle(color: tokens.textMuted, fontWeight: FontWeight.w500),
      ),
    );
  }

  // ── Shared InputDecorationTheme ──
  static InputDecorationTheme _inputDecorationTheme({
    required CodexTokens tokens,
    required Color primaryColor,
  }) {
    return InputDecorationTheme(
      filled: true,
      fillColor: tokens.surfaceElevated,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMedium),
        borderSide: BorderSide(color: tokens.borderSubtle),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMedium),
        borderSide: BorderSide(color: tokens.borderSubtle),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMedium),
        borderSide: BorderSide(color: primaryColor, width: 1.8),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMedium),
        borderSide: BorderSide(color: tokens.statusDanger),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMedium),
        borderSide: BorderSide(color: tokens.statusDanger, width: 1.8),
      ),
      hintStyle: TextStyle(color: tokens.textMuted),
      labelStyle: TextStyle(color: tokens.textSecondary),
    );
  }

  static ThemeData lightTheme(Color primaryColor, [Color? scaffoldColor]) {
    final Color effectiveAccent =
        primaryColor == Colors.orange ? CodexTokens.light.accentPrimary : primaryColor;
    final Color effectiveBg =
        (scaffoldColor == null || scaffoldColor == Colors.white)
            ? CodexTokens.light.bgCanvas
            : scaffoldColor;
    final tokens = CodexTokens.light.copyWith(
      bgCanvas: effectiveBg,
      accentPrimary: effectiveAccent,
    );
    final textTheme = _outfitTextTheme(tokens);

    return ThemeData(
      brightness: Brightness.light,
      useMaterial3: true,
      primaryColor: effectiveAccent,
      scaffoldBackgroundColor: tokens.bgCanvas,
      cardColor: tokens.surfaceCard,
      dividerColor: tokens.borderSubtle,
      textTheme: textTheme,
      extensions: [tokens],
      pageTransitionsTheme: kIsWeb ? _webPageTransitions : null,
      colorScheme: ColorScheme.fromSeed(
        seedColor: effectiveAccent,
        brightness: Brightness.light,
        primary: effectiveAccent,
        secondary: tokens.accentSecondary,
        surface: tokens.surfaceCard,
        onSurface: tokens.textPrimary,
        error: tokens.statusDanger,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: tokens.bgCanvas,
        foregroundColor: tokens.textPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        titleTextStyle: GoogleFonts.outfit(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: tokens.textPrimary,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: effectiveAccent,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusMedium),
          ),
          textStyle: GoogleFonts.outfit(
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: effectiveAccent,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusMedium),
          ),
          textStyle: GoogleFonts.outfit(
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: tokens.textPrimary,
          side: BorderSide(color: tokens.borderSubtle),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusMedium),
          ),
          textStyle: GoogleFonts.outfit(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: tokens.accentText,
          textStyle: GoogleFonts.outfit(fontWeight: FontWeight.w600),
        ),
      ),
      inputDecorationTheme: _inputDecorationTheme(
        tokens: tokens,
        primaryColor: effectiveAccent,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: tokens.surfaceCard,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(radiusLarge)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: tokens.surfaceCard,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusLarge),
          side: BorderSide(color: tokens.borderSubtle),
        ),
      ),
      cardTheme: CardThemeData(
        color: tokens.surfaceCard,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMedium),
          side: BorderSide(color: tokens.borderSubtle),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: tokens.borderSubtle,
        thickness: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: tokens.textPrimary,
        contentTextStyle: GoogleFonts.outfit(color: Colors.white, fontSize: 13.5),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusSmall),
        ),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: tokens.accentText,
        unselectedLabelColor: tokens.textSecondary,
        indicatorColor: effectiveAccent,
        labelStyle: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 14),
        unselectedLabelStyle: GoogleFonts.outfit(fontWeight: FontWeight.w500, fontSize: 14),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: tokens.surfaceElevated,
        selectedColor: effectiveAccent.withValues(alpha: 0.14),
        side: BorderSide(color: tokens.borderSubtle),
        labelStyle: GoogleFonts.outfit(color: tokens.textPrimary, fontSize: 13),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusPill),
        ),
      ),
    );
  }

  static ThemeData darkTheme([Color? primaryColor]) {
    final Color effectiveAccent = (primaryColor == null || primaryColor == Colors.orange)
        ? CodexTokens.dark.accentPrimary
        : primaryColor;
    final tokens = CodexTokens.dark.copyWith(accentPrimary: effectiveAccent);
    final textTheme = _outfitTextTheme(tokens);

    return ThemeData(
      brightness: Brightness.dark,
      useMaterial3: true,
      primaryColor: effectiveAccent,
      scaffoldBackgroundColor: tokens.bgCanvas,
      cardColor: tokens.surfaceCard,
      dividerColor: tokens.borderSubtle,
      textTheme: textTheme,
      extensions: [tokens],
      pageTransitionsTheme: kIsWeb ? _webPageTransitions : null,
      colorScheme: ColorScheme.fromSeed(
        seedColor: effectiveAccent,
        brightness: Brightness.dark,
        primary: effectiveAccent,
        secondary: tokens.accentSecondary,
        surface: tokens.surfaceCard,
        onSurface: tokens.textPrimary,
        error: tokens.statusDanger,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: tokens.bgCanvas,
        foregroundColor: tokens.textPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        titleTextStyle: GoogleFonts.outfit(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: tokens.textPrimary,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: effectiveAccent,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusMedium),
          ),
          textStyle: GoogleFonts.outfit(
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: effectiveAccent,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusMedium),
          ),
          textStyle: GoogleFonts.outfit(
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: tokens.textPrimary,
          side: BorderSide(color: tokens.borderSubtle),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusMedium),
          ),
          textStyle: GoogleFonts.outfit(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: tokens.accentText,
          textStyle: GoogleFonts.outfit(fontWeight: FontWeight.w600),
        ),
      ),
      inputDecorationTheme: _inputDecorationTheme(
        tokens: tokens,
        primaryColor: effectiveAccent,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: tokens.surfaceCard,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(radiusLarge)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: tokens.surfaceCard,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusLarge),
          side: BorderSide(color: tokens.borderSubtle),
        ),
      ),
      cardTheme: CardThemeData(
        color: tokens.surfaceCard,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMedium),
          side: BorderSide(color: tokens.borderSubtle),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: tokens.borderSubtle,
        thickness: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: tokens.surfaceElevated,
        contentTextStyle: GoogleFonts.outfit(color: tokens.textPrimary, fontSize: 13.5),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusSmall),
          side: BorderSide(color: tokens.borderSubtle),
        ),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: tokens.accentText,
        unselectedLabelColor: tokens.textSecondary,
        indicatorColor: effectiveAccent,
        labelStyle: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 14),
        unselectedLabelStyle: GoogleFonts.outfit(fontWeight: FontWeight.w500, fontSize: 14),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: tokens.surfaceElevated,
        selectedColor: effectiveAccent.withValues(alpha: 0.18),
        side: BorderSide(color: tokens.borderSubtle),
        labelStyle: GoogleFonts.outfit(color: tokens.textPrimary, fontSize: 13),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusPill),
        ),
      ),
    );
  }
}
