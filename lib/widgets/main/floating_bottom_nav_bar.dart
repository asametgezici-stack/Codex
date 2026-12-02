import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';

class FloatingBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final List<BottomNavigationBarItem> items;
  final bool isDark;

  const FloatingBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final t = CodexTokens.of(context);
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        margin: EdgeInsets.fromLTRB(18, 0, 18, 16 + bottomPadding),
        height: 68,
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: BorderRadius.circular(AppTheme.radiusPill),
          border: Border.all(color: t.borderSubtle, width: 1.1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.42 : 0.10),
              blurRadius: 22,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(items.length, (index) {
            final isSelected = index == currentIndex;
            final item = items[index];

            return GestureDetector(
              onTap: () => onTap(index),
              behavior: HitTestBehavior.opaque,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: isSelected
                    ? BoxDecoration(
                        color: t.accentPrimary.withValues(alpha: isDark ? 0.16 : 0.12),
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(
                          color: t.accentPrimary.withValues(alpha: 0.35),
                          width: 1,
                        ),
                      )
                    : null,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _getIconData(item, isSelected),
                      color: isSelected ? t.accentPrimary : t.textSecondary,
                      size: isSelected ? 24 : 22,
                    ),
                    if (isSelected)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          item.label ?? '',
                          style: GoogleFonts.outfit(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: t.accentText,
                            height: 1.2,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  IconData? _getIconData(BottomNavigationBarItem item, bool isSelected) {
    if (isSelected && item.activeIcon is Icon) {
      return (item.activeIcon as Icon).icon;
    }
    if (item.icon is Icon) return (item.icon as Icon).icon;
    return Icons.circle;
  }
}
