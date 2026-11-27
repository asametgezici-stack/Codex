import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../../../providers/home_provider.dart';
import '../../../../screens/story_detail_screen.dart';

class WebHeroSlider extends ConsumerStatefulWidget {
  const WebHeroSlider({super.key});

  @override
  ConsumerState<WebHeroSlider> createState() => _WebHeroSliderState();
}

class _WebHeroSliderState extends ConsumerState<WebHeroSlider> {
  final PageController _pageController = PageController(viewportFraction: 0.85);
  int _currentPage = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 8), (timer) {
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          (_currentPage + 1),
          duration: const Duration(milliseconds: 1000),
          curve: Curves.fastOutSlowIn,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final langAsync = ref.watch(contentLanguageProvider);

    return langAsync.when(
      data: (language) => StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('app_config')
            .doc('featured')
            .snapshots(),
        builder: (context, configSnapshot) {
          if (!configSnapshot.hasData || !configSnapshot.data!.exists)
            return const SizedBox(height: 500);

          final data =
              configSnapshot.data!.data() as Map<String, dynamic>? ?? {};
          List<String> storyIds = [];
          if (data[language] is List && (data[language] as List).isNotEmpty) {
            storyIds = List<String>.from(data[language]);
          } else if (data['tr'] is List && (data['tr'] as List).isNotEmpty) {
            storyIds = List<String>.from(data['tr']);
          }

          if (storyIds.isEmpty) return const SizedBox(height: 500);

          return StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('stories')
                .where(FieldPath.documentId, whereIn: storyIds)
                .snapshots(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const SizedBox(height: 500);

              var stories = snapshot.data!.docs;
              final storyMap = {for (var doc in stories) doc.id: doc};
              final orderedStories = storyIds
                  .map((id) => storyMap[id])
                  .where((doc) => doc != null)
                  .cast<QueryDocumentSnapshot>()
                  .toList();

              if (orderedStories.isEmpty) return const SizedBox(height: 500);

              return SizedBox(
                height: 550,
                child: Column(
                  children: [
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        onPageChanged: (index) => setState(
                            () => _currentPage = index % orderedStories.length),
                        itemBuilder: (context, index) {
                          final l10n = AppLocalizations.of(context)!;
                          final story =
                              orderedStories[index % orderedStories.length];
                          return AnimatedBuilder(
                            animation: _pageController,
                            builder: (context, child) {
                              final l10n = AppLocalizations.of(context)!;
                              double value = 1.0;
                              if (_pageController.position.haveDimensions) {
                                value = (_pageController.page! - index).abs();
                                value = (1 - (value * 0.2)).clamp(0.8, 1.0);
                              } else {
                                value = (index == _currentPage) ? 1.0 : 0.8;
                              }
                              return Center(
                                child: Transform.scale(
                                  scale: value,
                                  child: child,
                                ),
                              );
                            },
                            child: _HeroSlideItem(story: story, l10n: l10n),
                          );
                        },
                      ),
                    ),
                    // Indicators
                    Padding(
                      padding: const EdgeInsets.only(top: 20, bottom: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(orderedStories.length, (index) {
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: _currentPage == index ? 24 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: _currentPage == index
                                  ? Colors.orange
                                  : Colors.grey.withValues(alpha: 0.3),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
      loading: () => const SizedBox(
          height: 500, child: Center(child: CircularProgressIndicator())),
      error: (_, __) => const SizedBox(height: 500),
    );
  }
}

class _HeroSlideItem extends StatelessWidget {
  final QueryDocumentSnapshot story;
  final AppLocalizations l10n;

  const _HeroSlideItem({required this.story, required this.l10n});

  @override
  Widget build(BuildContext context) {
    final data = story.data() as Map<String, dynamic>;
    final rawCover = data['coverUrl'] as String?;
    final coverUrl = (rawCover != null && rawCover.isNotEmpty && rawCover.startsWith('http'))
        ? rawCover
        : 'https://picsum.photos/800/400';
    final title = data['title'] ?? '';
    final author = data['authorName'] ?? '';
    final synopsis = data['synopsis'] ?? '';

    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (c) => StoryDetailScreen(
                      storyId: story.id,
                      storyTitle: title,
                      imageUrl: coverUrl,
                    )));
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // 1. Background
              Image.network(
                coverUrl,
                fit: BoxFit.cover,
                alignment: Alignment.center,
                errorBuilder: (context, error, stackTrace) =>
                    Container(color: Colors.grey[900]),
              ),
              Container(
                color: Colors.black.withValues(alpha: 0.75),
              ),

              // 2. Content: Book and Info
              Padding(
                padding: const EdgeInsets.all(40),
                child: Row(
                  children: [
                    // Book Cover (Small format)
                    const SizedBox(width: 20),
                    Container(
                      width: 200,
                      height: 300,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.6),
                            blurRadius: 15,
                            offset: const Offset(8, 8),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          coverUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(color: Colors.grey[800]),
                        ),
                      ),
                    ),
                    const SizedBox(width: 50),
                    // Text Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.orange,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.star,
                                    color: Colors.white, size: 16),
                                const SizedBox(width: 6),
                                Text(
                                  l10n.editorsChoice.toUpperCase(),
                                  style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                    letterSpacing: 1.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 25),
                          Text(
                            title,
                            style: GoogleFonts.cinzel(
                              color: Colors.white,
                              fontSize: 42,
                              fontWeight: FontWeight.bold,
                              shadows: [
                                const Shadow(
                                    color: Colors.black, blurRadius: 10)
                              ],
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "by $author",
                            style: GoogleFonts.outfit(
                              color: Colors.white70,
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 25),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 600),
                            child: Text(
                              synopsis,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.outfit(
                                color: Colors.white60,
                                fontSize: 16,
                                height: 1.6,
                              ),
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
    );
  }
}
