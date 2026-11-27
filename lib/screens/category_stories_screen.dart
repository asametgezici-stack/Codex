import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/home/cinematic_poster_card.dart';
import 'story_detail_screen.dart';
import '../services/firestore_helper.dart';

import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../utils/category_helper.dart';

class CategoryStoriesScreen extends StatefulWidget {
  static const String filterOriginals = 'CODEX_ORIGINALS_FILTER';
  static const String filterPopular = 'POPULAR_TREND_FILTER';
  final String categoryName;

  const CategoryStoriesScreen({super.key, required this.categoryName});

  @override
  State<CategoryStoriesScreen> createState() => _CategoryStoriesScreenState();
}

class _CategoryStoriesScreenState extends State<CategoryStoriesScreen> {
  late Future<QuerySnapshot> _storiesFuture;

  @override
  void initState() {
    super.initState();
    _loadStories();
  }

  void _loadStories() {
    // Show ALL stories in category (no language filter)
    Query query = FirebaseFirestore.instance.collection('stories');

    if (widget.categoryName == CategoryStoriesScreen.filterOriginals) {
      query = query.where('isOriginal', isEqualTo: true);
    } else if (widget.categoryName == CategoryStoriesScreen.filterPopular) {
      query = query
          .where('isPublished', isEqualTo: true)
          .orderBy('stats.views', descending: true);
    } else {
      query = query.where('categories', arrayContains: widget.categoryName);
    }

    query = query.limit(50);

    setState(() {
      _storiesFuture = FirestoreHelper.getSmartData(query);
    });
  }

  /// Get accent color for the category
  Color _getCategoryAccent() {
    switch (widget.categoryName) {
      case CategoryStoriesScreen.filterOriginals:
        return Colors.amber;
      case CategoryStoriesScreen.filterPopular:
        return Colors.redAccent;
      default:
        return Colors.orangeAccent;
    }
  }

  IconData _getCategoryIcon() {
    switch (widget.categoryName) {
      case CategoryStoriesScreen.filterOriginals:
        return Icons.verified_rounded;
      case CategoryStoriesScreen.filterPopular:
        return Icons.trending_up_rounded;
      default:
        return Icons.category_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = _getCategoryAccent();

    String displayTitle;
    if (widget.categoryName == CategoryStoriesScreen.filterOriginals) {
        final l10n = AppLocalizations.of(context)!;
      displayTitle = l10n.codexOriginals;
    } else if (widget.categoryName == CategoryStoriesScreen.filterPopular) {
      displayTitle = l10n.popularTrend;
    } else {
      displayTitle =
          CategoryHelper.getTranslatedCategory(context, widget.categoryName);
    }

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0D0D1A) : Colors.grey.shade50,
      body: RefreshIndicator(
        onRefresh: () async {
          _loadStories();
          await Future.delayed(const Duration(seconds: 1));
        },
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // Glassmorphic SliverAppBar
            SliverAppBar(
              expandedHeight: 180,
              pinned: true,
              stretch: true,
              backgroundColor: isDark
                  ? const Color(0xFF0D0D1A).withValues(alpha: 0.9)
                  : Colors.grey.shade50.withValues(alpha: 0.9),
              iconTheme: IconThemeData(
                  color: isDark ? Colors.white : Colors.black87),
              flexibleSpace: FlexibleSpaceBar(
                collapseMode: CollapseMode.parallax,
                titlePadding:
                    const EdgeInsets.only(left: 56, bottom: 16, right: 16),
                title: Text(
                  displayTitle,
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Gradient background
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            accent.withValues(alpha: isDark ? 0.25 : 0.15),
                            isDark
                                ? const Color(0xFF0D0D1A)
                                : Colors.grey.shade50,
                          ],
                        ),
                      ),
                    ),
                    // Decorative large icon
                    Positioned(
                      right: 30,
                      top: 60,
                      child: Icon(
                        _getCategoryIcon(),
                        size: 90,
                        color: accent.withValues(alpha: 0.08),
                      ),
                    ),
                    // Glassmorphic category pill
                    Positioned(
                      left: 20,
                      bottom: 52,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  color: accent.withValues(alpha: 0.3)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(_getCategoryIcon(),
                                    size: 14, color: accent),
                                const SizedBox(width: 6),
                                Text(
                                  displayTitle.toUpperCase(),
                                  style: GoogleFonts.outfit(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: accent,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Content
            FutureBuilder<QuerySnapshot>(
              future: _storiesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const SliverFillRemaining(
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                if (snapshot.hasError) {
                    final l10n = AppLocalizations.of(context)!;
                  return SliverFillRemaining(
                    child: Center(
                        child:
                            Text(l10n.error(snapshot.error.toString()))),
                  );
                }

                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return SliverFillRemaining(
                    child: _buildEmptyState(displayTitle, accent, isDark),
                  );
                }

                final docs = snapshot.data!.docs;

                return SliverPadding(
                  padding: const EdgeInsets.all(16),
                  sliver: SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 0.50,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 16,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final doc = docs[index];
                        final data =
                            doc.data() as Map<String, dynamic>;
                        final stats =
                            data['stats'] as Map<String, dynamic>? ??
                                {};

                        final int chapterCount =
                            stats['chapters'] ??
                                data['chapterCount'] ??
                                0;
                        final bool isCompleted =
                            data['isCompleted'] ?? false;

                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => StoryDetailScreen(
                                  storyTitle: data['title'],
                                  imageUrl: data['coverUrl'] ??
                                      "https://picsum.photos/150",
                                  storyId: doc.id,
                                ),
                              ),
                            );
                          },
                          child: CinematicPosterCard(
                            title: data['title'] ?? '',
                            authorName: data['realAuthorName'] ??
                                data['authorName'] ??
                                'Anonymous',
                            imageUrl: data['coverUrl'] ??
                                "https://picsum.photos/150",
                            viewCount: stats['views'] ?? 0,
                            voteCount: stats['likes'] ?? 0,
                            commentCount: stats['comments'] ?? 0,
                            isCompleted: isCompleted,
                            chapterCount: chapterCount,
                            isOriginal: data['isOriginal'] ?? false,
                            isCodexLibrary: data['isCodexLibrary'] ??
                                (data['authorId'] ==
                                    'codex_library_official'),
                            isDuet: data['coAuthorIds'] != null &&
                                data['coAuthorIds'] is List &&
                                (data['coAuthorIds'] as List).isNotEmpty,
                            coAuthorNames: List<String>.from(
                                data['coAuthorNames'] ?? []),
                            hasAudio: (data['podcast'] is Map)
                                ? (data['podcast']['isEnabled'] ?? false)
                                : false,
                            isInteractive:
                                data['storyFormat'] == 'interactive',
                          ),
                        );
                      },
                      childCount: docs.length,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(String title, Color accent, bool isDark) {
    return Center(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 40),
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.05)
                  : Colors.white.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.08)
                    : Colors.black.withValues(alpha: 0.05),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: accent.withValues(alpha: 0.1),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.auto_stories_rounded,
                    size: 40,
                    color: accent.withValues(alpha: 0.6),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  AppLocalizations.of(context)!.noStoriesInCat(title),
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white54 : Colors.black54,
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
