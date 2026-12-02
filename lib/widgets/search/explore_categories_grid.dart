import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../database/app_database.dart';
import '../../services/firestore_helper.dart';
import '../../services/hive_cache_service.dart';
import '../../services/user_session_stream.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../utils/category_helper.dart';
import '../mobile/folio_bento.dart';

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
    if (widget.contentLanguage != oldWidget.contentLanguage &&
        widget.contentLanguage != null) {
      _contentLanguage = widget.contentLanguage!;
      _loadCategoryCounts();
    }
  }

  Future<void> _loadInitialData() async {
    _loadCache();
    await _loadUserSettings();
    await _loadCategoryCounts();
  }

  void _loadCache() {
    final categories = CategoryHelper.allCategories;
    final Map<String, int> cachedCounts = {};
    for (final cat in categories) {
      final count = AppDatabase.getCategoryCount(cat);
      if (count != null) cachedCounts[cat] = count;
    }
    if (cachedCounts.isNotEmpty) {
      _categoryCounts = cachedCounts;
      _isLoading = false;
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
      Map<String, dynamic>? data = UserSessionStream.instance.latestData;
      if (data == null) {
        final doc = await FirestoreHelper.getSmartDoc(
          FirebaseFirestore.instance.collection('users').doc(user.uid),
          refreshInterval: const Duration(minutes: 15),
        );
        if (doc.exists && doc.data() != null) {
          data = doc.data()! as Map<String, dynamic>;
        }
      }
      if (data != null && mounted) {
        final rawAff = (data['stats'] as Map?)?['genre_affinity']
                as Map<String, dynamic>? ??
            {};
        setState(() {
          _contentLanguage = widget.contentLanguage ??
              (data!['contentLanguage']?.toString() ?? 'tr');
          _userAffinity = rawAff.map((k, v) => MapEntry(k, (v as num).toInt()));
        });
      }
    } catch (_) {}
  }

  Future<void> _loadCategoryCounts() async {
    final categories = CategoryHelper.allCategories;
    final cachedDoc =
        HiveCacheService.get('category_counts_doc', maxAgeMinutes: 360);
    if (cachedDoc != null &&
        cachedDoc['_isStale'] != true &&
        cachedDoc['counts'] is Map) {
      final rawCounts = cachedDoc['counts'] as Map;
      final parsed = <String, int>{};
      for (final cat in categories) {
        final val = rawCounts[cat];
        parsed[cat] = val is num ? val.toInt() : 0;
      }
      if (mounted) {
        setState(() {
          _categoryCounts = parsed;
          _isLoading = false;
        });
      }
      return;
    }

    try {
      final aggDoc = await FirestoreHelper.getSmartDoc(
        FirebaseFirestore.instance
            .collection('app_config')
            .doc('category_counts'),
        refreshInterval: const Duration(minutes: 60),
      );
      if (aggDoc.exists && aggDoc.data() != null) {
        final data = aggDoc.data()! as Map<String, dynamic>;
        final rawCounts = data['counts'];
        if (rawCounts is Map && rawCounts.isNotEmpty) {
          final parsed = <String, int>{};
          for (final cat in categories) {
            final val = rawCounts[cat];
            parsed[cat] = val is num ? val.toInt() : 0;
          }
          await AppDatabase.saveCategoryCounts(parsed);
          await HiveCacheService.put('category_counts_doc', {
            'counts': parsed,
            'totalPublished': data['totalPublished'] ?? 0,
          });
          if (mounted) {
            setState(() {
              _categoryCounts = parsed;
              _isLoading = false;
            });
          }
          return;
        }
      }
    } catch (e) {
      debugPrint('Error reading aggregated category_counts: $e');
    }

    if (_categoryCounts.isNotEmpty) return;

    final Map<String, int> newCounts = {};
    for (final cat in categories) {
      try {
        final countQuery = await FirebaseFirestore.instance
            .collection('stories')
            .where('isPublished', isEqualTo: true)
            .where('categories', arrayContains: cat)
            .count()
            .get();
        newCounts[cat] = countQuery.count ?? 0;
      } catch (e) {
        debugPrint('Error loading count for $cat: $e');
      }
    }

    if (newCounts.isNotEmpty) {
      await AppDatabase.saveCategoryCounts(newCounts);
      await HiveCacheService.put('category_counts_doc', {'counts': newCounts});
    }

    if (mounted) {
      setState(() {
        if (newCounts.isNotEmpty) _categoryCounts = newCounts;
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
        return affB.compareTo(affA);
      });
    }

    final t = context.folio;

    return SizedBox(
      height: 146,
      child: GridView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.37,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          final category = categories[index];
          final displayCategory =
              CategoryHelper.getTranslatedCategory(context, category);
          final config = _getCategoryConfig(category, t);
          final count = _categoryCounts[category];

          return _FolioCategoryTile(
            title: displayCategory,
            accentColor: config.accent,
            iconData: config.icon,
            storyCount: count,
            isLoading: _isLoading && count == null,
            onTap: () => widget.onCategorySelected(category),
          );
        },
      ),
    );
  }

  ({Color accent, IconData icon}) _getCategoryConfig(
    String category,
    FolioTokens t,
  ) {
    return switch (category) {
      'Aksiyon & Macera' => (
          accent: t.signalCoral,
          icon: Icons.local_fire_department_rounded,
        ),
      'Bilim Kurgu' => (accent: t.petrolTeal, icon: Icons.rocket_launch_rounded),
      'Distopya' => (accent: t.statusWarning, icon: Icons.warning_amber_rounded),
      'Fantastik' => (accent: t.signalCoral, icon: Icons.auto_awesome_rounded),
      'Genç Kurgu' => (accent: t.statusWarning, icon: Icons.school_rounded),
      'Genç Kız Edebiyatı' => (
          accent: t.signalCoral,
          icon: Icons.favorite_rounded,
        ),
      'Gerilim' => (accent: t.statusSuccess, icon: Icons.psychology_rounded),
      'Gizem & Polisiye' => (accent: t.petrolTeal, icon: Icons.search_rounded),
      'Korku' => (accent: t.statusDanger, icon: Icons.nights_stay_rounded),
      'Romantik' => (accent: t.signalCoral, icon: Icons.favorite_rounded),
      'Mizah' => (accent: t.statusWarning, icon: Icons.emoji_emotions_rounded),
      'Tarihi Kurgu' => (accent: t.statusWarning, icon: Icons.history_edu_rounded),
      'Şiir' => (accent: t.petrolTeal, icon: Icons.edit_note_rounded),
      'Vampir' => (accent: t.statusDanger, icon: Icons.bloodtype_rounded),
      'Kurt Adam' => (accent: t.statusWarning, icon: Icons.pets_rounded),
      'Paranormal' => (accent: t.petrolTeal, icon: Icons.visibility_rounded),
      'Spiritüel' => (accent: t.statusSuccess, icon: Icons.spa_rounded),
      'Kurgu Olmayan' => (accent: t.inkPrimary, icon: Icons.menu_book_rounded),
      'Edebi Kurgu' => (accent: t.petrolTeal, icon: Icons.import_contacts_rounded),
      'Fan Kurgu' => (accent: t.statusWarning, icon: Icons.star_rounded),
      'Genç Yetişkin' => (accent: t.signalCoral, icon: Icons.person_rounded),
      'Yeni Yetişkin' => (accent: t.signalCoral, icon: Icons.whatshot_rounded),
      'Yetişkin' => (accent: t.inkMuted, icon: Icons.lock_rounded),
      'Dram' => (accent: t.petrolTeal, icon: Icons.theater_comedy_rounded),
      'Fütüristik' => (accent: t.petrolTeal, icon: Icons.memory_rounded),
      'Dünya Klasikleri' => (
          accent: t.statusWarning,
          icon: Icons.account_balance_rounded,
        ),
      'Biyografi' || 'Biyografi & Otobiyografi' => (
          accent: t.petrolTeal,
          icon: Icons.face_retouching_natural_rounded,
        ),
      'Felsefe' => (accent: t.statusSuccess, icon: Icons.lightbulb_rounded),
      'Novella' => (accent: t.signalCoral, icon: Icons.menu_book_rounded),
      _ => (accent: t.inkSecondary, icon: Icons.book_rounded),
    };
  }
}

class _FolioCategoryTile extends StatelessWidget {
  final String title;
  final Color accentColor;
  final IconData iconData;
  final int? storyCount;
  final bool isLoading;
  final VoidCallback onTap;

  const _FolioCategoryTile({
    required this.title,
    required this.accentColor,
    required this.iconData,
    required this.storyCount,
    required this.isLoading,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    return FolioBentoCard(
      onTap: onTap,
      borderRadius: FolioMetrics.midRadius,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(FolioMetrics.innerRadius + 2),
              border: Border.all(
                color: accentColor.withValues(alpha: 0.35),
                width: FolioMetrics.hairline,
              ),
            ),
            child: Icon(iconData, color: accentColor, size: 17),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: FolioTypography.display(
                    color: t.inkPrimary,
                    fontSize: 12.5,
                    letterSpacing: -0.2,
                    height: 1.12,
                  ),
                ),
                if (storyCount != null && storyCount! > 0) ...[
                  const SizedBox(height: 2),
                  Text(
                    '$storyCount ${AppLocalizations.of(context)?.storyCountUnit ?? ''}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.mono(
                      color: t.inkMuted,
                      fontSize: 9.5,
                    ),
                  ),
                ] else if (isLoading) ...[
                  const SizedBox(height: 3),
                  Container(
                    width: 28,
                    height: 6,
                    decoration: BoxDecoration(
                      color: t.surfaceElevated,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ],
              ],
            ),
          ),
          Icon(Icons.arrow_forward_rounded, size: 14, color: t.inkMuted),
        ],
      ),
    );
  }
}
