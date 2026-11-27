import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../../../providers/home_provider.dart';
import '../../../widgets/home/glass_category_rail.dart';
import '../../../widgets/web/web_native_ad_widget.dart';
import '../widgets/web_footer.dart';

import 'widgets/web_hero_billboard.dart';
import '../../../widgets/home/community_activity_ticker.dart';
import 'widgets/web_scrollable_rail.dart';
import 'widgets/web_ranking_grid.dart';
import 'widgets/web_sidebar_widgets.dart';
import 'widgets/web_collections_banner.dart';
import 'widgets/web_continue_reading_section.dart';

class WebHomeScreen extends ConsumerWidget {
  final void Function(int index, {String? category, String? query})? onNavigateTab;

  const WebHomeScreen({
    super.key,
    this.onNavigateTab,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    // Watch providers from HomeProvider
    final originalStoriesFuture = ref.watch(originalStoriesProvider.future);
    final popularStoriesFuture = ref.watch(popularStoriesProvider.future);
    final youngAdultStoriesFuture = ref.watch(youngAdultStoriesProvider.future);
    final freshAuthorsFuture = ref.watch(freshAuthorsStoriesProvider.future);
    final hiddenGemsFuture = ref.watch(waitingToBeDiscoveredProvider.future);
    final narratedStoriesFuture = ref.watch(narratedStoriesProvider.future);

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(popularStoriesProvider);
        ref.invalidate(originalStoriesProvider);
        ref.invalidate(writersOfTheDayProvider);
        ref.invalidate(storiesOfTheDayProvider);
        ref.invalidate(youngAdultStoriesProvider);
        ref.invalidate(freshAuthorsStoriesProvider);
        ref.invalidate(waitingToBeDiscoveredProvider);
        ref.invalidate(narratedStoriesProvider);
      },
      child: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF0B0E14),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0F141F),
              Color(0xFF0B0E14),
              Color(0xFF080A0F),
            ],
            stops: [0.0, 0.4, 1.0],
          ),
        ),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1440),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 14),

                  // ─── 1. WIDESCREEN CINEMATIC HERO BILLBOARD ───
                  const WebHeroBillboard(),
                  const SizedBox(height: 12),

                  // ─── LIVE COMMUNITY ACTIVITY / NEWS TICKER ───
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: CommunityActivityTicker(
                      margin: EdgeInsets.zero,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ─── 2. LIVE PLATFORM PULSE BADGES (4 FEATURE PILLS) ───
                  _buildPlatformPulseBar(context),
                  const SizedBox(height: 18),

                  // ─── 3. GLASS CATEGORY FILTER BAR ───
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: GlassCategoryRail(
                      headerColor: Colors.white,
                      l10n: l10n,
                      onCategoryTap: (category) {
                        if (onNavigateTab != null) {
                          onNavigateTab!(1, category: category);
                        }
                      },
                    ),
                  ),
                  const SizedBox(height: 24),

                  // ─── 4. MAIN 2-COLUMN DESKTOP GRID ───
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final l10n = AppLocalizations.of(context)!;
                        final bool isDesktop = constraints.maxWidth >= 1020;

                        // Left / Main Feed Column
                        final mainContentColumn = Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // A. Continue Reading (if user has active books)
                            const WebContinueReadingSection(),

                            // B. Codex Originals (Custom Horizontal Rail with Desktop Arrows)
                            WebScrollableRail(
                              title: l10n.codexOriginals,
                              subtitle: l10n.yalnizaCodexteOkuyabilecaginizSeriler,
                              future: originalStoriesFuture,
                              onViewAll: () => onNavigateTab?.call(1, category: "Orijinal"),
                            ),

                            // C. Popular & Trending Rail
                            WebScrollableRail(
                              title: l10n.popularTrend,
                              subtitle: l10n.toplulugunEnCokOkuduguVeKonustugu,
                              future: popularStoriesFuture,
                              onViewAll: () => onNavigateTab?.call(1),
                            ),

                            // D. Native In-Feed Sponsor Card
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                              child: WebNativeAdWidget.card(),
                            ),

                            // E. Desktop Top 10 Ranking Section (2-Column Grid)
                            WebRankingGrid(
                              title: l10n.enCokOkunan10Hikaye,
                              future: popularStoriesFuture,
                            ),

                            // F. Curated Collections / Playlists
                            WebCollectionsBanner(onNavigateTab: onNavigateTab),

                            // G. Audio / Narrated Stories
                            WebScrollableRail(
                              title: l10n.sesliHikayelerAnlatilar,
                              subtitle: l10n.ustaSeslendirmenlerdenDinleyebileceginizBolumler,
                              future: narratedStoriesFuture,
                              onViewAll: () => onNavigateTab?.call(1, category: "Sesli"),
                            ),

                            // H. Young Adult & Fantasy
                            WebScrollableRail(
                              title: l10n.youngAdult,
                              subtitle: l10n.buyuMaceraOkulVeSurukleyiciEvrenler,
                              future: youngAdultStoriesFuture,
                              onViewAll: () => onNavigateTab?.call(1, category: "Genç Yetişkin"),
                            ),

                            // I. Fresh Authors & Discoveries
                            WebScrollableRail(
                              title: l10n.freshAuthors,
                              subtitle: l10n.toplulugunYeniParlayanYazarlari,
                              future: freshAuthorsFuture,
                            ),

                            // J. Hidden Gems (Waiting to be discovered)
                            WebScrollableRail(
                              title: l10n.waitingToBeDiscovered,
                              subtitle: l10n.yuksekPuanliKesfedilmeyiBekleyenGizliInciler,
                              future: hiddenGemsFuture,
                            ),

                            // K. Native Bottom Banner
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                              child: WebNativeAdWidget.banner(),
                            ),
                          ],
                        );

                        // Right / Sidebar Column
                        final sidebarColumn = Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // 1. Cody's Discover Feed Card
                            const WebCodysCard(),

                            // 2. Writers of the Day
                            const WebTopWritersCard(),

                            // 3. Right Rail Native Sidebar Ad
                            const WebNativeAdWidget.sidebar(),
                            const SizedBox(height: 24),

                            // 4. Community Forum Discussions
                            const WebCommunityPulseCard(),
                          ],
                        );

                        if (!isDesktop) {
                          return Column(
                            children: [
                              mainContentColumn,
                              const SizedBox(height: 20),
                              sidebarColumn,
                            ],
                          );
                        }

                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Left Primary Stream (68%)
                            Expanded(
                              flex: 7,
                              child: mainContentColumn,
                            ),

                            const SizedBox(width: 28),

                            // Right Sticky / Complementary Sidebar (32%)
                            SizedBox(
                              width: 340,
                              child: sidebarColumn,
                            ),
                          ],
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 40),

                  // ─── 5. WEB FOOTER ───
                  const WebFooter(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPlatformPulseBar(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isNarrow = constraints.maxWidth < 800;

          final items = [
            _PulsePill(
              icon: Icons.language_rounded,
              label: l10n.pulseSixtyLanguagesLiterature,
              color: const Color(0xFFFF8C00),
            ),
            _PulsePill(
              icon: Icons.headphones_rounded,
              label: l10n.pulseAudioStoriesAndNarration,
              color: const Color(0xFF9D4EDD),
            ),
            _PulsePill(
              icon: Icons.menu_book_rounded,
              label: l10n.pulseInteractiveAndCoAuthored,
              color: const Color(0xFF00B4D8),
            ),
            _PulsePill(
              icon: Icons.forum_rounded,
              label: l10n.pulseWriterAndReaderClubs,
              color: const Color(0xFF06D6A0),
            ),
          ];

          if (isNarrow) {
            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: Row(
                children: items
                    .map((item) => Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: item,
                        ))
                    .toList(),
              ),
            );
          }

          return Row(
            children: items
                .map((item) => Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: item,
                      ),
                    ))
                .toList(),
          );
        },
      ),
    );
  }
}

class _PulsePill extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _PulsePill({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: BoxDecoration(
        color: const Color(0xFF131824),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.25), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 14, color: color),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.outfit(
                color: Colors.white.withValues(alpha: 0.9),
                fontWeight: FontWeight.w700,
                fontSize: 12.5,
                letterSpacing: 0.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

