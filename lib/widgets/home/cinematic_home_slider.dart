import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../screens/story_detail_screen.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../providers/home_provider.dart';

class CinematicHomeSlider extends ConsumerStatefulWidget {
  const CinematicHomeSlider({super.key});

  @override
  ConsumerState<CinematicHomeSlider> createState() => _CinematicHomeSliderState();
}

class _CinematicHomeSliderState extends ConsumerState<CinematicHomeSlider> {
  final PageController _pageController = PageController(viewportFraction: 0.88);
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
        int nextPage = _currentPage + 1;
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 1000),
          curve: Curves.fastOutSlowIn,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final langAsync = ref.watch(contentLanguageProvider);

    return langAsync.when(
      data: (language) => SizedBox(
        height: 340,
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

            Stream<QuerySnapshot> storiesStream;
            if (featuredIds.isNotEmpty) {
              storiesStream = FirebaseFirestore.instance
                  .collection('stories')
                  .where(FieldPath.documentId, whereIn: featuredIds)
                  .snapshots();
            } else {
              storiesStream = FirebaseFirestore.instance
                  .collection('stories')
                  .where('isPublished', isEqualTo: true)
                  .limit(5)
                  .snapshots();
            }

            return StreamBuilder<QuerySnapshot>(
              stream: storiesStream,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  final l10n = AppLocalizations.of(context)!;
                  debugPrint("🔴 CinematicSlider Error: ${snapshot.error}");
                  return Center(
                    child: Text(
                      l10n.hataSnapshoterror,
                      style: const TextStyle(color: Colors.redAccent),
                    ),
                  );
                }
                if (!snapshot.hasData) return const SizedBox();

                var stories = snapshot.data!.docs;

                if (featuredIds.isNotEmpty) {
                  final storyMap = {for (var doc in stories) doc.id: doc};
                  stories = featuredIds
                      .map((id) => storyMap[id])
                      .where((doc) => doc != null)
                      .cast<QueryDocumentSnapshot>()
                      .toList();
                }

                if (stories.isEmpty) return const SizedBox();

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
                                value = (1 - (value * 0.15)).clamp(0.85, 1.0);
                              } else {
                                value = (index == _currentPage) ? 1.0 : 0.85;
                              }

                              return Center(
                                child: Transform.scale(
                                  scale: value,
                                  child: child,
                                ),
                              );
                            },
                            child: _PremiumHeroSlideItem(
                              story: story,
                              l10n: l10n,
                            ),
                          );
                        },
                      ),
                    ),
                    // Dot indicators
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
                                duration: const Duration(milliseconds: 300),
                                margin: const EdgeInsets.symmetric(horizontal: 3),
                                width: isSelected ? 22 : 6,
                                height: 4,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4),
                                  color: isSelected
                                      ? const Color(0xFFFF9800)
                                      : Colors.white.withValues(alpha: 0.25),
                                  boxShadow: isSelected
                                      ? [
                                          BoxShadow(
                                            color: const Color(0xFFFF9800).withValues(alpha: 0.45),
                                            blurRadius: 6,
                                            spreadRadius: 1,
                                          )
                                        ]
                                      : null,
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
      loading: () => const SizedBox(
        height: 340,
        child: Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFFF9800)),
          ),
        ),
      ),
      error: (e, s) => const SizedBox(),
    );
  }
}

class _PremiumHeroSlideItem extends StatelessWidget {
  final QueryDocumentSnapshot story;
  final AppLocalizations l10n;

  const _PremiumHeroSlideItem({required this.story, required this.l10n});

  @override
  Widget build(BuildContext context) {
    final data = story.data() as Map<String, dynamic>;
    final coverUrl = data['coverUrl'] ?? '';
    final title = data['title'] ?? '';
    final author = data['authorName'] ?? '';
    final synopsis = data['summary'] ?? data['synopsis'] ?? '';

    return RepaintBoundary(
      child: GestureDetector(
        onTap: () {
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
          margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.12),
              width: 1.0,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.4),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // 1. Blurred Background
                CachedNetworkImage(
                  imageUrl: coverUrl,
                  fit: BoxFit.cover,
                  errorWidget: (context, url, error) => Container(
                    color: const Color(0xFF14141E),
                  ),
                ),
                BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.black.withValues(alpha: 0.72),
                          Colors.black.withValues(alpha: 0.88),
                        ],
                      ),
                    ),
                  ),
                ),

                // 2. Content Row
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  child: Row(
                    children: [
                      // Book Cover with Ambient Border & Shadow
                      Hero(
                        tag: 'hero_premium_${story.id}',
                        child: Container(
                          width: 120,
                          height: 180,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.18),
                              width: 1.0,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.6),
                                blurRadius: 16,
                                offset: const Offset(4, 6),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: CachedNetworkImage(
                              imageUrl: coverUrl,
                              fit: BoxFit.cover,
                              errorWidget: (context, url, error) => Container(
                                color: const Color(0xFF1E1E2C),
                                child: const Icon(
                                  Icons.auto_stories,
                                  color: Colors.white38,
                                  size: 32,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),

                      // Text Info & Action
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Pill Tag
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Color(0xFFFF9800), Color(0xFFFF5722)],
                                ),
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFFFF9800).withValues(alpha: 0.35),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.star_rounded,
                                    color: Colors.white,
                                    size: 13,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    l10n.editorsChoice.toUpperCase(),
                                    style: GoogleFonts.outfit(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 9.5,
                                      letterSpacing: 1.1,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 10),

                            Text(
                              title,
                              style: GoogleFonts.cinzel(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withValues(alpha: 0.8),
                                    blurRadius: 6,
                                  ),
                                ],
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 5),

                            Text(
                              "by $author",
                              style: GoogleFonts.outfit(
                                color: Colors.white.withValues(alpha: 0.75),
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 8),

                            Text(
                              synopsis,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.outfit(
                                color: Colors.white.withValues(alpha: 0.6),
                                fontSize: 11.5,
                                height: 1.35,
                              ),
                            ),
                            const SizedBox(height: 14),

                            // CTA Button
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 9,
                              ),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Color(0xFFFF9800), Color(0xFFFF6D00)],
                                ),
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFFFF9800).withValues(alpha: 0.4),
                                    blurRadius: 10,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.auto_stories_rounded,
                                    color: Colors.white,
                                    size: 15,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    l10n.startReading,
                                    style: GoogleFonts.outfit(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.3,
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
