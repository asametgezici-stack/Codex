import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Zero-latency instant transition for web — 0ms overhead, instant "tık tık" screen swap.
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

  // ── Accent Color ──
  static const Color accent = Colors.orange;

  // ── Dark Mode Colors - Consistent purplish theme ──
  static const Color darkBackground = Color(0xFF1A1A2E);
  static const Color darkSurface = Color(0xFF1E1E2E);
  static const Color darkCard = Color(0xFF252542);
  static const Color darkDivider = Color(0xFF2D2D44);

  // ── Design Tokens: Border Radius ──
  static const double radiusSmall = 12;
  static const double radiusMedium = 16;
  static const double radiusLarge = 20;
  static const double radiusXL = 28;
  static const double radiusPill = 35;

  // ── Shared Outfit TextTheme ──
  static TextTheme _outfitTextTheme(Brightness brightness) {
    final baseColor =
        brightness == Brightness.dark ? Colors.white : Colors.black;
    return GoogleFonts.outfitTextTheme(
      TextTheme(
        displayLarge: TextStyle(color: baseColor),
        displayMedium: TextStyle(color: baseColor),
        displaySmall: TextStyle(color: baseColor),
        headlineLarge: TextStyle(color: baseColor),
        headlineMedium: TextStyle(color: baseColor),
        headlineSmall: TextStyle(color: baseColor),
        titleLarge: TextStyle(color: baseColor),
        titleMedium: TextStyle(color: baseColor),
        titleSmall: TextStyle(color: baseColor),
        bodyLarge: TextStyle(color: baseColor),
        bodyMedium: TextStyle(color: baseColor),
        bodySmall: TextStyle(color: baseColor),
        labelLarge: TextStyle(color: baseColor),
        labelMedium: TextStyle(color: baseColor),
        labelSmall: TextStyle(color: baseColor),
      ),
    );
  }

  // ── Shared InputDecorationTheme ──
  static InputDecorationTheme _inputDecorationTheme({
    required Brightness brightness,
    required Color primaryColor,
  }) {
    final bool isDark = brightness == Brightness.dark;
    final borderColor =
        isDark ? Colors.white24 : Colors.black.withValues(alpha: 0.15);
    final focusBorderColor = primaryColor;
    final fillColor = isDark
        ? Colors.white.withValues(alpha: 0.06)
        : Colors.black.withValues(alpha: 0.03);

    return InputDecorationTheme(
      filled: true,
      fillColor: fillColor,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMedium),
        borderSide: BorderSide(color: borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMedium),
        borderSide: BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMedium),
        borderSide: BorderSide(color: focusBorderColor, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMedium),
        borderSide: const BorderSide(color: Colors.redAccent),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMedium),
        borderSide: const BorderSide(color: Colors.redAccent, width: 2),
      ),
      hintStyle: TextStyle(
        color: isDark ? Colors.white38 : Colors.black38,
      ),
    );
  }

  static ThemeData lightTheme(Color primaryColor, Color scaffoldColor) {
    final textTheme = _outfitTextTheme(Brightness.light);
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: scaffoldColor,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        primary: primaryColor,
      ),
      useMaterial3: true,
      textTheme: textTheme,
      pageTransitionsTheme: kIsWeb ? _webPageTransitions : null,
      appBarTheme: AppBarTheme(
        backgroundColor: scaffoldColor,
        foregroundColor: Colors.black,
        elevation: 0,
        titleTextStyle: GoogleFonts.outfit(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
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
      inputDecorationTheme: _inputDecorationTheme(
        brightness: Brightness.light,
        primaryColor: primaryColor,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scaffoldColor,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(radiusLarge)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: scaffoldColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusLarge),
        ),
      ),
    );
  }

  static ThemeData darkTheme() {
    final textTheme = _outfitTextTheme(Brightness.dark);
    return ThemeData(
      brightness: Brightness.dark,
      primarySwatch: Colors.orange,
      useMaterial3: true,
      textTheme: textTheme,
      pageTransitionsTheme: kIsWeb ? _webPageTransitions : null,
      scaffoldBackgroundColor: darkBackground,
      cardColor: darkCard,
      dividerColor: darkDivider,
      appBarTheme: AppBarTheme(
        backgroundColor: darkBackground,
        foregroundColor: Colors.white,
        elevation: 0,
        titleTextStyle: GoogleFonts.outfit(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.orange,
        brightness: Brightness.dark,
        primary: Colors.orange,
        surface: darkSurface,
        onSurface: Colors.white,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.orange,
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
      inputDecorationTheme: _inputDecorationTheme(
        brightness: Brightness.dark,
        primaryColor: Colors.orange,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: darkSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(radiusLarge)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: darkSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusLarge),
        ),
      ),
      cardTheme: const CardThemeData(
        color: darkCard,
      ),
    );
  }
}
