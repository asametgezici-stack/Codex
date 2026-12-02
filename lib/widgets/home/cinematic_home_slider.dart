import 'dart:async';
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

  @override
  ConsumerState<CinematicHomeSlider> createState() =>
      _CinematicHomeSliderState();
}

class _CinematicHomeSliderState extends ConsumerState<CinematicHomeSlider> {
  final PageController _pageController = PageController(viewportFraction: 0.91);
  int _currentPage = 0;
  Timer? _timer;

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
        final int nextPage = _currentPage + 1;
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 900),
          curve: Curves.fastOutSlowIn,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final langAsync = ref.watch(contentLanguageProvider);
    final t = context.folio;

    return langAsync.when(
      data: (language) => SizedBox(
        height: 292,
        child: StreamBuilder<DocumentSnapshot>(
          stream: FirebaseFirestore.instance
              .collection('app_config')
              .doc('featured')
              .snapshots(),
          builder: (context, configSnapshot) {
            List<String> featuredIds = [];
            if (configSnapshot.hasData && configSnapshot.data!.exists) {
              final data =
                  configSnapshot.data!.data() as Map<String, dynamic>?;
              if (data != null) {
                if (data[language] is List &&
                    (data[language] as List).isNotEmpty) {
                  featuredIds = List<String>.from(data[language]);
                } else if (data['tr'] is List && (data['tr'] as List).isNotEmpty) {
                  featuredIds = List<String>.from(data['tr']);
                }
              }
            }

            final Stream<QuerySnapshot> storiesStream = featuredIds.isNotEmpty
                ? FirebaseFirestore.instance
                    .collection('stories')
                    .where(FieldPath.documentId, whereIn: featuredIds)
                    .snapshots()
                : FirebaseFirestore.instance
                    .collection('stories')
                    .where('isPublished', isEqualTo: true)
                    .limit(5)
                    .snapshots();

            return StreamBuilder<QuerySnapshot>(
              stream: storiesStream,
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

                var stories = snapshot.data!.docs;
                if (featuredIds.isNotEmpty) {
                  final storyMap = {for (var doc in stories) doc.id: doc};
                  stories = featuredIds
                      .map((id) => storyMap[id])
                      .where((doc) => doc != null)
                      .cast<QueryDocumentSnapshot>()
                      .toList();
                }
                if (stories.isEmpty) return const SizedBox.shrink();

                return Column(
                  children: [
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        onPageChanged: (int index) {
                          setState(() => _currentPage = index % stories.length);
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
            );
          },
        ),
      ),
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
  final QueryDocumentSnapshot story;
  final int indexNumber;
  final AppLocalizations l10n;

  const _FolioHeroStageCard({
    required this.story,
    required this.indexNumber,
    required this.l10n,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final data = story.data() as Map<String, dynamic>;
    final coverUrl = (data['coverUrl'] ?? '').toString();
    final title = (data['title'] ?? '').toString();
    final author = (data['authorName'] ?? '').toString();
    final synopsis = (data['summary'] ?? data['synopsis'] ?? '').toString();

    return RepaintBoundary(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 4),
        child: FolioBentoCard(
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
          backgroundColor: t.surfaceCard,
          borderColor: t.borderSubtle,
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              // Split stage Left: Crisp 6dp-edged Cover Book Frame
              Hero(
                tag: 'hero_premium_${story.id}',
                child: Container(
                  width: 126,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    color: t.surfaceElevated,
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    border: Border.all(
                      color: t.borderSubtle,
                      width: FolioMetrics.hairline,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        CodexCachedImage(
                          imageUrl: coverUrl,
                          fit: BoxFit.cover,
                          memCacheWidth: 320,
                          memCacheHeight: 480,
                          errorWidget: Container(
                            color: t.surfaceElevated,
                            child: Icon(
                              Icons.auto_stories_rounded,
                              color: t.inkMuted,
                              size: 30,
                            ),
                          ),
                        ),
                        Positioned(
                          top: 8,
                          left: 8,
                          child: FolioMonoBadge(
                            label: '#$indexNumber',
                            backgroundColor: t.contrastBlock,
                            textColor: t.contrastInk,
                            borderColor: Colors.transparent,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),

              // Split stage Right: Swiss Editorial Typography & Tactile CTA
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
                          icon: Icons.star_rounded,
                          backgroundColor:
                              t.signalCoral.withValues(alpha: 0.14),
                          textColor: t.signalCoral,
                          borderColor: t.signalCoral.withValues(alpha: 0.35),
                          fontSize: 9,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: FolioTypography.display(
                            color: t.inkPrimary,
                            fontSize: 19,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.5,
                            height: 1.15,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'BY ${author.toUpperCase()}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: FolioTypography.mono(
                            color: t.inkSecondary,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          synopsis,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: FolioTypography.body(
                            color: t.inkMuted,
                            fontSize: 12,
                            height: 1.38,
                          ),
                        ),
                      ],
                    ),

                    // High-contrast CTA block
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: t.signalCoral,
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.innerRadius + 2),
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
      ),
    );
  }
}
