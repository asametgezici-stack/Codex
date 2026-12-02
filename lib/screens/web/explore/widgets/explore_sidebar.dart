import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../theme/app_theme.dart';
import '../../../../utils/category_helper.dart';

class ExploreSidebar extends StatelessWidget {
  final String selectedCategory;
  final String selectedSort;
  final Function(String, String) onFilterChanged;
  final Function(String) onSearch;

  const ExploreSidebar({
    super.key,
    required this.selectedCategory,
    required this.selectedSort,
    required this.onFilterChanged,
    required this.onSearch,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = CodexTokens.of(context);
    final categories = ["Tümü", ...CategoryHelper.allCategories];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        border: Border(
          right: BorderSide(color: t.borderSubtle),
        ),
      ),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.filter_list_rounded, color: t.accentPrimary, size: 20),
                const SizedBox(width: 8),
                Text(
                  l10n.filter,
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: t.textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Search Input
            TextField(
              style: GoogleFonts.outfit(fontSize: 14, color: t.textPrimary),
              decoration: InputDecoration(
                hintText: l10n.ara,
                hintStyle: GoogleFonts.outfit(fontSize: 13, color: t.textMuted),
                prefixIcon: Icon(Icons.search_rounded, size: 20, color: t.accentPrimary),
                filled: true,
                fillColor: t.surfaceElevated,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: t.borderSubtle),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: t.borderSubtle),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              ),
              onChanged: onSearch,
            ),
            const SizedBox(height: 24),

            // Sort
            Text(
              l10n.siralama.toUpperCase(),
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.w800,
                fontSize: 11,
                letterSpacing: 1.1,
                color: t.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            RadioGroup<String>(
              groupValue: selectedSort,
              onChanged: (val) {
                if (val != null) onFilterChanged(selectedCategory, val);
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildSortOption("newest", l10n.enYeni, t),
                  _buildSortOption("popular", l10n.enPopuler, t),
                  _buildSortOption("likes", l10n.enCokBegenilen, t),
                ],
              ),
            ),

            Divider(height: 36, color: t.borderSubtle),

            // Categories
            Text(
              l10n.tutorialSearchCategoriesTitle.toUpperCase(),
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.w800,
                fontSize: 11,
                letterSpacing: 1.1,
                color: t.textSecondary,
              ),
            ),
            const SizedBox(height: 10),
            ...categories.map((c) => _buildCategoryOption(c, l10n, t)),
          ],
        ),
      ),
    );
  }

  Widget _buildSortOption(String value, String label, CodexTokens t) {
    return RadioListTile<String>(
      title: Text(
        label,
        style: GoogleFonts.outfit(
          fontSize: 13.5,
          color: t.textPrimary,
          fontWeight: selectedSort == value ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
      value: value,
      contentPadding: EdgeInsets.zero,
      dense: true,
      fillColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected) ? t.accentPrimary : t.textMuted,
      ),
    );
  }

  Widget _buildCategoryOption(String category, AppLocalizations l10n, CodexTokens t) {
    final isSelected = selectedCategory == category;
    final displayName = category == "Tümü"
        ? l10n.all
        : CategoryHelper.getTranslatedCategoryWithL10n(l10n, category);
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: () => onFilterChanged(category, selectedSort),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
        margin: const EdgeInsets.only(bottom: 3),
        decoration: BoxDecoration(
          color: isSelected
              ? t.accentPrimary.withValues(alpha: 0.14)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: isSelected
              ? Border.all(color: t.accentPrimary.withValues(alpha: 0.35), width: 1)
              : null,
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.check_circle_rounded : Icons.circle_outlined,
              size: 16,
              color: isSelected ? t.accentPrimary : t.textMuted,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                displayName,
                style: GoogleFonts.outfit(
                  color: isSelected ? t.accentPrimary : t.textPrimary,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
