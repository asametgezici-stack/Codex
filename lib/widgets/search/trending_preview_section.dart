import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../database/app_database.dart';
import '../../database/models/cached_story.dart';
import '../../services/firestore_helper.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';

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
  Timer? _autoScrollTimer;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.88);
    _loadInitialData();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _autoScrollTimer?.cancel();
    _autoScrollTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted ||
          _trendingStories.isEmpty ||
          !_pageController.hasClients) {
        return;
      }
      final nextPage = (_currentPage + 1) % _trendingStories.length;
      _pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 560),
        curve: Curves.easeOutCubic,
      );
    });
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _loadInitialData() async {
    _loadCache();
    final hasValidCache =
        _trendingStories.isNotEmpty && _trendingStories.every((s) => !s.isStale());
    if (hasValidCache) return;
    await _fetchTrendingStories();
  }

  void _loadCache() {
    final trendingIds = AppDatabase.getTrendingStoryIds();
    if (trendingIds.isEmpty) return;

    final List<CachedStory> cached = [];
    for (final id in trendingIds) {
      final story = AppDatabase.getStory(id);
      if (story != null) cached.add(story);
    }

    if (cached.isNotEmpty) {
      _trendingStories = cached;
      _isLoading = false;
    }
  }

  Future<void> _fetchTrendingStories() async {
    try {
      final snapshot = await FirestoreHelper.getSmartData(
        FirebaseFirestore.instance
            .collection('stories')
            .where('isPublished', isEqualTo: true)
            .orderBy('publishedDate', descending: true)
            .limit(30),
        refreshInterval: const Duration(minutes: 20),
      );

      var docs = List<DocumentSnapshot>.from(snapshot.docs);
      if (docs.isEmpty) {
        final fallbackSnapshot = await FirestoreHelper.getSmartData(
          FirebaseFirestore.instance
              .collection('stories')
              .where('isPublished', isEqualTo: true)
              .limit(20),
          refreshInterval: const Duration(minutes: 20),
        );
        docs = List<DocumentSnapshot>.from(fallbackSnapshot.docs);
      }

      docs.sort((a, b) {
        final da = (a.data() as Map<String, dynamic>?) ?? {};
        final db = (b.data() as Map<String, dynamic>?) ?? {};
        return _calculateScore(db).compareTo(_calculateScore(da));
      });

      final topDocs = docs.take(10).toList();
      final List<CachedStory> newStories = [];
      final List<String> newIds = [];

      for (final doc in topDocs) {
        final data = (doc.data() as Map<String, dynamic>?) ?? {};
        newStories.add(CachedStory.fromFirestore(data, doc.id));
        newIds.add(doc.id);
      }

      if (newStories.isNotEmpty) {
        await AppDatabase.saveStories(newStories);
        await AppDatabase.saveTrendingIds(newIds);
      }

      if (mounted) {
        setState(() {
          _trendingStories = newStories;
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('Error fetching trending preview: $e');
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
    final t = context.folio;

    if (_isLoading && _trendingStories.isEmpty) {
      return SizedBox(
        height: 268,
        child: Center(child: CircularProgressIndicator(color: t.signalCoral)),
      );
    }

    if (_trendingStories.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 268,
          child: PageView.builder(
            controller: _pageController,
            physics: const BouncingScrollPhysics(),
            itemCount: _trendingStories.length,
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemBuilder: (context, index) {
              final story = _trendingStories[index];
              return _FolioTrendingCard(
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
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_trendingStories.length.clamp(0, 10), (i) {
            final isCurrent = i == _currentPage;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 240),
              curve: Curves.easeOutCubic,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: isCurrent ? 22 : 7,
              height: 4,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2),
                color: isCurrent ? t.signalCoral : t.borderSubtle,
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _FolioTrendingCard extends StatelessWidget {
  final CachedStory story;
  final int index;
  final VoidCallback onTap;

  const _FolioTrendingCard({
    required this.story,
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final views = story.stats['views'] ?? 0;
    final likes = story.stats['likes'] ?? 0;

    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 4),
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          border: Border.all(
            color: index == 0 ? t.signalCoral : t.borderSubtle,
            width: index == 0 ? 1.4 : FolioMetrics.hairline,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (story.coverUrl.isNotEmpty)
                CachedNetworkImage(
                  imageUrl: story.coverUrl,
                  fit: BoxFit.cover,
                  placeholder: (_, __) => Container(color: t.surfaceElevated),
                  errorWidget: (_, __, ___) =>
                      _buildBookFallbackCover(t, l10n),
                )
              else
                _buildBookFallbackCover(t, l10n),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.35),
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.72),
                      Colors.black.withValues(alpha: 0.94),
                    ],
                    stops: const [0.0, 0.28, 0.62, 1.0],
                  ),
                ),
              ),
              Positioned(
                top: 12,
                left: 12,
                child: FolioMonoBadge(
                  label:
                      '#${(index + 1).toString().padLeft(2, '0')} // ${folioUpper(context, l10n.trendingRankBadge)}',
                  backgroundColor: index == 0 ? t.signalCoral : t.contrastBlock,
                  textColor: index == 0 ? Colors.white : t.contrastInk,
                  borderColor: Colors.transparent,
                  fontSize: 9.5,
                ),
              ),
              if (story.categories.isNotEmpty)
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.65),
                      borderRadius: BorderRadius.circular(
                        FolioMetrics.innerRadius,
                      ),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Text(
                      story.categories.first,
                      style: FolioTypography.mono(
                        color: Colors.white,
                        fontSize: 9.5,
                      ),
                    ),
                  ),
                ),
              Positioned(
                left: 14,
                right: 14,
                bottom: 14,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      story.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: FolioTypography.display(
                        color: Colors.white,
                        fontSize: 18.5,
                        letterSpacing: -0.45,
                        height: 1.15,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      story.authorName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FolioTypography.body(
                        color: Colors.white70,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        _statChip(
                          Icons.visibility_rounded,
                          _formatNumber(views),
                          Colors.white70,
                        ),
                        const SizedBox(width: 8),
                        _statChip(
                          Icons.star_rounded,
                          _formatNumber(likes),
                          t.signalCoral,
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: t.signalCoral,
                            borderRadius: BorderRadius.circular(
                              FolioMetrics.innerRadius + 2,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                l10n.chatBubbleRead,
                                style: FolioTypography.display(
                                  color: Colors.white,
                                  fontSize: 12,
                                  letterSpacing: -0.1,
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Icon(
                                Icons.arrow_forward_rounded,
                                color: Colors.white,
                                size: 13,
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

  Widget _statChip(IconData icon, String value, Color iconColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3.5),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: iconColor, size: 12),
          const SizedBox(width: 4),
          Text(
            value,
            style: FolioTypography.mono(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookFallbackCover(FolioTokens t, AppLocalizations l10n) {
    return Container(
      color: t.contrastBlock,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.auto_stories_rounded, color: t.signalCoral, size: 32),
            const SizedBox(height: 8),
            Text(
              l10n.codexOriginalBadge,
              style: FolioTypography.mono(
                color: t.contrastInk,
                fontSize: 10,
                letterSpacing: 1.8,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatNumber(int n) {
    if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return n.toString();
  }
}
