import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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
    final categories = ["Tümü", ...CategoryHelper.allCategories];
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF13121C) : Colors.white,
        border: Border(
          right: BorderSide(
            color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.06),
          ),
        ),
      ),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.filter_list_rounded, color: Colors.orange, size: 20),
                const SizedBox(width: 8),
                Text(
                  l10n.filter,
                  style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w800),
                ),
              ],
            ),
            const SizedBox(height: 18),
            
            // Search Input
            TextField(
              style: GoogleFonts.outfit(fontSize: 14),
              decoration: InputDecoration(
                hintText: l10n.ara,
                hintStyle: GoogleFonts.outfit(fontSize: 13, color: Colors.grey),
                prefixIcon: const Icon(Icons.search_rounded, size: 20, color: Colors.orange),
                filled: true,
                fillColor: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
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
                color: isDark ? Colors.white54 : Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 8),
            _buildSortOption("newest", l10n.enYeni, isDark),
            _buildSortOption("popular", l10n.enPopuler, isDark),
            _buildSortOption("likes", l10n.enCokBegenilen, isDark),

            Divider(height: 36, color: isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.06)),

            // Categories
            Text(
              l10n.tutorialSearchCategoriesTitle.toUpperCase(),
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.w800,
                fontSize: 11,
                letterSpacing: 1.1,
                color: isDark ? Colors.white54 : Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 10),
            ...categories.map((c) => _buildCategoryOption(c, l10n, isDark)),
          ],
        ),
      ),
    );
  }

  Widget _buildSortOption(String value, String label, bool isDark) {
    return RadioListTile<String>(
      title: Text(
        label,
        style: GoogleFonts.outfit(
          fontSize: 13.5,
          fontWeight: selectedSort == value ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
      value: value,
      groupValue: selectedSort,
      onChanged: (val) {
        if (val != null) onFilterChanged(selectedCategory, val);
      },
      contentPadding: EdgeInsets.zero,
      dense: true,
      activeColor: Colors.orange,
    );
  }

  Widget _buildCategoryOption(String category, AppLocalizations l10n, bool isDark) {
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
              ? Colors.orange.withValues(alpha: 0.14)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: isSelected
              ? Border.all(color: Colors.orange.withValues(alpha: 0.35), width: 1)
              : null,
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.check_circle_rounded : Icons.circle_outlined,
              size: 16,
              color: isSelected ? Colors.orange : (isDark ? Colors.white30 : Colors.grey.shade400),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                displayName,
                style: GoogleFonts.outfit(
                  color: isSelected ? Colors.orange : (isDark ? Colors.white70 : Colors.black87),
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
