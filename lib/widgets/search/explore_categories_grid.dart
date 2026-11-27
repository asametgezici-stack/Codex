import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../utils/category_helper.dart';
import '../../database/app_database.dart';

class ExploreCategoriesGrid extends StatefulWidget {
  final Function(String) onCategorySelected;
  final String? contentLanguage;

  const ExploreCategoriesGrid({
    super.key,
    required this.onCategorySelected,
    this.contentLanguage,
  });

  @override
  State<ExploreCategoriesGrid> createState() => _ExploreCategoriesGridState();
}

class _ExploreCategoriesGridState extends State<ExploreCategoriesGrid> {
  Map<String, int> _categoryCounts = {};
  Map<String, int> _userAffinity = {};
  bool _isLoading = true;
  // ignore: unused_field
  String _contentLanguage = 'tr';

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  @override
  void didUpdateWidget(ExploreCategoriesGrid oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Reload counts if content language changes
    if (widget.contentLanguage != oldWidget.contentLanguage &&
        widget.contentLanguage != null) {
      _contentLanguage = widget.contentLanguage!;
      _loadCategoryCounts();
    }
  }

  Future<void> _loadInitialData() async {
    _loadCache(); // Load from Hive first (instant)
    await _loadUserSettings();
    await _loadCategoryCounts(); // Then update from network
  }

  void _loadCache() {
    final categories = CategoryHelper.allCategories;
    final Map<String, int> cachedCounts = {};
    for (var cat in categories) {
      final count = AppDatabase.getCategoryCount(cat);
      if (count != null) {
        cachedCounts[cat] = count;
      }
    }
    if (cachedCounts.isNotEmpty && mounted) {
      setState(() {
        _categoryCounts = cachedCounts;
        _isLoading = false;
      });
    }
  }

  Future<void> _loadUserSettings() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      if (widget.contentLanguage != null) {
        _contentLanguage = widget.contentLanguage!;
      }
      return;
    }
    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();
      if (doc.exists && mounted) {
        final data = doc.data() ?? {};
        final rawAff = data['stats']?['genre_affinity'] as Map<String, dynamic>? ?? {};
        setState(() {
          _contentLanguage = widget.contentLanguage ?? (doc.get('contentLanguage') ?? 'tr');
          _userAffinity = rawAff.map((k, v) => MapEntry(k, (v as num).toInt()));
        });
      }
    } catch (e) {}
  }

  Future<void> _loadCategoryCounts() async {
    final categories = CategoryHelper.allCategories;
    final Map<String, int> newCounts = {};
    
    // Check if we already have fresh data in Hive (to avoid unnecessary network calls)
    // For simplicity, we fetch count from server but only update Hive if different or new
    for (var cat in categories) {
      try {
        final countQuery = await FirebaseFirestore.instance
            .collection('stories')
            .where('isPublished', isEqualTo: true)
            .where('categories', arrayContains: cat)
            .count()
            .get(source: AggregateSource.server);
        
        final count = countQuery.count ?? 0;
        newCounts[cat] = count;
        
        // Save to cache
        await AppDatabase.saveCategoryCount(cat, count);
      } catch (e) {
        debugPrint('Error loading count for $cat: $e');
      }
    }
    
    if (mounted) {
      setState(() {
        _categoryCounts = newCounts;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final categories = List<String>.from(CategoryHelper.allCategories);
    if (_userAffinity.isNotEmpty) {
      categories.sort((a, b) {
        final affA = _userAffinity[a] ?? 0;
        final affB = _userAffinity[b] ?? 0;
        return affB.compareTo(affA); // Kullanıcının en çok okuduğu türler en başta
      });
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      height: 148, // Height for 2 sleek rows with ample vertical margin
      child: GridView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.38,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          final category = categories[index];
          final displayCategory =
              CategoryHelper.getTranslatedCategory(context, category);
          final config = _getCategoryConfig(category);
          final count = _categoryCounts[category];

          return _CategoryCard(
            title: displayCategory,
            gradientColors: config.colors,
            iconData: config.icon,
            storyCount: count,
            isLoading: _isLoading && count == null,
            isDark: isDark,
            onTap: () => widget.onCategorySelected(category),
          );
        },
      ),
    );
  }

  _CategoryConfig _getCategoryConfig(String category) {
    List<Color> colors = [Colors.grey.shade700, Colors.grey.shade900];
    IconData icon = Icons.book;

    switch (category) {
      case 'Aksiyon & Macera':
        colors = [const Color(0xFFFF6B4A), const Color(0xFFEE5A24)];
        icon = Icons.local_fire_department_rounded;
        break;
      case 'Bilim Kurgu':
        colors = [const Color(0xFF00D2D3), const Color(0xFF0984E3)];
        icon = Icons.rocket_launch_rounded;
        break;
      case 'Distopya':
        colors = [const Color(0xFFF59E0B), const Color(0xFF78716C)];
        icon = Icons.warning_amber_rounded;
        break;
      case 'Fantastik':
        colors = [const Color(0xFFA78BFA), const Color(0xFF7C3AED)];
        icon = Icons.auto_awesome_rounded;
        break;
      case 'Genç Kurgu':
        colors = [const Color(0xFFFBBF24), const Color(0xFFEA580C)];
        icon = Icons.school_rounded;
        break;
      case 'Genç Kız Edebiyatı':
        colors = [const Color(0xFFF472B6), const Color(0xFFDB2777)];
        icon = Icons.favorite_rounded;
        break;
      case 'Gerilim':
        colors = [const Color(0xFF10B981), const Color(0xFF059669)];
        icon = Icons.psychology_rounded;
        break;
      case 'Gizem & Polisiye':
        colors = [const Color(0xFF38BDF8), const Color(0xFF2563EB)];
        icon = Icons.search_rounded;
        break;
      case 'Korku':
        colors = [const Color(0xFFEF4444), const Color(0xFF7F1D1D)];
        icon = Icons.nights_stay_rounded;
        break;
      case 'Romantik':
        colors = [const Color(0xFFFB7185), const Color(0xFFE11D48)];
        icon = Icons.favorite_rounded;
        break;
      case 'Mizah':
        colors = [const Color(0xFFFCD34D), const Color(0xFFD97706)];
        icon = Icons.emoji_emotions_rounded;
        break;
      case 'Tarihi Kurgu':
        colors = [const Color(0xFFD97706), const Color(0xFF78350F)];
        icon = Icons.history_edu_rounded;
        break;
      case 'Şiir':
        colors = [const Color(0xFF2DD4BF), const Color(0xFF0D9488)];
        icon = Icons.edit_note_rounded;
        break;
      case 'Vampir':
        colors = [const Color(0xFFE11D48), const Color(0xFF881337)];
        icon = Icons.bloodtype_rounded;
        break;
      case 'Kurt Adam':
        colors = [const Color(0xFFA16207), const Color(0xFF451A03)];
        icon = Icons.pets_rounded;
        break;
      case 'Paranormal':
        colors = [const Color(0xFFC084FC), const Color(0xFF7E22CE)];
        icon = Icons.visibility_rounded;
        break;
      case 'Spiritüel':
        colors = [const Color(0xFF34D399), const Color(0xFF047857)];
        icon = Icons.spa_rounded;
        break;
      case 'Kurgu Olmayan':
        colors = [const Color(0xFF94A3B8), const Color(0xFF475569)];
        icon = Icons.menu_book_rounded;
        break;
      case 'Edebi Kurgu':
        colors = [const Color(0xFFCBD5E1), const Color(0xFF64748B)];
        icon = Icons.import_contacts_rounded;
        break;
      case 'Fan Kurgu':
        colors = [const Color(0xFFFBBF24), const Color(0xFFD97706)];
        icon = Icons.star_rounded;
        break;
      case 'Genç Yetişkin':
        colors = [const Color(0xFFFB923C), const Color(0xFFC2410C)];
        icon = Icons.person_rounded;
        break;
      case 'Yeni Yetişkin':
        colors = [const Color(0xFFF97316), const Color(0xFF9A3412)];
        icon = Icons.whatshot_rounded;
        break;
      case 'Yetişkin':
        colors = [const Color(0xFF64748B), const Color(0xFF1E293B)];
        icon = Icons.lock_rounded;
        break;
      case 'Dram':
        colors = [const Color(0xFFA855F7), const Color(0xFF4338CA)];
        icon = Icons.theater_comedy_rounded;
        break;
      case 'Fütüristik':
        colors = [const Color(0xFF06B6D4), const Color(0xFF7C3AED)];
        icon = Icons.memory_rounded;
        break;
      case 'Dünya Klasikleri':
        colors = [const Color(0xFFEAB308), const Color(0xFF92400E)];
        icon = Icons.account_balance_rounded;
        break;
      case 'Biyografi':
      case 'Biyografi & Otobiyografi':
        colors = [const Color(0xFF6366F1), const Color(0xFF312E81)];
        icon = Icons.face_retouching_natural_rounded;
        break;
      case 'Felsefe':
        colors = [const Color(0xFF14B8A6), const Color(0xFF0F766E)];
        icon = Icons.lightbulb_circle_rounded;
        break;
      case 'Novella':
        colors = [const Color(0xFFFB7185), const Color(0xFF9F1239)];
        icon = Icons.menu_book_rounded;
        break;
    }

    return _CategoryConfig(colors, icon);
  }
}

class _CategoryConfig {
  final List<Color> colors;
  final IconData icon;

  _CategoryConfig(this.colors, this.icon);
}

class _CategoryCard extends StatelessWidget {
  final String title;
  final List<Color> gradientColors;
  final IconData iconData;
  final int? storyCount;
  final bool isLoading;
  final bool isDark;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.title,
    required this.gradientColors,
    required this.iconData,
    required this.storyCount,
    required this.isLoading,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final primaryColor = gradientColors.first;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        splashColor: primaryColor.withValues(alpha: 0.15),
        highlightColor: primaryColor.withValues(alpha: 0.08),
        child: Container(
          decoration: BoxDecoration(
            color: isDark
                ? const Color(0xFF141423).withValues(alpha: 0.9)
                : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: primaryColor.withValues(alpha: isDark ? 0.3 : 0.2),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: primaryColor.withValues(alpha: isDark ? 0.12 : 0.08),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
              if (!isDark)
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              children: [
                // 1. Ambient Corner Glow
                Positioned(
                  right: -15,
                  bottom: -15,
                  child: Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          primaryColor.withValues(alpha: isDark ? 0.28 : 0.16),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),

                // 2. Subtle decorative icon watermark
                Positioned(
                  right: -6,
                  bottom: -8,
                  child: Icon(
                    iconData,
                    size: 46,
                    color: primaryColor.withValues(alpha: isDark ? 0.1 : 0.07),
                  ),
                ),

                // 3. Card Content
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: Row(
                    children: [
                      // Glowing Icon Container
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              primaryColor.withValues(alpha: isDark ? 0.28 : 0.15),
                              gradientColors.last.withValues(alpha: isDark ? 0.12 : 0.06),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(11),
                          border: Border.all(
                            color: primaryColor.withValues(alpha: isDark ? 0.45 : 0.25),
                            width: 1,
                          ),
                        ),
                        child: Icon(
                          iconData,
                          color: primaryColor,
                          size: 17,
                        ),
                      ),
                      const SizedBox(width: 8),

                      // Text Column
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: GoogleFonts.outfit(
                                color: isDark
                                    ? Colors.white
                                    : const Color(0xFF1E293B),
                                fontWeight: FontWeight.w700,
                                fontSize: 12.5,
                                height: 1.15,
                                letterSpacing: -0.2,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            if (storyCount != null && storyCount! > 0) ...[
                              const SizedBox(height: 1),
                              Text(
                                '$storyCount ${AppLocalizations.of(context)?.storyCountUnit ?? ""}',
                                style: GoogleFonts.outfit(
                                  color: isDark ? Colors.white38 : Colors.black45,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ],
                        ),
                      ),

                      // Sleek chevron
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 16,
                        color: isDark
                            ? Colors.white.withValues(alpha: 0.18)
                            : Colors.black.withValues(alpha: 0.15),
                      ),
                    ],
                  ),
                ),

                // 4. Loading Shimmer
                if (isLoading)
                  Positioned.fill(
                    child: Container(
                      color: (isDark ? Colors.white : Colors.black)
                          .withValues(alpha: 0.04),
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

