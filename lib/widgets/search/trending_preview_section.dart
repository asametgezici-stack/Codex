import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../database/app_database.dart';
import '../../database/models/cached_story.dart';

class TrendingPreviewSection extends StatefulWidget {
  final Function(String storyId, String title, String coverUrl)? onStoryTap;

  const TrendingPreviewSection({super.key, this.onStoryTap});

  @override
  State<TrendingPreviewSection> createState() => _TrendingPreviewSectionState();
}

class _TrendingPreviewSectionState extends State<TrendingPreviewSection> {
  List<CachedStory> _trendingStories = [];
  bool _isLoading = true;
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.85);
    _loadInitialData();
    // Auto-scroll every 5 seconds
    _startAutoScroll();
  }

  void _startAutoScroll() {
    Future.delayed(const Duration(seconds: 5), () {
      if (!mounted || _trendingStories.isEmpty) return;
      final nextPage = (_currentPage + 1) % _trendingStories.length;
      _pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
      _startAutoScroll();
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _loadInitialData() async {
    _loadCache();
    await _fetchTrendingStories();
  }

  void _loadCache() {
    final trendingIds = AppDatabase.getTrendingStoryIds();
    if (trendingIds.isEmpty) return;

    final List<CachedStory> cached = [];
    for (var id in trendingIds) {
      final story = AppDatabase.getStory(id);
      if (story != null) cached.add(story);
    }

    if (cached.isNotEmpty && mounted) {
      setState(() {
        _trendingStories = cached;
        _isLoading = false;
      });
    }
  }

  Future<void> _fetchTrendingStories() async {
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .orderBy('publishedDate', descending: true)
          .limit(50)
          .get();

      var docs = snapshot.docs;

      if (docs.isEmpty) {
        final fallbackSnapshot = await FirebaseFirestore.instance
            .collection('stories')
            .where('isPublished', isEqualTo: true)
            .limit(20)
            .get();
        docs = fallbackSnapshot.docs;
      }

      // Sort by score
      docs.sort((a, b) {
        final da = a.data();
        final db = b.data();
        final sa = _calculateScore(da);
        final sb = _calculateScore(db);
        return sb.compareTo(sa);
      });

      final topDocs = docs.take(10).toList();
      final List<CachedStory> newStories = [];
      final List<String> newIds = [];

      for (var doc in topDocs) {
        final story = CachedStory.fromFirestore(doc.data(), doc.id);
        await AppDatabase.saveStory(story);
        newStories.add(story);
        newIds.add(doc.id);
      }

      await AppDatabase.saveTrendingIds(newIds);

      if (mounted) {
        setState(() {
          _trendingStories = newStories;
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint("Error fetching trending preview: $e");
      if (mounted) setState(() => _isLoading = false);
    }
  }

  double _calculateScore(Map<String, dynamic> data) {
    final stats = data['stats'] as Map<String, dynamic>? ?? {};
    final int views = stats['views'] ?? 0;
    final int likes = stats['likes'] ?? 0;
    final int comments = stats['comments'] ?? 0;
    return (views * 1.0) + (likes * 10.0) + (comments * 20.0);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (_isLoading && _trendingStories.isEmpty) {
      return const SizedBox(
        height: 270,
        child: Center(child: CircularProgressIndicator(color: Colors.orange)),
      );
    }

    if (_trendingStories.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Cinematic PageView
        SizedBox(
          height: 270,
          child: PageView.builder(
            controller: _pageController,
            physics: const BouncingScrollPhysics(),
            itemCount: _trendingStories.length,
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemBuilder: (context, index) {
              final story = _trendingStories[index];
              return _CinematicStoryCard(
                story: story,
                index: index,
                onTap: () => widget.onStoryTap?.call(
                  story.id,
                  story.title,
                  story.coverUrl,
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 12),

        // Page Indicator Dots
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _trendingStories.length.clamp(0, 10),
            (i) {
              final isCurrent = i == _currentPage;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutCubic,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: isCurrent ? 24 : 6,
                height: 5,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  gradient: isCurrent
                      ? const LinearGradient(
                          colors: [Color(0xFFFF8C00), Color(0xFFE65100)],
                        )
                      : null,
                  color: isCurrent
                      ? null
                      : (isDark
                          ? Colors.white.withValues(alpha: 0.18)
                          : Colors.black.withValues(alpha: 0.12)),
                  boxShadow: isCurrent
                      ? [
                          BoxShadow(
                            color: Colors.orange.withValues(alpha: 0.35),
                            blurRadius: 6,
                            offset: const Offset(0, 1),
                          )
                        ]
                      : null,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

/// Cinematic story card with gradient overlay, rank badge, and stat chips
class _CinematicStoryCard extends StatelessWidget {
  final CachedStory story;
  final int index;
  final VoidCallback onTap;

  const _CinematicStoryCard({
    required this.story,
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final views = story.stats['views'] ?? 0;
    final likes = story.stats['likes'] ?? 0;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: isDark
                ? Colors.white.withValues(alpha: 0.12)
                : Colors.black.withValues(alpha: 0.06),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.45 : 0.15),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Background Cover / Ornate Fallback
              if (story.coverUrl.isNotEmpty)
                CachedNetworkImage(
                  imageUrl: story.coverUrl,
                  fit: BoxFit.cover,
                  placeholder: (_, __) => Container(
                    color: isDark
                        ? const Color(0xFF1E1E2C)
                        : Colors.grey.shade200,
                  ),
                  errorWidget: (_, __, ___) => _buildBookFallbackCover(l10n),
                )
              else
                _buildBookFallbackCover(l10n),

              // Multi-stage cinematic gradient overlay for perfect readability
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.4),
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.65),
                      const Color(0xFF0A0A14).withValues(alpha: 0.95),
                    ],
                    stops: const [0.0, 0.28, 0.65, 1.0],
                  ),
                ),
              ),

              // Top-left: Rank Badge
              Positioned(
                top: 14,
                left: 14,
                child: _buildRankBadge(l10n),
              ),

              // Top-right: Category Pill (if available)
              if (story.categories.isNotEmpty)
                Positioned(
                  top: 14,
                  right: 14,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.18),
                        width: 0.8,
                      ),
                    ),
                    child: Text(
                      story.categories.first,
                      style: GoogleFonts.outfit(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

              // Bottom Content
              Positioned(
                left: 16,
                right: 16,
                bottom: 14,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Title
                    Text(
                      story.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                        height: 1.2,
                        shadows: [
                          Shadow(
                            color: Colors.black.withValues(alpha: 0.8),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),

                    // Author Row
                    Row(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const LinearGradient(
                              colors: [Color(0xFFFF8C00), Color(0xFFE65100)],
                            ),
                          ),
                          child: Center(
                            child: Text(
                              story.authorName.isNotEmpty
                                  ? story.authorName[0].toUpperCase()
                                  : 'C',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 7),
                        Expanded(
                          child: Text(
                            story.authorName,
                            style: GoogleFonts.outfit(
                              color: Colors.white.withValues(alpha: 0.85),
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Stats Row & Read Action
                    Row(
                      children: [
                        _glassStatChip(
                          Icons.visibility_outlined,
                          _formatNumber(views),
                          Colors.white70,
                        ),
                        const SizedBox(width: 8),
                        _glassStatChip(
                          Icons.favorite_rounded,
                          _formatNumber(likes),
                          const Color(0xFFFF6B81),
                        ),
                        const Spacer(),

                        // Read Action Button
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 7),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFFFF8C00),
                                Color(0xFFE65100),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.orange.withValues(alpha: 0.35),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                l10n.chatBubbleRead,
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Icon(
                                Icons.arrow_forward_rounded,
                                color: Colors.white,
                                size: 14,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRankBadge(AppLocalizations l10n) {
    List<Color> badgeColors;
    IconData badgeIcon;
    String badgeText;

    if (index == 0) {
      badgeColors = [const Color(0xFFFFD700), const Color(0xFFFF9100)];
      badgeIcon = Icons.workspace_premium_rounded;
      badgeText = '#1 ${l10n.trendingRankBadge}';
    } else if (index == 1) {
      badgeColors = [const Color(0xFFF1F5F9), const Color(0xFF94A3B8)];
      badgeIcon = Icons.star_rounded;
      badgeText = '#2 ${l10n.trendingRankBadge}';
    } else if (index == 2) {
      badgeColors = [const Color(0xFFFB923C), const Color(0xFFEA580C)];
      badgeIcon = Icons.local_fire_department_rounded;
      badgeText = '#3 ${l10n.trendingRankBadge}';
    } else {
      badgeColors = [const Color(0xFFFF8C00), const Color(0xFFE65100)];
      badgeIcon = Icons.trending_up_rounded;
      badgeText = '#${index + 1}';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: badgeColors),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: badgeColors.first.withValues(alpha: 0.4),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(badgeIcon, color: index == 1 ? Colors.black87 : Colors.white, size: 13),
          const SizedBox(width: 4),
          Text(
            badgeText,
            style: GoogleFonts.outfit(
              color: index == 1 ? Colors.black87 : Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 11.5,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _glassStatChip(IconData icon, String value, Color iconColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.12),
          width: 0.8,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: iconColor, size: 13),
          const SizedBox(width: 4),
          Text(
            value,
            style: GoogleFonts.outfit(
              color: Colors.white.withValues(alpha: 0.85),
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookFallbackCover(AppLocalizations l10n) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF141424),
            Color(0xFF1D1734),
            Color(0xFF0F0F1B),
          ],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Ambient warm/violet glow circle in center
          Center(
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFFFF9F43).withValues(alpha: 0.18),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // Ornate Inset Frame Border
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xFFFFD700).withValues(alpha: 0.2),
                  width: 1,
                ),
              ),
            ),
          ),

          // Centered Codex Insignia
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFFFF9F43).withValues(alpha: 0.12),
                    border: Border.all(
                      color: const Color(0xFFFF9F43).withValues(alpha: 0.35),
                      width: 1,
                    ),
                  ),
                  child: const Icon(
                    Icons.auto_awesome_rounded,
                    color: Color(0xFFFFB300),
                    size: 26,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.codexOriginalBadge,
                  style: GoogleFonts.outfit(
                    color: const Color(0xFFFFD700).withValues(alpha: 0.75),
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatNumber(int n) {
    if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return n.toString();
  }
}

