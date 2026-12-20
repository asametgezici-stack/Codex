import 'dart:async';
import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/home_provider.dart';
import '../../screens/story_detail_screen.dart';
import '../../theme/mobile_folio_theme.dart';
import '../common/codex_cached_image.dart';
import '../mobile/folio_bento.dart';

/// Neo-Swiss split-stage featured showcase carousel powered by
/// [contentLanguageProvider] and `app_config/featured`.
class CinematicHomeSlider extends ConsumerStatefulWidget {
  const CinematicHomeSlider({super.key});

  static void clearCache() => _CinematicHomeSliderState.clearCache();

  @override
  ConsumerState<CinematicHomeSlider> createState() =>
      _CinematicHomeSliderState();
}

class _CinematicHomeSliderState extends ConsumerState<CinematicHomeSlider> {
  static const Duration _cacheTtl = Duration(minutes: 15);
  static Map<String, dynamic>? _cachedConfig;
  static DateTime? _cachedConfigAt;
  static final Map<String, List<DocumentSnapshot>> _cachedStoriesByLang = {};
  static final Map<String, DateTime> _cachedStoriesAtByLang = {};
  static final Map<String, Future<List<DocumentSnapshot>>> _inFlightByLang = {};

  static void clearCache() {
    _cachedConfig = null;
    _cachedConfigAt = null;
    _cachedStoriesByLang.clear();
    _cachedStoriesAtByLang.clear();
    _inFlightByLang.clear();
  }

  final PageController _pageController = PageController(viewportFraction: 0.91);
  int _currentPage = 0;
  int _virtualPage = 0;
  Timer? _timer;
  String? _loadedLanguage;
  Future<List<DocumentSnapshot>>? _storiesFuture;

  @override
  void initState() {
    super.initState();
    _startAutoPlay();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _startAutoPlay() {
    _timer = Timer.periodic(const Duration(seconds: 8), (timer) {
      if (_pageController.hasClients) {
        final int nextPage = _virtualPage + 1;
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 900),
          curve: Curves.fastOutSlowIn,
        );
      }
    });
  }

  static Future<Map<String, dynamic>?> _loadFeaturedConfig() async {
    final now = DateTime.now();
    if (_cachedConfigAt != null && now.difference(_cachedConfigAt!) < _cacheTtl) {
      return _cachedConfig;
    }
    try {
      final snap = await FirebaseFirestore.instance
          .collection('app_config')
          .doc('featured')
          .get();
      _cachedConfig = snap.exists ? snap.data() : null;
      _cachedConfigAt = DateTime.now();
      return _cachedConfig;
    } catch (_) {
      return _cachedConfig;
    }
  }

  static Future<List<DocumentSnapshot>> _loadFeaturedStories(String language) {
    final now = DateTime.now();
    final cached = _cachedStoriesByLang[language];
    final cachedAt = _cachedStoriesAtByLang[language];
    if (cached != null &&
        cachedAt != null &&
        now.difference(cachedAt) < _cacheTtl) {
      return Future.value(cached);
    }
    final existing = _inFlightByLang[language];
    if (existing != null) return existing;

    final future = () async {
      try {
        final configData = await _loadFeaturedConfig();
        List<String> featuredIds = [];
        if (configData != null) {
          if (configData[language] is List &&
              (configData[language] as List).isNotEmpty) {
            featuredIds = List<String>.from(configData[language]);
          } else if (configData['tr'] is List &&
              (configData['tr'] as List).isNotEmpty) {
            featuredIds = List<String>.from(configData['tr']);
          }
        }

        List<DocumentSnapshot> stories = [];
        if (featuredIds.isNotEmpty) {
          final safeIds = featuredIds.take(10).toList();
          final docs = await Future.wait(
            safeIds.map(
              (id) => FirebaseFirestore.instance
                  .collection('stories')
                  .doc(id)
                  .get()
                  .then<DocumentSnapshot<Map<String, dynamic>>?>((d) => d)
                  .catchError((_) => null),
            ),
          );
          for (final doc in docs) {
            if (doc == null || !doc.exists) continue;
            final data = doc.data();
            if (data == null) continue;
            if (data['isPublished'] != true || data['moderationHidden'] == true) {
              continue;
            }
            stories.add(doc);
          }
        }

        if (stories.isEmpty) {
          final fallbackSnap = await FirebaseFirestore.instance
              .collection('stories')
              .where('isPublished', isEqualTo: true)
              .limit(5)
              .get();
          stories = fallbackSnap.docs;
        }

        _cachedStoriesByLang[language] = stories;
        _cachedStoriesAtByLang[language] = DateTime.now();
        return stories;
      } finally {
        _inFlightByLang.remove(language);
      }
    }();

    _inFlightByLang[language] = future;
    return future;
  }

  @override
  Widget build(BuildContext context) {
    final langAsync = ref.watch(contentLanguageProvider);
    final t = context.folio;

    return langAsync.when(
      data: (language) {
        if (_loadedLanguage != language || _storiesFuture == null) {
          _loadedLanguage = language;
          _storiesFuture = _loadFeaturedStories(language);
        }

        return SizedBox(
          height: 318,
          child: FutureBuilder<List<DocumentSnapshot>>(
            future: _storiesFuture,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                final l10n = AppLocalizations.of(context)!;
                return Center(
                  child: Text(
                    l10n.error(snapshot.error.toString()),
                    style: FolioTypography.body(color: t.statusDanger),
                  ),
                );
              }
              if (!snapshot.hasData) return const SizedBox.shrink();

              final stories = snapshot.data!;
              if (stories.isEmpty) return const SizedBox.shrink();

              return Column(
                children: [
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      onPageChanged: (int index) {
                        setState(() {
                          _virtualPage = index;
                          _currentPage = index % stories.length;
                        });
                      },
                      itemBuilder: (context, index) {
                        final realIndex = index % stories.length;
                        final story = stories[realIndex];
                        final l10n = AppLocalizations.of(context)!;

                        return AnimatedBuilder(
                          animation: _pageController,
                          builder: (context, child) {
                            double value = 1.0;
                            if (_pageController.position.haveDimensions) {
                              value = (_pageController.page! - index).abs();
                              value = (1 - (value * 0.08)).clamp(0.92, 1.0);
                            } else {
                              value = (index == _currentPage) ? 1.0 : 0.92;
                            }
                            return Transform.scale(scale: value, child: child);
                          },
                          child: _FolioHeroStageCard(
                            story: story,
                            indexNumber: realIndex + 1,
                            l10n: l10n,
                          ),
                        );
                      },
                    ),
                  ),
                  if (stories.length > 1)
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          stories.length.clamp(0, 10),
                          (i) {
                            final isSelected = i == _currentPage;
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 240),
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 3),
                              width: isSelected ? 24 : 7,
                              height: 4,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(2),
                                color: isSelected
                                    ? t.signalCoral
                                    : t.borderSubtle,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        );
      },
      loading: () => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Container(
          height: 268,
          decoration: BoxDecoration(
            color: t.surfaceCard,
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
            border: Border.all(
              color: t.borderSubtle,
              width: FolioMetrics.hairline,
            ),
          ),
        ),
      ),
      error: (e, s) => const SizedBox.shrink(),
    );
  }
}

class _FolioHeroStageCard extends StatelessWidget {
  final DocumentSnapshot story;
  final int indexNumber;
  final AppLocalizations l10n;

  const _FolioHeroStageCard({
    required this.story,
    required this.indexNumber,
    required this.l10n,
  });

  @override
  Widget build(BuildContext context) {
    final data = story.data() as Map<String, dynamic>;
    final coverUrl = (data['coverUrl'] ?? '').toString();
    final title = (data['title'] ?? '').toString();
    final author = (data['authorName'] ?? '').toString();
    final synopsis = (data['summary'] ?? data['synopsis'] ?? '').toString();
    final stats = data['stats'] as Map<String, dynamic>? ?? {};
    final views = (stats['views'] as num?)?.toInt() ?? 0;
    final chapters =
        (stats['chapters'] as num?)?.toInt() ?? (data['chapterCount'] as num?)?.toInt() ?? 0;
    final rating = (stats['rating'] as num?)?.toDouble() ??
        (data['rating'] as num?)?.toDouble() ??
        0.0;
    final hasAudio = data['hasAudio'] == true ||
        (data['podcast'] is Map && data['podcast']['isEnabled'] == true);
    final isInteractive = data['storyFormat'] == 'interactive';

    return RepaintBoundary(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 4),
        child: GestureDetector(
          onTap: () {
            HapticFeedback.selectionClick();
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (c) => StoryDetailScreen(
                  storyId: story.id,
                  storyTitle: title,
                  imageUrl: coverUrl,
                ),
              ),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFF101218),
              borderRadius: BorderRadius.circular(FolioMetrics.outerRadius + 2),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.14),
                width: 1.0,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.28),
                  blurRadius: 22,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(FolioMetrics.outerRadius + 2),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Cover-derived blurred ambient backdrop
                  if (coverUrl.isNotEmpty)
                    Positioned.fill(
                      child: Opacity(
                        opacity: 0.36,
                        child: ImageFiltered(
                          imageFilter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
                          child: CodexCachedImage(
                            imageUrl: coverUrl,
                            fit: BoxFit.cover,
                            memCacheWidth: 180,
                            memCacheHeight: 260,
                          ),
                        ),
                      ),
                    ),
                  // Deep cinematic obsidian gradient scrim
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            const Color(0xFF0E1016).withValues(alpha: 0.88),
                            const Color(0xFF151822).withValues(alpha: 0.82),
                            const Color(0xFF1E1315).withValues(alpha: 0.92),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // Content Stage
                  Padding(
                    padding: const EdgeInsets.all(15),
                    child: Row(
                      children: [
                        // 3D Shadowed Cover Bookplate
                        Hero(
                          tag: 'hero_premium_${story.id}',
                          child: Container(
                            width: 132,
                            height: double.infinity,
                            decoration: BoxDecoration(
                              color: const Color(0xFF1B1E26),
                              borderRadius:
                                  BorderRadius.circular(FolioMetrics.midRadius),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.22),
                                width: 1.0,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.55),
                                  blurRadius: 16,
                                  offset: const Offset(-4, 8),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius:
                                  BorderRadius.circular(FolioMetrics.midRadius),
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  CodexCachedImage(
                                    imageUrl: coverUrl,
                                    fit: BoxFit.cover,
                                    memCacheWidth: 320,
                                    memCacheHeight: 480,
                                    errorWidget: Container(
                                      color: const Color(0xFF1B1E26),
                                      child: const Icon(
                                        Icons.auto_stories_rounded,
                                        color: Color(0xFFFF623D),
                                        size: 30,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 8,
                                    left: 8,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 7,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.black.withValues(alpha: 0.78),
                                        borderRadius: BorderRadius.circular(6),
                                        border: Border.all(
                                          color: Colors.white.withValues(alpha: 0.22),
                                        ),
                                      ),
                                      child: Text(
                                        '#$indexNumber',
                                        style: FolioTypography.mono(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                  ),
                                  if (hasAudio || isInteractive)
                                    Positioned(
                                      bottom: 8,
                                      left: 8,
                                      child: Container(
                                        padding: const EdgeInsets.all(4.5),
                                        decoration: BoxDecoration(
                                          color: hasAudio
                                              ? const Color(0xFF0E4D64)
                                              : const Color(0xFF6D28D9),
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: Icon(
                                          hasAudio
                                              ? Icons.headphones_rounded
                                              : Icons.alt_route_rounded,
                                          color: Colors.white,
                                          size: 13,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 15),

                        // Editorial Typography, Metadata Pills & High-Contrast CTA
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  FolioMonoBadge(
                                    label: folioUpper(context, l10n.editorsChoice),
                                    icon: Icons.auto_awesome_rounded,
                                    backgroundColor: const Color(0xFFFF623D),
                                    textColor: Colors.white,
                                    borderColor: Colors.transparent,
                                    fontSize: 9,
                                  ),
                                  const SizedBox(height: 9),
                                  Text(
                                    title,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: FolioTypography.display(
                                      color: Colors.white,
                                      fontSize: 19,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: -0.45,
                                      height: 1.14,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    author.toUpperCase(),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: FolioTypography.mono(
                                      color: Colors.white.withValues(alpha: 0.72),
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 4,
                                    children: [
                                      if (chapters > 0)
                                        _heroMiniStat(
                                          Icons.menu_book_rounded,
                                          l10n.homeChaptersShort(chapters),
                                          const Color(0xFF3FA7B8),
                                        ),
                                      if (views > 0)
                                        _heroMiniStat(
                                          Icons.visibility_rounded,
                                          _formatCompact(views),
                                          Colors.white70,
                                        ),
                                      if (rating > 0)
                                        _heroMiniStat(
                                          Icons.star_rounded,
                                          rating.toStringAsFixed(1),
                                          const Color(0xFFFBBF24),
                                        ),
                                    ],
                                  ),
                                  if (synopsis.isNotEmpty) ...[
                                    const SizedBox(height: 7),
                                    Text(
                                      synopsis,
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                      style: FolioTypography.body(
                                        color: Colors.white.withValues(alpha: 0.76),
                                        fontSize: 11.5,
                                        height: 1.36,
                                      ),
                                    ),
                                  ],
                                ],
                              ),

                              // High-contrast Coral CTA
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 8.5,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFF623D),
                                  borderRadius: BorderRadius.circular(
                                    FolioMetrics.innerRadius + 3,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFFFF623D)
                                          .withValues(alpha: 0.35),
                                      blurRadius: 12,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      l10n.startReading,
                                      style: FolioTypography.display(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: -0.1,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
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
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _heroMiniStat(IconData icon, String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 11, color: color),
        const SizedBox(width: 3),
        Text(
          label,
          style: FolioTypography.mono(
            color: Colors.white.withValues(alpha: 0.85),
            fontSize: 9.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  String _formatCompact(int n) {
    if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return '$n';
  }
}
