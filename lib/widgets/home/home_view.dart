import 'dart:math' show Random;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/audio_player_provider.dart';
import '../../providers/home_provider.dart';
import '../../screens/discover_feed_screen.dart';
import '../../screens/narration_player_screen.dart';
import '../../screens/public_profile_screen.dart';
import '../../screens/reading_screen.dart';
import '../../screens/search_screen.dart';
import '../../screens/story_detail_screen.dart';
import '../../services/ad_helper.dart';
import '../../services/firestore_helper.dart';
import '../../services/hive_cache_service.dart';
import '../../services/podcast_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../utils/firestore_constants.dart';
import '../author_avatar.dart';
import '../banner_ad_widget.dart';
import '../common/codex_cached_image.dart';
import '../continue_reading_card.dart';
import '../mobile/folio_bento.dart';
import '../mobile/folio_buttons.dart';
import 'animated_cody_button.dart';
import 'cinematic_home_slider.dart';
import 'community_quote_card.dart';
import 'compact_story_list.dart';
import 'editorial_synopsis_shelf.dart';
import 'folio_dispatch_grid.dart';
import 'home_genre_chips_bar.dart';
import 'home_section.dart';
import 'interactive_duet_spotlight.dart';
import 'numbered_ranking_section.dart';
import 'reading_streak_card.dart';
import 'section_divider.dart';
import 'staggered_duo_section.dart';

class HomeView extends ConsumerStatefulWidget {
  const HomeView({super.key});

  static _HomeViewState? _instance;

  static void scrollToTop() {
    _instance?._scrollToTop();
  }

  @override
  ConsumerState<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends ConsumerState<HomeView> {
  String _selectedCategory = 'all';
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<bool> _showScrollToTop = ValueNotifier<bool>(false);
  final GlobalKey _trendingSectionKey = GlobalKey();

  String get currentUserId => FirebaseAuth.instance.currentUser?.uid ?? '';

  @override
  void initState() {
    super.initState();
    HomeView._instance = this;
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    if (HomeView._instance == this) {
      HomeView._instance = null;
    }
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _showScrollToTop.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.hasClients) {
      final shouldShow = _scrollController.offset > 600;
      if (shouldShow != _showScrollToTop.value) {
        _showScrollToTop.value = shouldShow;
      }
    }
  }

  void _scrollToTop() {
    HapticFeedback.lightImpact();
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 580),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void _scrollToTrending() {
    HapticFeedback.lightImpact();
    final keyContext = _trendingSectionKey.currentContext;
    if (keyContext != null) {
      Scrollable.ensureVisible(
        keyContext,
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeInOutCubic,
        alignment: 0.0,
      );
    } else if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent * 0.35,
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  double _calculateDynamicWidth(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth >= 1000) return screenWidth * 0.18;
    if (screenWidth >= 600) return screenWidth * 0.25;
    return (screenWidth * 0.34).clamp(136.0, 220.0);
  }

  Future<List<Map<String, dynamic>>> _firstNonEmpty(
    Future<List<Map<String, dynamic>>> primary,
    Future<List<Map<String, dynamic>>> fallback,
  ) async {
    final result = await primary;
    return result.isNotEmpty ? result : await fallback;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final Color headerColor = t.inkPrimary;
    final dynamicWidth = _calculateDynamicWidth(context);

    final smartRecsFuture = ref.watch(smartRecommendationsProvider.future);
    final popularStoriesFuture = ref.watch(popularStoriesProvider.future);
    final freshAuthorsFuture = ref.watch(freshAuthorsStoriesProvider.future);
    final hiddenGemsFuture = ref.watch(waitingToBeDiscoveredProvider.future);
    final storiesOfTheDayFuture = _firstNonEmpty(
      ref.watch(storiesOfTheDayProvider.future),
      ref.watch(editorsChoiceProvider.future),
    );
    final completedStoriesFuture = _firstNonEmpty(
      ref.watch(completedStoriesProvider.future),
      ref.watch(originalStoriesProvider.future),
    );

    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('app_config')
          .doc('home_sections')
          .snapshots(),
      builder: (context, sectionsSnap) {
        final sectionsMap = sectionsSnap.data?.data() as Map<String, dynamic>?;
        bool isSecVisible(String key) =>
            sectionsMap == null ? true : ((sectionsMap[key] as bool?) ?? true);

        return Stack(
          children: [
            RefreshIndicator(
              color: t.signalCoral,
              backgroundColor: t.surfaceCard,
              onRefresh: () async {
                await HiveCacheService.deleteByPrefix(HiveCacheService.keyHome);
                FirestoreHelper.requestNextServerRefresh();
                ref.invalidate(popularStoriesProvider);
                ref.invalidate(writersOfTheDayProvider);
                ref.invalidate(smartRecommendationsProvider);
                ref.invalidate(waitingToBeDiscoveredProvider);
                ref.invalidate(freshAuthorsStoriesProvider);
                ref.invalidate(storiesOfTheDayProvider);
                ref.invalidate(editorsChoiceProvider);
                ref.invalidate(completedStoriesProvider);
                ref.invalidate(originalStoriesProvider);
              },
              child: CustomScrollView(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  // Top Kinetic Bar clearance
                  SliverToBoxAdapter(
                    child: SizedBox(
                      height: MediaQuery.of(context).padding.top + 72,
                    ),
                  ),

                  // ─── Module 1: Neo-Swiss Command Filter Bar ───
                  if (isSecVisible('genre_chips')) ...[
                    SliverToBoxAdapter(
                      child: HomeGenreChipsBar(
                        selectedCategory: _selectedCategory,
                        onCategorySelected: (cat) {
                          setState(() => _selectedCategory = cat);
                          if (cat == 'trending') {
                            _scrollToTrending();
                          } else if (cat.startsWith('format:')) {
                            final isTr = l10n.localeName == 'tr';
                            final title = switch (cat) {
                              'format:audio' => l10n.audioStory,
                              'format:interactive' => l10n.formatInteractive,
                              _ => isTr ? 'Roman & Metin' : 'Fiction & Text',
                            };
                            if (!context.mounted) return;
      Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (c) => SearchScreen(
                                  initialQuery: cat,
                                  initialFilterTitle: title,
                                ),
                              ),
                            );
                          } else if (cat != 'all') {
                            if (!context.mounted) return;
      Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (c) => SearchScreen(
                                  initialCategory: cat,
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ),
                    const SliverToBoxAdapter(child: SizedBox(height: 14)),
                  ],

                  // ─── Module 2: Continue Reading + Writers of the Day ───
                  if (isSecVisible('continue_reading')) ...[
                    SliverToBoxAdapter(
                      child: _buildContinueReadingSection(
                        context,
                        ref,
                        headerColor,
                        l10n,
                      ),
                    ),
                    const SliverToBoxAdapter(child: SizedBox(height: 8)),
                  ],
                  if (isSecVisible('writers_of_the_day')) ...[
                    SliverToBoxAdapter(
                      child: _buildWritersSection(
                        context,
                        ref,
                        headerColor,
                        l10n,
                      ),
                    ),
                    const SliverToBoxAdapter(child: SizedBox(height: 14)),
                  ],

                  // ─── Module 3: Split-Stage Editorial Hero Carousel ───
                  if (isSecVisible('hero_slider')) ...[
                    const SliverToBoxAdapter(child: CinematicHomeSlider()),
                    const SliverToBoxAdapter(child: SizedBox(height: 14)),
                  ],

                  // ─── Cody's High-Contrast Entrance + Interactive/Duet Lab + Quote ───
                  if (isSecVisible('cody_button')) ...[
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: AnimatedCodyButton(
                          title: l10n.codyTitle,
                          subtitle: l10n.codySubtitle,
                          onTap: () {
                            if (!context.mounted) return;
      Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const DiscoverFeedScreen(),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    const SliverToBoxAdapter(child: SizedBox(height: 14)),
                  ],

                  if (isSecVisible('interactive_duet')) ...[
                    const SliverToBoxAdapter(
                      child: InteractiveDuetSpotlight(),
                    ),
                    const SliverToBoxAdapter(child: SizedBox(height: 10)),
                  ],
                  if (isSecVisible('daily_quote')) ...[
                    const SliverToBoxAdapter(child: CommunityQuoteCard()),
                    const SliverToBoxAdapter(
                      child: SectionDivider(
                        style: SectionDividerStyle.gradientLine,
                        verticalPadding: 14,
                      ),
                    ),
                  ],

                  // ─── Module 5: Top 10 Ranked Trend List ───
                  if (isSecVisible('numbered_ranking')) ...[
                    SliverToBoxAdapter(
                      key: _trendingSectionKey,
                      child: NumberedRankingSection(
                        title: l10n.popularTrend,
                        future: popularStoriesFuture,
                        headerColor: headerColor,
                        onLongPress: _showStorySummaryPopup,
                      ),
                    ),
                    const SliverToBoxAdapter(
                      child: SectionDivider(
                        style: SectionDividerStyle.dottedLine,
                        verticalPadding: 14,
                      ),
                    ),
                  ],

                  // ─── Natural Breathing Pause: Zero-Layout-Shift Bento Ad Slot 1 ───
                  if (isSecVisible('banner_ad_1')) ...[
                    SliverToBoxAdapter(
                      child: BannerAdWidget(
                        key: const ValueKey('home_banner_ad_1'),
                        adUnitId: AdHelper.readingScreenBannerId,
                        isAdaptive: true,
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                      ),
                    ),
                    const SliverToBoxAdapter(child: SizedBox(height: 16)),
                  ],

                  // ─── Module 6: Codex Picks + Editorial Dossier + Bento + Streak + Ad 2 + Dual-Deck + Fresh ───
                  if (isSecVisible('codex_picks')) ...[
                    SliverToBoxAdapter(
                      child: HomeSection(
                        title: l10n.codexPicks,
                        future: smartRecsFuture,
                        headerColor: headerColor,
                        dynamicWidth: dynamicWidth,
                        onLongPress: _showStorySummaryPopup,
                      ),
                    ),
                    const SliverToBoxAdapter(child: SizedBox(height: 18)),
                  ],

                  if (isSecVisible('stories_of_the_day')) ...[
                    SliverToBoxAdapter(
                      child: EditorialSynopsisShelf(
                        title: l10n.storiesOfTheDay
                            .replaceAll('📅', '')
                            .trim(),
                        future: storiesOfTheDayFuture,
                        accentColor: t.petrolTeal,
                        onLongPress: _showStorySummaryPopup,
                        onSeeAll: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => SearchScreen(
                              initialQuery: 'collection:editors_choice',
                              initialFilterTitle: l10n.storiesOfTheDay
                                  .replaceAll('📅', '')
                                  .trim(),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SliverToBoxAdapter(child: SizedBox(height: 18)),
                  ],

                  if (isSecVisible('staggered_duo')) ...[
                    SliverToBoxAdapter(
                      child: StaggeredDuoSection(
                        title: l10n.waitingToBeDiscovered,
                        future: hiddenGemsFuture,
                        headerColor: headerColor,
                        onLongPress: _showStorySummaryPopup,
                      ),
                    ),
                    const SliverToBoxAdapter(child: SizedBox(height: 14)),
                  ],

                  if (isSecVisible('reading_streak')) ...[
                    const SliverToBoxAdapter(child: ReadingStreakCard()),
                    const SliverToBoxAdapter(child: SizedBox(height: 14)),
                  ],

                  if (isSecVisible('banner_ad_2')) ...[
                    SliverToBoxAdapter(
                      child: BannerAdWidget(
                        key: const ValueKey('home_banner_ad_2'),
                        adUnitId: AdHelper.bannerAdUnitId,
                        isAdaptive: true,
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                      ),
                    ),
                    const SliverToBoxAdapter(child: SizedBox(height: 18)),
                  ],

                  if (isSecVisible('completed_stories')) ...[
                    SliverToBoxAdapter(
                      child: FolioDispatchGrid(
                        title: l10n.completedStoriesSection
                            .replaceAll('✅', '')
                            .trim(),
                        future: completedStoriesFuture,
                        accentColor: t.statusSuccess,
                        onLongPress: _showStorySummaryPopup,
                      ),
                    ),
                    const SliverToBoxAdapter(child: SizedBox(height: 18)),
                  ],

                  if (isSecVisible('fresh_authors')) ...[
                    SliverToBoxAdapter(
                      child: CompactStoryList(
                        title: l10n.freshAuthors,
                        titleIcon: Icons.person_add_rounded,
                        titleIconColor: t.signalCoral,
                        future: freshAuthorsFuture,
                        headerColor: headerColor,
                      ),
                    ),
                  ],

                  const SliverToBoxAdapter(child: SizedBox(height: 112)),
                ],
              ),
            ),

            // Tactile Scroll-to-Top Action Button
            Positioned(
              bottom: 88 + MediaQuery.of(context).padding.bottom,
              right: 18,
              child: ValueListenableBuilder<bool>(
                valueListenable: _showScrollToTop,
                builder: (context, isVisible, _) {
                  return IgnorePointer(
                    ignoring: !isVisible,
                    child: AnimatedScale(
                      scale: isVisible ? 1.0 : 0.0,
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutBack,
                      child: AnimatedOpacity(
                        opacity: isVisible ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 180),
                        child: FolioIconButton(
                          icon: Icons.arrow_upward_rounded,
                          backgroundColor: t.contrastBlock,
                          iconColor: t.contrastInk,
                          borderColor: t.signalCoral,
                          size: 46,
                          borderRadius: 14,
                          onPressed: _scrollToTop,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildWritersSection(
    BuildContext context,
    WidgetRef ref,
    Color headerColor,
    AppLocalizations l10n,
  ) {
    final t = context.folio;
    final writersAsync = ref.watch(writersOfTheDayProvider);

    return writersAsync.when(
      data: (snapshot) {
        if (snapshot.docs.isEmpty) return const SizedBox.shrink();

        final now = DateTime.now();
        final daySeed = now.year * 10000 + now.month * 100 + now.day;
        final List<DocumentSnapshot> allWriters = snapshot.docs.where((doc) {
          final d = doc.data() as Map<String, dynamic>? ?? {};
          if (d['isDeleted'] == true || d['deleted'] == true) return false;
          final name = (d['name'] as String?)?.trim() ?? '';
          if (name.isEmpty ||
              name.startsWith('User_') ||
              name.startsWith('user_') ||
              name.toLowerCase() == 'user' ||
              name == 'Okur') {
            return false;
          }
          return true;
        }).toList()
          ..shuffle(Random(daySeed));

        if (allWriters.isEmpty) return const SizedBox.shrink();
        final writers = allWriters.take(12).toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FolioSectionHeader(
              title: l10n.writersOfTheDay,
              accentColor: t.signalCoral,
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 112,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                physics: const BouncingScrollPhysics(),
                itemCount: writers.length,
                itemBuilder: (context, index) {
                  final userData =
                      writers[index].data() as Map<String, dynamic>;
                  final name =
                      (userData['name'] ?? userData['username'] ?? '').toString();

                  return Container(
                    width: 96,
                    margin: const EdgeInsets.only(right: 10),
                    child: FolioBentoCard(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 10,
                      ),
                      borderRadius: FolioMetrics.midRadius,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (c) =>
                              PublicProfileScreen(userId: writers[index].id),
                        ),
                      ),
                      child: Center(
                        child: AuthorAvatar(
                          name: name,
                          imageUrl: (userData['profilePic'] ?? '').toString(),
                          radius: 26.0,
                          showName: true,
                          isOnline: userData['isOnline'] == true,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
      loading: () => const SizedBox(height: 112),
      error: (e, s) => const SizedBox.shrink(),
    );
  }

  Widget _buildContinueReadingSection(
    BuildContext context,
    WidgetRef ref,
    Color headerColor,
    AppLocalizations l10n,
  ) {
    if (currentUserId.isEmpty) return const SizedBox.shrink();
    final t = context.folio;

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .collection('library')
          .orderBy('lastReadAt', descending: true)
          .limit(10)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: FolioBentoCard(
              onTap: _scrollToTrending,
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: t.signalCoral.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(
                        FolioMetrics.innerRadius + 2,
                      ),
                    ),
                    child: Icon(
                      Icons.auto_stories_rounded,
                      color: t.signalCoral,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.startReading,
                          style: FolioTypography.display(
                            color: t.inkPrimary,
                            fontSize: 14,
                            letterSpacing: -0.25,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.waitingToBeDiscovered,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: FolioTypography.body(
                            color: t.inkSecondary,
                            fontSize: 11.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 16,
                    color: t.signalCoral,
                  ),
                ],
              ),
            ),
          );
        }

        final libraryDocs = snapshot.data!.docs;
        final List<String> storyIds = libraryDocs
            .map((doc) =>
                (doc.data() as Map<String, dynamic>)['storyId'] as String? ??
                doc.id)
            .toList();

        return FutureBuilder<QuerySnapshot>(
          future: FirebaseFirestore.instance
              .collection('stories')
              .where(FieldPath.documentId, whereIn: storyIds)
              .get(const GetOptions(source: Source.serverAndCache)),
          builder: (context, storiesSnap) {
            if (!storiesSnap.hasData) {
              return const SizedBox(height: 122);
            }

            final storyMap = {
              for (var doc in storiesSnap.data!.docs)
                doc.id: doc.data() as Map<String, dynamic>
            };

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FolioSectionHeader(
                  title: l10n.continueReading,
                  accentColor: t.signalCoral,
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 132,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    physics: const BouncingScrollPhysics(),
                    itemCount: libraryDocs.length,
                    itemBuilder: (context, index) {
                      final libData =
                          libraryDocs[index].data() as Map<String, dynamic>;
                      final storyId = libData['storyId'] ?? libraryDocs[index].id;
                      final storyData = storyMap[storyId];
                      if (storyData == null) return const SizedBox.shrink();

                      final stats =
                          storyData['stats'] as Map<String, dynamic>? ?? {};
                      final int totalChapters =
                          stats['chapters'] ?? storyData['chapterCount'] ?? 1;
                      final int lastIndex = libData['lastChapterIndex'] ?? 0;
                      final double progress = (totalChapters > 0)
                          ? (lastIndex + 1) / totalChapters
                          : 0.1;
                      final bool isAudio = libData['isAudioLast'] ?? false;
                      final bool isInteractive =
                          storyData['storyFormat'] == 'interactive';

                      return GestureDetector(
                        onTap: () => _handleContinueReading(
                          context,
                          ref,
                          storyId,
                          libData['lastChapterId'],
                          isAudio,
                          libData,
                        ),
                        child: ContinueReadingCard(
                          title: storyData['title'] ?? libData['title'] ?? '',
                          chapterName:
                              libData['lastChapterTitle'] ?? l10n.whereYouLeftOff,
                          coverUrl: storyData['coverUrl'] ??
                              libData['coverUrl'] ??
                              FirestoreConstants.placeholderImage,
                          progress: progress,
                          isAudio: isAudio,
                          isInteractive: isInteractive,
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showStorySummaryPopup(
    BuildContext context,
    String storyId,
    Map<String, dynamic> data,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final title = (data['title'] ?? l10n.untitled).toString();
    final author = (data['realAuthorName'] ?? data['authorName'] ?? '').toString();
    final coverUrl = data['coverUrl'] as String? ?? '';
    final summary =
        data['summary'] as String? ?? data['synopsis'] as String? ?? l10n.noSummary;
    final stats = data['stats'] as Map<String, dynamic>? ?? {};
    final viewCount = stats['views'] ?? 0;
    final likeCount = stats['likes'] ?? 0;
    final chapterCount = data['chapterCount'] ?? data['totalChapters'] ?? 0;

    HapticFeedback.mediumImpact();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => Container(
        margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        padding: EdgeInsets.only(
          left: 18,
          right: 18,
          top: 12,
          bottom: MediaQuery.of(ctx).padding.bottom + 16,
        ),
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          border: Border.all(
            color: t.borderSubtle,
            width: FolioMetrics.hairline,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 34,
                height: 4,
                decoration: BoxDecoration(
                  color: t.borderSubtle,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  child: CodexCachedImage(
                    imageUrl: coverUrl,
                    width: 88,
                    height: 126,
                    memCacheWidth: 220,
                    memCacheHeight: 320,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.display(
                          color: t.inkPrimary,
                          fontSize: 18,
                          letterSpacing: -0.4,
                        ),
                      ),
                      if (author.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          author.toUpperCase(),
                          style: FolioTypography.mono(
                            color: t.signalCoral,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          FolioMonoBadge(
                            icon: Icons.visibility_outlined,
                            label: '$viewCount',
                          ),
                          FolioMonoBadge(
                            icon: Icons.star_rounded,
                            label: '$likeCount',
                            textColor: t.signalCoral,
                          ),
                          if (chapterCount > 0)
                            FolioMonoBadge(
                              icon: Icons.menu_book_rounded,
                              label: '$chapterCount ${l10n.chapter}',
                              textColor: t.petrolTeal,
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              constraints: const BoxConstraints(maxHeight: 120),
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: t.surfaceElevated,
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                border: Border.all(
                  color: t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
              child: SingleChildScrollView(
                child: Text(
                  summary,
                  style: FolioTypography.body(
                    color: t.inkSecondary,
                    fontSize: 13,
                    height: 1.45,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            FolioTactileButton(
              label: l10n.startReading,
              leadingIcon: Icons.auto_stories_rounded,
              trailingArrow: true,
              expanded: true,
              onPressed: () {
                Navigator.pop(ctx);
                if (!context.mounted) return;
      Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => StoryDetailScreen(
                      storyTitle: title,
                      imageUrl: coverUrl,
                      storyId: storyId,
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

  Future<void> _handleContinueReading(
    BuildContext context,
    WidgetRef ref,
    String storyId,
    String? chapterId,
    bool isAudio,
    Map<String, dynamic> libData,
  ) async {
    if (chapterId == null) return;
    final t = context.folio;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (c) => Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(t.signalCoral),
        ),
      ),
    );

    try {
      final storyDoc = await FirebaseFirestore.instance
          .collection('stories')
          .doc(storyId)
          .get();
      final chaptersSnap = await FirebaseFirestore.instance
          .collection('stories')
          .doc(storyId)
          .collection('chapters')
          .orderBy('publishedDate')
          .get();

      if (!context.mounted) return;
      Navigator.pop(context);

      if (!storyDoc.exists || chaptersSnap.docs.isEmpty) return;

      final storyData = storyDoc.data() as Map<String, dynamic>;
      final index = chaptersSnap.docs.indexWhere((d) => d.id == chapterId);
      final chapterDoc =
          index != -1 ? chaptersSnap.docs[index] : chaptersSnap.docs.first;
      final cData = chapterDoc.data();

      if (isAudio) {
        final narrationSnap = await chapterDoc.reference
            .collection('narrations')
            .where('status', isEqualTo: 'approved')
            .orderBy('isOfficial', descending: true)
            .limit(1)
            .get();

        if (narrationSnap.docs.isNotEmpty) {
          final narration = Narration.fromFirestore(narrationSnap.docs.first);
          final initialMs = libData['lastAudioPositionMs'] ?? 0;

          await ref.read(globalAudioPlayerProvider.notifier).play(
                narration: narration,
                storyId: storyId,
                chapterId: chapterId,
                authorId: storyData['authorId'] ?? '',
                chapterContent: cData['content'] ?? '',
                storyTitle: storyData['title'] ?? '',
                chapterTitle: cData['title'] ?? '',
                coverUrl: storyData['coverUrl'] ?? '',
                authorName: storyData['authorName'] ?? '',
                initialPosition: Duration(milliseconds: initialMs),
              );

          if (!context.mounted) return;

          if (!context.mounted) return;
      Navigator.push(
            context,
            PageRouteBuilder(
              opaque: false,
              barrierColor: Colors.transparent,
              pageBuilder: (c, a1, a2) => NarrationPlayerScreen(
                narration: narration,
                storyId: storyId,
                chapterId: chapterId,
                chapterContent: cData['content'] ?? '',
                storyTitle: storyData['title'] ?? '',
                chapterTitle: cData['title'] ?? '',
                coverUrl: storyData['coverUrl'] ?? '',
                authorId: storyData['authorId'] ?? '',
                authorName: storyData['authorName'] ?? '',
              ),
              transitionsBuilder: (c, a1, a2, child) => SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 1),
                  end: Offset.zero,
                ).animate(a1),
                child: child,
              ),
            ),
          );
          return;
        }
      }

      if (!context.mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ReadingScreen(
            storyTitle: storyData['title'] ?? '',
            chapterTitle:
                cData['title'] ?? AppLocalizations.of(context)!.chapter,
            chapterContent: cData['content'] ?? '',
            storyId: storyId,
            chapterId: chapterDoc.id,
            imageUrl: storyData['coverUrl'] ?? '',
            authorId: storyData['authorId'] ?? '',
            authorName: storyData['authorName'] ?? '',
            chapterIndex: index != -1 ? index : 0,
            authorNoteAudioUrl: cData['authorNoteAudioUrl'],
          ),
        ),
      );
    } catch (e) {
      if (context.mounted) Navigator.pop(context);
      debugPrint('Error continue reading: $e');
    }
  }
}
