import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../data/global_data.dart';
import '../../utils/category_helper.dart';
import '../../screens/search_screen.dart';

class GlassCategoryRail extends StatelessWidget {
  final Color headerColor;
  final AppLocalizations l10n;
  final ValueChanged<String>? onCategoryTap;

  const GlassCategoryRail({
    super.key,
    required this.headerColor,
    required this.l10n,
    this.onCategoryTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Text(l10n.browseCategories,
                style: GoogleFonts.outfit(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                    color: headerColor))),
        const SizedBox(height: 8),
        SizedBox(
          height: 140, // Height for 2 rows
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: allAppCategories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.38, // Adjusted for horizontal mini-cards
            ),
            itemBuilder: (context, index) {
              final category = allAppCategories[index];
              final translatedName =
                  CategoryHelper.getTranslatedCategory(context, category);
              final config = _getCategoryConfig(category);

              return GestureDetector(
                onTap: () {
                  if (onCategoryTap != null) {
                    onCategoryTap!(category);
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (c) => SearchScreen(initialCategory: category),
                      ),
                    );
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        config.colors.first.withValues(alpha: 0.9),
                        config.colors.last,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: config.colors.last.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Stack(
                      children: [
                        Positioned(
                          right: -10,
                          bottom: -15,
                          child: Icon(
                            config.icon,
                            size: 45,
                            color: Colors.white.withValues(alpha: 0.15),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 8),
                          child: Row(
                            children: [
                              Container(
                                width: 28,
                                height: 28,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.2),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(config.icon,
                                    color: Colors.white, size: 14),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  translatedName,
                                  style: GoogleFonts.outfit(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                      height: 1.1),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  _CategoryConfig _getCategoryConfig(String category) {
    List<Color> colors = [Colors.grey.shade700, Colors.grey.shade900];
    IconData icon = Icons.book;

    switch (category) {
      case 'Aksiyon & Macera':
        colors = [const Color(0xFFFF6B6B), const Color(0xFFEE5A24)];
        icon = Icons.local_fire_department_rounded;
        break;
      case 'Bilim Kurgu':
        colors = [const Color(0xFF00D2D3), const Color(0xFF0984E3)];
        icon = Icons.rocket_launch_rounded;
        break;
      case 'Distopya':
        colors = [const Color(0xFF636E72), const Color(0xFF2D3436)];
        icon = Icons.warning_amber_rounded;
        break;
      case 'Fantastik':
        colors = [const Color(0xFFA29BFE), const Color(0xFF6C5CE7)];
        icon = Icons.auto_awesome_rounded;
        break;
      case 'Genç Kurgu':
        colors = [const Color(0xFFFDCB6E), const Color(0xFFE17055)];
        icon = Icons.school_rounded;
        break;
      case 'Genç Kız Edebiyatı':
        colors = [const Color(0xFFFF9FF3), const Color(0xFFF368E0)];
        icon = Icons.favorite_rounded;
        break;
      case 'Gerilim':
        colors = [const Color(0xFF00B894), const Color(0xFF00A170)];
        icon = Icons.psychology_rounded;
        break;
      case 'Gizem & Polisiye':
        colors = [const Color(0xFF74B9FF), const Color(0xFF0984E3)];
        icon = Icons.search_rounded;
        break;
      case 'Korku':
        colors = [const Color(0xFF2D3436), const Color(0xFF000000)];
        icon = Icons.nights_stay_rounded;
        break;
      case 'Romantik':
        colors = [const Color(0xFFFF6B81), const Color(0xFFE84393)];
        icon = Icons.favorite_border_rounded;
        break;
      case 'Mizah':
        colors = [const Color(0xFFFECA57), const Color(0xFFFF9F43)];
        icon = Icons.emoji_emotions_rounded;
        break;
      case 'Tarihi Kurgu':
        colors = [const Color(0xFFD4A574), const Color(0xFF8B4513)];
        icon = Icons.history_edu_rounded;
        break;
      case 'Şiir':
        colors = [const Color(0xFF81ECEC), const Color(0xFF00CEC9)];
        icon = Icons.edit_note_rounded;
        break;
      case 'Vampir':
        colors = [const Color(0xFFB53471), const Color(0xFF6F1E51)];
        icon = Icons.bloodtype_rounded;
        break;
      case 'Kurt Adam':
        colors = [const Color(0xFF6D4C41), const Color(0xFF3E2723)];
        icon = Icons.pets_rounded;
        break;
      case 'Paranormal':
        colors = [const Color(0xFF9B59B6), const Color(0xFF8E44AD)];
        icon = Icons.visibility_rounded;
        break;
      case 'Spiritüel':
        colors = [const Color(0xFF55EFC4), const Color(0xFF00B894)];
        icon = Icons.spa_rounded;
        break;
      case 'Kurgu Olmayan':
        colors = [const Color(0xFFB2BEC3), const Color(0xFF636E72)];
        icon = Icons.menu_book_rounded;
        break;
      case 'Edebi Kurgu':
        colors = [const Color(0xFFDFE6E9), const Color(0xFFAEB6BF)];
        icon = Icons.import_contacts_rounded;
        break;
      case 'Fan Kurgu':
        colors = [const Color(0xFFFFB347), const Color(0xFFFF8C00)];
        icon = Icons.star_rounded;
        break;
      case 'Genç Yetişkin':
        colors = [const Color(0xFFFF7675), const Color(0xFFD63031)];
        icon = Icons.person_rounded;
        break;
      case 'Yeni Yetişkin':
        colors = [const Color(0xFFE17055), const Color(0xFFD35400)];
        icon = Icons.whatshot_rounded;
        break;
      case 'Yetişkin':
        colors = [const Color(0xFF2D3436), const Color(0xFF1A1A2E)];
        icon = Icons.lock_rounded;
        break;
      case 'Dram':
        colors = [const Color(0xFF8E44AD), const Color(0xFF2C3E50)];
        icon = Icons.theater_comedy_rounded;
        break;
      case 'Fütüristik':
        colors = [const Color(0xFF0ABDE3), const Color(0xFF5F27CD)];
        icon = Icons.memory_rounded;
        break;
      case 'Dünya Klasikleri':
        colors = [const Color(0xFFB33771), const Color(0xFF6D214F)];
        icon = Icons.account_balance_rounded;
        break;
      case 'Biyografi':
      case 'Biyografi & Otobiyografi':
        colors = [const Color(0xFF3B3B98), const Color(0xFF182C61)];
        icon = Icons.face_retouching_natural_rounded;
        break;
      case 'Felsefe':
        colors = [const Color(0xFF55E6C1), const Color(0xFF58B19F)];
        icon = Icons.lightbulb_circle_rounded;
        break;
      case 'Novella':
        colors = [const Color(0xFFF97F51), const Color(0xFFB33771)];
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
