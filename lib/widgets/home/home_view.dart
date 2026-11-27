import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../banner_ad_widget.dart';
import '../../services/ad_helper.dart';
import '../../providers/home_provider.dart';
import '../../screens/story_detail_screen.dart';
import '../../screens/public_profile_screen.dart';
import '../author_avatar.dart';
import '../../screens/reading_screen.dart';
import '../continue_reading_card.dart';
import '../../providers/audio_player_provider.dart';
import '../../screens/narration_player_screen.dart';
import '../../services/podcast_service.dart';
import 'cinematic_home_slider.dart';
import 'home_section.dart';
import 'glass_category_rail.dart';
import '../../utils/firestore_constants.dart';
import '../../screens/discover_feed_screen.dart';
import '../../screens/search_screen.dart';
import 'featured_playlists_section.dart';

// Rich home section widgets
import 'spotlight_story_card.dart';
import 'staggered_duo_section.dart';
import 'numbered_ranking_section.dart';
import 'compact_story_list.dart';
import 'section_divider.dart';
import 'animated_cody_button.dart';
import 'community_activity_ticker.dart';
import 'home_genre_chips_bar.dart';
import 'reading_streak_card.dart';
import 'interactive_duet_spotlight.dart';
import 'community_quote_card.dart';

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
  bool _showScrollToTop = false;
  final GlobalKey _trendingSectionKey = GlobalKey();

  String get currentUserId => FirebaseAuth.instance.currentUser?.uid ?? "";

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
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.hasClients) {
      final shouldShow = _scrollController.offset > 600;
      if (shouldShow != _showScrollToTop) {
        setState(() => _showScrollToTop = shouldShow);
      }
    }
  }

  void _scrollToTop() {
    HapticFeedback.lightImpact();
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 600),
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
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOutCubic,
        alignment: 0.0, // Scroll to top of the section
      );
    } else if (_scrollController.hasClients) {
      // Fallback: section may not have been built yet
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent * 0.35,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  double _calculateDynamicWidth(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth >= 1000) return screenWidth * 0.18;
    if (screenWidth >= 600) return screenWidth * 0.25;
    return (screenWidth * 0.33).clamp(135.0, 220.0);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color headerColor = isDark ? Colors.white : Colors.black87;
    final dynamicWidth = _calculateDynamicWidth(context);

    // Watch providers
    final storiesOfTheDayFuture = ref.watch(storiesOfTheDayProvider.future);
    final completedStoriesFuture = ref.watch(completedStoriesProvider.future);
    final smartRecsFuture = ref.watch(smartRecommendationsProvider.future);
    final narratedStoriesFuture = ref.watch(narratedStoriesProvider.future);
    final randomStoriesFuture = ref.watch(randomStoriesProvider.future);
    final originalStoriesFuture = ref.watch(originalStoriesProvider.future);
    final popularStoriesFuture = ref.watch(popularStoriesProvider.future);
    final youngAdultStoriesFuture = ref.watch(youngAdultStoriesProvider.future);
    final newAdultStoriesFuture = ref.watch(newAdultStoriesProvider.future);
    final adultStoriesFuture = ref.watch(adultStoriesProvider.future);
    final freshAuthorsFuture = ref.watch(freshAuthorsStoriesProvider.future);
    final hiddenGemsFuture = ref.watch(waitingToBeDiscoveredProvider.future);

    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance.collection('app_config').doc('home_sections').snapshots(),
      builder: (context, sectionsSnap) {
        final sectionsMap = sectionsSnap.data?.data() as Map<String, dynamic>?;
        bool isSecVisible(String key) => sectionsMap == null ? true : ((sectionsMap[key] as bool?) ?? true);

        return Stack(
          children: [
            RefreshIndicator(
              onRefresh: () async {
                ref.invalidate(popularStoriesProvider);
                ref.invalidate(originalStoriesProvider);
                ref.invalidate(writersOfTheDayProvider);
                ref.invalidate(storiesOfTheDayProvider);
                ref.invalidate(completedStoriesProvider);
                ref.invalidate(randomStoriesProvider);
                ref.invalidate(smartRecommendationsProvider);
                ref.invalidate(youngAdultStoriesProvider);
                ref.invalidate(newAdultStoriesProvider);
                ref.invalidate(adultStoriesProvider);
              },
              child: CustomScrollView(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
              // ─── Top status bar spacing ───
              SliverToBoxAdapter(
                child: SizedBox(height: MediaQuery.of(context).padding.top + 16),
              ),

              // ─── 1. HERO SLIDER (Cinematic 2026 Apple Glassmorphic Slider) ───
              if (isSecVisible('hero_slider')) ...[
                const SliverToBoxAdapter(child: CinematicHomeSlider()),
                const SliverToBoxAdapter(child: SizedBox(height: 10)),
              ],

              // ─── 2. LIVE COMMUNITY TICKER ───
              if (isSecVisible('community_ticker')) ...[
                const SliverToBoxAdapter(
                  child: CommunityActivityTicker(
                    margin: EdgeInsets.symmetric(horizontal: 16.0, vertical: 2.0),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 12)),
              ],

              // ─── 3. INTERACTIVE GENRE & MOOD FILTER CHIPS ───
              if (isSecVisible('genre_chips')) ...[
                SliverToBoxAdapter(
                  child: HomeGenreChipsBar(
                    selectedCategory: _selectedCategory,
                    onCategorySelected: (cat) {
                      setState(() => _selectedCategory = cat);
                      if (cat == 'trending') {
                        _scrollToTrending();
                      } else if (cat != 'all') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (c) => SearchScreen(initialCategory: cat),
                          ),
                        );
                      }
                    },
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 12)),
              ],

              // ─── 4. DAILY READING STREAK & GOAL CARD ───
              if (isSecVisible('reading_streak')) ...[
                const SliverToBoxAdapter(child: ReadingStreakCard()),
                const SliverToBoxAdapter(child: SizedBox(height: 8)),
              ],

              // ─── 5. WRITERS OF THE DAY (Instagram Story Style with Glowing Rings & Names) ───
              if (isSecVisible('writers_of_the_day')) ...[
                SliverToBoxAdapter(
                  child: _buildWritersSection(context, ref, headerColor, l10n),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 16)),
              ],

              // ─── 6. CONTINUE READING (Obsidian Glass Shelf) ───
              if (isSecVisible('continue_reading')) ...[
                SliverToBoxAdapter(
                  child: _buildContinueReadingSection(context, ref, headerColor, l10n),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 16)),
              ],

              // ─── 7. SPOTLIGHT STORY (Editor's Headline) ───
              if (isSecVisible('spotlight_story')) ...[
                SliverToBoxAdapter(
                  child: _buildSpotlightSection(context, storiesOfTheDayFuture),
                ),
                const SliverToBoxAdapter(
                  child: SectionDivider(
                    style: SectionDividerStyle.gradientLine,
                    verticalPadding: 16,
                  ),
                ),
              ],

              // ─── 8. CODY AI / DISCOVER FEED ACTION ───
              if (isSecVisible('cody_button')) ...[
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: AnimatedCodyButton(
                      title: l10n.codyTitle,
                      subtitle: l10n.codySubtitle,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const DiscoverFeedScreen()),
                        );
                      },
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 16)),
              ],

              // ─── 9. INTERACTIVE & DUET STORIES BENTO SHOWCASE ───
              if (isSecVisible('interactive_duet')) ...[
                const SliverToBoxAdapter(child: InteractiveDuetSpotlight()),
                const SliverToBoxAdapter(child: SizedBox(height: 12)),
              ],

              // ─── 10. DAILY COMMUNITY QUOTE CARD (Editorial Magazine Style) ───
              if (isSecVisible('daily_quote')) ...[
                const SliverToBoxAdapter(child: CommunityQuoteCard()),
                const SliverToBoxAdapter(child: SizedBox(height: 16)),
              ],

              // ─── 11. FEATURED PLAYLISTS & CURATED COLLECTIONS ───
              if (isSecVisible('featured_playlists')) ...[
                const SliverToBoxAdapter(child: FeaturedPlaylistsSection()),
                const SliverToBoxAdapter(child: SizedBox(height: 20)),
              ],

              // ─── 12. POPULAR / TREND (Numbered Ranking Top 10) ───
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
                    verticalPadding: 16,
                  ),
                ),
              ],

              // ─── 13. STAGGERED DUO (Hidden Gems) ───
              if (isSecVisible('staggered_duo')) ...[
                SliverToBoxAdapter(
                  child: StaggeredDuoSection(
                    title: l10n.waitingToBeDiscovered,
                    future: hiddenGemsFuture,
                    headerColor: headerColor,
                    onLongPress: _showStorySummaryPopup,
                  ),
                ),
              ],

              // ─── Ad 1 ───
              if (isSecVisible('banner_ad_1')) ...[
                SliverToBoxAdapter(
                  child: BannerAdWidget(
                    adUnitId: AdHelper.readingScreenBannerId,
                    isAdaptive: true,
                  ),
                ),
              ],

              // ─── 14. STORIES OF THE DAY (Poster Rail) ───
              if (isSecVisible('stories_of_the_day')) ...[
                SliverToBoxAdapter(
                  child: HomeSection(
                    title: l10n.storiesOfTheDay,
                    future: storiesOfTheDayFuture,
                    headerColor: headerColor,
                    dynamicWidth: dynamicWidth,
                    onLongPress: _showStorySummaryPopup,
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 20)),
              ],

              // ─── 15. MID-FEED CATEGORY BROWSER ───
              if (isSecVisible('category_browser')) ...[
                SliverToBoxAdapter(
                  child: _buildCategoryBrowser(context, headerColor, l10n),
                ),
                const SliverToBoxAdapter(
                  child: SectionDivider(
                    style: SectionDividerStyle.gradientFade,
                    verticalPadding: 12,
                  ),
                ),
              ],

              // ─── 16. COMPLETED STORIES ───
              if (isSecVisible('completed_stories')) ...[
                SliverToBoxAdapter(
                  child: HomeSection(
                    title: l10n.completedStories,
                    future: completedStoriesFuture,
                    headerColor: headerColor,
                    dynamicWidth: dynamicWidth,
                    onLongPress: _showStorySummaryPopup,
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 20)),
              ],

              // ─── 17. CODEX PICKS (Personalized Smart Recs) ───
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
                const SliverToBoxAdapter(child: SizedBox(height: 20)),
              ],

              // ─── 18. FROM YOUR VOICE / NARRATED AUDIO STORIES ───
              if (isSecVisible('narrated_stories')) ...[
                SliverToBoxAdapter(
                  child: CompactStoryList(
                    title: l10n.fromYourVoice,
                    titleIcon: Icons.headset_rounded,
                    titleIconColor: const Color(0xFFFF9800),
                    future: narratedStoriesFuture,
                    headerColor: headerColor,
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 20)),
              ],

              // ─── 19. FRESH AUTHORS (New Talent) ───
              if (isSecVisible('fresh_authors')) ...[
                SliverToBoxAdapter(
                  child: CompactStoryList(
                    title: l10n.freshAuthors,
                    titleIcon: Icons.person_add_rounded,
                    titleIconColor: Colors.tealAccent,
                    future: freshAuthorsFuture,
                    headerColor: headerColor,
                  ),
                ),
                const SliverToBoxAdapter(
                  child: SectionDivider(
                    style: SectionDividerStyle.dottedLine,
                    verticalPadding: 16,
                  ),
                ),
              ],

              // ─── 20. RANDOM STORIES ───
              if (isSecVisible('random_stories')) ...[
                SliverToBoxAdapter(
                  child: _buildRandomStoriesSection(
                    context,
                    randomStoriesFuture,
                    headerColor,
                    l10n,
                  ),
                ),
              ],

              // ─── 21. CODEX ORIGINALS ───
              if (isSecVisible('codex_originals')) ...[
                SliverToBoxAdapter(
                  child: HomeSection(
                    title: l10n.codexOriginals,
                    future: originalStoriesFuture,
                    headerColor: headerColor,
                    dynamicWidth: dynamicWidth,
                    onLongPress: _showStorySummaryPopup,
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 20)),
              ],

              // ─── Ad 2 ───
              if (isSecVisible('banner_ad_2')) ...[
                SliverToBoxAdapter(
                  child: BannerAdWidget(
                    adUnitId: AdHelper.readingScreenBannerId,
                    isAdaptive: true,
                  ),
                ),
              ],

              // ─── 22. GENRE SPOTLIGHTS: YOUNG ADULT & NEW ADULT ───
              if (isSecVisible('young_adult')) ...[
                SliverToBoxAdapter(
                  child: HomeSection(
                    title: l10n.youngAdult,
                    future: youngAdultStoriesFuture,
                    headerColor: headerColor,
                    dynamicWidth: dynamicWidth,
                    onLongPress: _showStorySummaryPopup,
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 20)),
              ],

              if (isSecVisible('new_adult')) ...[
                SliverToBoxAdapter(
                  child: HomeSection(
                    title: l10n.newAdult,
                    future: newAdultStoriesFuture,
                    headerColor: headerColor,
                    dynamicWidth: dynamicWidth,
                    onLongPress: _showStorySummaryPopup,
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 20)),
              ],

              // ─── 23. ADULT SECTION (Age-Gated) ───
              if (isSecVisible('adult_stories')) ...[
                SliverToBoxAdapter(
                  child: FutureBuilder<List<Map<String, dynamic>>?>(
                    future: adultStoriesFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.done &&
                          snapshot.data == null) {
                        return const SizedBox.shrink();
                      }
                      if (snapshot.hasData && snapshot.data != null) {
                        return Column(
                          children: [
                            HomeSection(
                              title: l10n.adult,
                              future: Future.value(snapshot.data!),
                              headerColor: headerColor,
                              dynamicWidth: dynamicWidth,
                              onLongPress: _showStorySummaryPopup,
                              excludeAdultContent: false,
                            ),
                          ],
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ),
              ],

              // ─── Bottom padding for Floating Bottom Nav ───
              const SliverToBoxAdapter(child: SizedBox(height: 110)),
            ],
          ),
        ),

        // Floating Scroll to Top button (Cleanly positioned below Match FAB, above bottom bar)
        Positioned(
          bottom: 90 + MediaQuery.of(context).padding.bottom,
          right: 23,
          child: AnimatedScale(
            scale: _showScrollToTop ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutBack,
            child: AnimatedOpacity(
              opacity: _showScrollToTop ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 200),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: _scrollToTop,
                      borderRadius: BorderRadius.circular(22),
                      child: Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isDark
                              ? const Color(0xFF1E1C28).withValues(alpha: 0.85)
                              : Colors.white.withValues(alpha: 0.9),
                          border: Border.all(
                            color: const Color(0xFFFF9800).withValues(alpha: 0.5),
                            width: 1.2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFFF9800).withValues(alpha: 0.25),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.keyboard_arrow_up_rounded,
                          color: Color(0xFFFF9800),
                          size: 24,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
      },
    );
  }

  /// Spotlight section — shows first story from "Stories of the Day"
  Widget _buildSpotlightSection(
    BuildContext context,
    Future<List<Map<String, dynamic>>> storiesOfTheDayFuture,
  ) {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: storiesOfTheDayFuture,
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const SizedBox.shrink();
        }
        final firstStory = snapshot.data!.first;
        final storyId = firstStory['_id'] as String? ?? '';
        if (storyId.isEmpty) return const SizedBox.shrink();

        return SpotlightStoryCard(
          storyData: firstStory,
          storyId: storyId,
        );
      },
    );
  }

  /// Writers of the day with glowing story rings and names
  Widget _buildWritersSection(
    BuildContext context,
    WidgetRef ref,
    Color headerColor,
    AppLocalizations l10n,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final writersAsync = ref.watch(writersOfTheDayProvider);

    return writersAsync.when(
      data: (snapshot) {
        if (snapshot.docs.isEmpty) return const SizedBox.shrink();

        List<DocumentSnapshot> allWriters = snapshot.docs.where((doc) {
          final d = doc.data() as Map<String, dynamic>? ?? {};
          if (d['isDeleted'] == true || d['deleted'] == true) return false;
          final name = (d['name'] as String?)?.trim() ?? '';
          if (name.isEmpty ||
              name.startsWith('User_') ||
              name.startsWith('user_') ||
              name.toLowerCase() == 'user' ||
              name == 'Okur') return false;
          return true;
        }).toList()..shuffle();

        if (allWriters.isEmpty) return const SizedBox.shrink();
        final writers = allWriters.take(12).toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 3,
                        height: 18,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(2),
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFF9800), Color(0xFFFF5722)],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        l10n.writersOfTheDay,
                        style: GoogleFonts.outfit(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.4,
                          color: headerColor,
                        ),
                      ),
                    ],
                  ),
                  const Icon(Icons.bolt_rounded, color: Color(0xFFFF9800), size: 20),
                ],
              ),
            ),
            const SizedBox(height: 6),
            SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: writers.length,
                itemBuilder: (context, index) {
                  final userData = writers[index].data() as Map<String, dynamic>;
                  final name = userData['name'] ?? userData['username'] ?? '';
                  final isVerified =
                      userData['isVerified'] == true || userData['verified'] == true;

                  return GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (c) => PublicProfileScreen(userId: writers[index].id),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(right: 14.0),
                      child: AuthorAvatar(
                        name: name,
                        imageUrl: userData['profilePic'] ?? "https://picsum.photos/150",
                        radius: 30.0,
                        showName: true,
                        isOnline: userData['isOnline'] == true,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
      loading: () => const SizedBox(
        height: 90,
        child: Center(
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFFF9800)),
          ),
        ),
      ),
      error: (e, s) => const SizedBox.shrink(),
    );
  }

  /// Continue reading shelf
  Widget _buildContinueReadingSection(
    BuildContext context,
    WidgetRef ref,
    Color headerColor,
    AppLocalizations l10n,
  ) {
    if (currentUserId.isEmpty) return const SizedBox.shrink();
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.black.withValues(alpha: 0.03),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.06),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF9800).withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.auto_stories_rounded, color: Color(0xFFFF9800), size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.startReading,
                          style: GoogleFonts.outfit(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.waitingToBeDiscovered,
                          style: GoogleFonts.outfit(
                            fontSize: 11,
                            color: isDark ? Colors.white60 : Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios_rounded, size: 12, color: isDark ? Colors.white38 : Colors.black38),
                ],
              ),
            ),
          );
        }

        final libraryDocs = snapshot.data!.docs;
        final List<String> storyIds = libraryDocs
            .map((doc) =>
                (doc.data() as Map<String, dynamic>)['storyId'] as String? ?? doc.id)
            .toList();

        return FutureBuilder<QuerySnapshot>(
          future: FirebaseFirestore.instance
              .collection('stories')
              .where(FieldPath.documentId, whereIn: storyIds)
              .get(const GetOptions(source: Source.serverAndCache)),
          builder: (context, storiesSnap) {
            if (!storiesSnap.hasData) {
              return const SizedBox(height: 115);
            }

            final storyMap = {
              for (var doc in storiesSnap.data!.docs)
                doc.id: doc.data() as Map<String, dynamic>
            };

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    children: [
                      Container(
                        width: 3,
                        height: 18,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(2),
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFF9800), Color(0xFFFF5722)],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        l10n.continueReading,
                        style: GoogleFonts.outfit(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.4,
                          color: headerColor,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                SizedBox(
                  height: 136,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: libraryDocs.length,
                    itemBuilder: (context, index) {
                      final libData = libraryDocs[index].data() as Map<String, dynamic>;
                      final storyId = libData['storyId'] ?? libraryDocs[index].id;
                      final storyData = storyMap[storyId];
                      if (storyData == null) return const SizedBox.shrink();

                      final stats = storyData['stats'] as Map<String, dynamic>? ?? {};
                      final int totalChapters =
                          stats['chapters'] ?? storyData['chapterCount'] ?? 1;
                      final int lastIndex = libData['lastChapterIndex'] ?? 0;
                      final double progress =
                          (totalChapters > 0) ? (lastIndex + 1) / totalChapters : 0.1;
                      bool isAudio = libData['isAudioLast'] ?? false;
                      bool isInteractive = storyData['storyFormat'] == 'interactive';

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
                          title: storyData['title'] ?? libData['title'] ?? "",
                          chapterName: libData['lastChapterTitle'] ?? l10n.whereYouLeftOff,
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

  Widget _buildRandomStoriesSection(
    BuildContext context,
    Future<List<Map<String, dynamic>>> future,
    Color headerColor,
    AppLocalizations l10n,
  ) {
    double dynamicWidth = _calculateDynamicWidth(context);
    return HomeSection(
      title: l10n.cantStopReading,
      future: future,
      headerColor: headerColor,
      dynamicWidth: dynamicWidth,
      onLongPress: _showStorySummaryPopup,
    );
  }

  Widget _buildCategoryBrowser(
    BuildContext context,
    Color headerColor,
    AppLocalizations l10n,
  ) {
    return GlassCategoryRail(headerColor: headerColor, l10n: l10n);
  }

  void _showStorySummaryPopup(
    BuildContext context,
    String storyId,
    Map<String, dynamic> data,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final title = data['title'] ?? l10n.untitled;
    final author = data['realAuthorName'] ?? data['authorName'] ?? '';
    final coverUrl = data['coverUrl'] as String? ?? '';
    final summary = data['summary'] as String? ?? data['synopsis'] as String? ?? l10n.noSummary;
    final stats = data['stats'] as Map<String, dynamic>? ?? {};
    final viewCount = stats['views'] ?? 0;
    final likeCount = stats['likes'] ?? 0;
    final chapterCount = data['chapterCount'] ?? data['totalChapters'] ?? 0;

    HapticFeedback.mediumImpact();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              top: 12,
              bottom: MediaQuery.of(ctx).padding.bottom + 18,
            ),
            decoration: BoxDecoration(
              color: isDark
                  ? const Color(0xFF14121E).withValues(alpha: 0.95)
                  : Colors.white.withValues(alpha: 0.96),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
              border: Border.all(
                color: isDark ? Colors.white.withValues(alpha: 0.12) : Colors.black.withValues(alpha: 0.08),
                width: 1.2,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 38,
                    height: 4,
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white24 : Colors.black26,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Cover image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        width: 90,
                        height: 130,
                        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.05),
                        child: coverUrl.isNotEmpty
                            ? CachedNetworkImage(
                                imageUrl: coverUrl,
                                fit: BoxFit.cover,
                                memCacheHeight: 400,
                                placeholder: (_, __) => Container(color: Colors.grey.shade900),
                                errorWidget: (_, __, ___) => const Center(
                                  child: Icon(Icons.auto_stories, color: Colors.white38),
                                ),
                              )
                            : const Center(
                                child: Icon(Icons.auto_stories, color: Colors.white38),
                              ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.outfit(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.3,
                              color: isDark ? Colors.white : Colors.black87,
                            ),
                          ),
                          if (author.isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Text(
                              author,
                              style: GoogleFonts.outfit(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFFFF9800),
                              ),
                            ),
                          ],
                          const SizedBox(height: 10),
                          // Stats Badges
                          Row(
                            children: [
                              _buildQuickBadge(
                                icon: Icons.visibility_outlined,
                                label: '$viewCount',
                                isDark: isDark,
                              ),
                              const SizedBox(width: 8),
                              _buildQuickBadge(
                                icon: Icons.favorite_border_rounded,
                                label: '$likeCount',
                                isDark: isDark,
                              ),
                              if (chapterCount > 0) ...[
                                const SizedBox(width: 8),
                                _buildQuickBadge(
                                  icon: Icons.menu_book_rounded,
                                  label: '$chapterCount ${l10n.chapter}',
                                  isDark: isDark,
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                // Summary text box
                Container(
                  constraints: const BoxConstraints(maxHeight: 120),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.black.withValues(alpha: 0.03),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: SingleChildScrollView(
                    child: Text(
                      summary,
                      style: GoogleFonts.outfit(
                        fontSize: 12.5,
                        height: 1.4,
                        color: isDark ? Colors.white70 : Colors.black87,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.pop(ctx);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => StoryDetailScreen(
                                storyTitle: title,
                                imageUrl: coverUrl.isNotEmpty ? coverUrl : "https://picsum.photos/150",
                                storyId: storyId,
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.auto_stories_rounded, size: 18),
                        label: Text(
                          l10n.startReading,
                          style: GoogleFonts.outfit(fontWeight: FontWeight.w800, fontSize: 14),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF9800),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          elevation: 0,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickBadge({
    required IconData icon,
    required String label,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: isDark ? Colors.white60 : Colors.black54),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.outfit(
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white70 : Colors.black87,
            ),
          ),
        ],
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

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (c) => const Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFFF9800)),
        ),
      ),
    );

    try {
      final storyDoc =
          await FirebaseFirestore.instance.collection('stories').doc(storyId).get();
      final chaptersSnap = await FirebaseFirestore.instance
          .collection('stories')
          .doc(storyId)
          .collection('chapters')
          .orderBy('publishedDate')
          .get();

      if (!context.mounted) return;
      Navigator.pop(context); // Close loading

      if (!storyDoc.exists || chaptersSnap.docs.isEmpty) return;

      final storyData = storyDoc.data() as Map<String, dynamic>;
      final index = chaptersSnap.docs.indexWhere((d) => d.id == chapterId);
      final chapterDoc =
          index != -1 ? chaptersSnap.docs[index] : chaptersSnap.docs.first;
      final cData = chapterDoc.data() as Map<String, dynamic>;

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
                position: Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
                    .animate(a1),
                child: child,
              ),
            ),
          );
          return;
        }
      }

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ReadingScreen(
            storyTitle: storyData['title'] ?? "",
            chapterTitle: cData['title'] ?? AppLocalizations.of(context)!.chapter,
            chapterContent: cData['content'] ?? "",
            storyId: storyId,
            chapterId: chapterDoc.id,
            imageUrl: storyData['coverUrl'] ?? "",
            authorId: storyData['authorId'] ?? "",
            authorName: storyData['authorName'] ?? "",
            chapterIndex: index != -1 ? index : 0,
            authorNoteAudioUrl: cData['authorNoteAudioUrl'],
          ),
        ),
      );
    } catch (e) {
      if (context.mounted) Navigator.pop(context);
      debugPrint("Error continue reading: $e");
    }
  }
}
