import 'package:flutter/material.dart';

class ChannelTheme {
  // Soft Matte Slate Palette
  static const Color darkBackground = Color(0xFF1A1A1A);
  static const Color matteSurface = Color(0xFF252525);
  static const Color matteBorder = Color(0xFF333333);
  static const Color accentColor = Color(0xFF7C4DFF); // Vibrant Violet
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Colors.white70;
  static const Color textMuted = Colors.white38;
  
  // Gradients
  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFF7C4DFF), Color(0xFFAB47BC)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Shadows
  static List<BoxShadow> sharpShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.5),
      blurRadius: 12,
      spreadRadius: 2,
      offset: const Offset(0, 4),
    ),
  ];

  // Matte Decoration
  static BoxDecoration matteDecoration({
    double borderRadius = 12,
    Color? borderOverlay,
    Color? color,
  }) {
    return BoxDecoration(
      color: color ?? matteSurface,
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(
        color: borderOverlay ?? matteBorder,
        width: 1.0,
      ),
      boxShadow: sharpShadow,
    );
  }

  // Text Styles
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
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      labelStyle: const TextStyle(color: textMuted, fontSize: 13),
      hintStyle: const TextStyle(color: textMuted, fontSize: 13),
      prefixIcon: icon != null ? Icon(icon, color: textSecondary, size: 20) : null,
      filled: true,
      fillColor: matteSurface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: matteBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: accentColor, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.redAccent.withOpacity(0.5)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.redAccent),
      ),
    );
  }
}
