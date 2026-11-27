import 'package:flutter/material.dart';

/// Dekoratif bölüm ayırıcı widget.
/// Bölümler arası boşluklara görsel ritim katar.
class SectionDivider extends StatelessWidget {
  final SectionDividerStyle style;
  final double verticalPadding;

  const SectionDivider({
    super.key,
    this.style = SectionDividerStyle.gradientLine,
    this.verticalPadding = 16,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: verticalPadding),
      child: _buildDivider(isDark),
    );
  }

  Widget _buildDivider(bool isDark) {
    switch (style) {
      case SectionDividerStyle.gradientLine:
        return _GradientLineDivider(isDark: isDark);
      case SectionDividerStyle.dottedLine:
        return _DottedLineDivider(isDark: isDark);
      case SectionDividerStyle.gradientFade:
        return _GradientFadeDivider(isDark: isDark);
    }
  }
}

enum SectionDividerStyle {
  gradientLine,
  dottedLine,
  gradientFade,
}

class _GradientLineDivider extends StatelessWidget {
  final bool isDark;
  const _GradientLineDivider({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1.5,
      margin: const EdgeInsets.symmetric(horizontal: 40),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(1),
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            isDark
                ? Colors.orange.withOpacity(0.4)
                : Colors.orange.withOpacity(0.25),
            isDark
                ? Colors.purple.withOpacity(0.4)
                : Colors.purple.withOpacity(0.25),
            Colors.transparent,
          ],
          stops: const [0.0, 0.3, 0.7, 1.0],
        ),
      ),
    );
  }
}

class _DottedLineDivider extends StatelessWidget {
  final bool isDark;
  const _DottedLineDivider({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(20, (index) {
          final progress = index / 19;
          return Container(
            width: 4,
            height: 4,
            margin: const EdgeInsets.symmetric(horizontal: 3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Color.lerp(
                Colors.orange.withOpacity(isDark ? 0.5 : 0.3),
                Colors.purple.withOpacity(isDark ? 0.5 : 0.3),
                progress,
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _GradientFadeDivider extends StatelessWidget {
  final bool isDark;
  const _GradientFadeDivider({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 24,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            isDark
                ? Colors.white.withOpacity(0.02)
                : Colors.black.withOpacity(0.02),
            Colors.transparent,
          ],
        ),
      ),
      child: Center(
        child: Container(
          height: 1,
          margin: const EdgeInsets.symmetric(horizontal: 24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.transparent,
                isDark ? Colors.white10 : Colors.black12,
                Colors.transparent,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
