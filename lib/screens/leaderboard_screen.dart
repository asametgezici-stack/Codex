import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/models/cached_user.dart';
import '../services/leaderboard_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/common/codex_cached_image.dart';
import '../widgets/leaderboard/leaderboard_podium.dart';
import '../widgets/leaderboard/leaderboard_tile.dart';
import '../widgets/leaderboard/metric_selector.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';
import 'story_detail_screen.dart';

class LeaderboardScreen extends ConsumerStatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  ConsumerState<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends ConsumerState<LeaderboardScreen> {
  String _selectedMetricKey = 'top_stories';
  late Future<List<CachedUser>> _userLeaderboardFuture;
  late Future<List<LeaderboardStoryEntry>> _storyLeaderboardFuture;

  @override
  void initState() {
    super.initState();
    _loadLeaderboard();
  }

  void _loadLeaderboard({bool forceRefresh = false}) {
    setState(() {
      if (_selectedMetricKey == 'top_stories') {
        _storyLeaderboardFuture =
            LeaderboardService.getTopStories(forceRefresh: forceRefresh);
      } else {
        _userLeaderboardFuture = LeaderboardService.getLeaderboard(
          _selectedMetricKey,
          forceRefresh: forceRefresh,
        );
      }
    });
  }

  String _formatCompact(int n) {
    if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return '$n';
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;

    final metrics = <String, String>{
      'top_stories': l10n.leaderboardTopStories,
      'author_reads': l10n.leaderboardTopAuthors,
      'reader_words': l10n.leaderboardWordsRead,
      'author_works': l10n.works,
      'author_words': l10n.leaderboardWordsWritten,
      'reader_chapters': l10n.leaderboardChaptersRead,
      'top_followers': l10n.metricFollower,
      'top_community': l10n.leaderboardCommunity,
    };

    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = kIsWeb || screenWidth >= 900;

    final Widget bodyContent = _selectedMetricKey == 'top_stories'
        ? FutureBuilder<List<LeaderboardStoryEntry>>(
            future: _storyLeaderboardFuture,
            builder: (context, snapshot) {
              return CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  _buildAppBar(context, t, l10n),
                  _buildMetricRail(metrics),
                  if (snapshot.connectionState == ConnectionState.waiting)
                    const SliverToBoxAdapter(
                      child: SearchResultSkeleton(count: 6),
                    )
                  else if (!snapshot.hasData || snapshot.data!.isEmpty)
                    SliverFillRemaining(
                      child: Center(
                        child: FolioBentoCard(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            l10n.noData,
                            style: FolioTypography.body(
                              color: t.inkSecondary,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),
                    )
                  else
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(14, 0, 14, 40),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) => _buildStoryRankCard(
                            context,
                            t,
                            l10n,
                            snapshot.data![index],
                            index + 1,
                          ),
                          childCount: snapshot.data!.length,
                        ),
                      ),
                    ),
                ],
              );
            },
          )
        : FutureBuilder<List<CachedUser>>(
            future: _userLeaderboardFuture,
            builder: (context, snapshot) {
              return CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  _buildAppBar(context, t, l10n),
                  _buildMetricRail(metrics),
                  if (snapshot.connectionState == ConnectionState.waiting)
                    const SliverToBoxAdapter(
                      child: SearchResultSkeleton(count: 6),
                    )
                  else if (!snapshot.hasData || snapshot.data!.isEmpty)
                    SliverFillRemaining(
                      child: Center(
                        child: FolioBentoCard(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            l10n.noData,
                            style: FolioTypography.body(
                              color: t.inkSecondary,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),
                    )
                  else
                    SliverList(
                      delegate: SliverChildListDelegate([
                        const SizedBox(height: 6),
                        LeaderboardPodium(
                          topThree: snapshot.data!.take(3).toList(),
                          selectedMetricKey: _selectedMetricKey,
                          metrics: metrics,
                        ),
                        const SizedBox(height: 22),
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 10),
                          decoration: BoxDecoration(
                            color: t.surfaceCard,
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(FolioMetrics.outerRadius),
                            ),
                            border: Border.all(
                              color: t.borderSubtle,
                              width: FolioMetrics.hairline,
                            ),
                          ),
                          child: Column(
                            children: [
                              const SizedBox(height: 10),
                              ...snapshot.data!
                                  .skip(3)
                                  .toList()
                                  .asMap()
                                  .entries
                                  .map((entry) => LeaderboardTile(
                                        user: entry.value,
                                        rank: entry.key + 4,
                                        selectedMetricKey: _selectedMetricKey,
                                        metrics: metrics,
                                      )),
                              const SizedBox(height: 40),
                            ],
                          ),
                        ),
                      ]),
                    ),
                ],
              );
            },
          );

    final scaffold = Scaffold(
      backgroundColor: t.bgCanvas,
      body: RefreshIndicator(
        color: t.signalCoral,
        onRefresh: () async => _loadLeaderboard(forceRefresh: true),
        child: bodyContent,
      ),
    );

    if (isDesktop) {
      return Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: scaffold,
        ),
      );
    }
    return scaffold;
  }

  Widget _buildAppBar(
    BuildContext context,
    FolioTokens t,
    AppLocalizations l10n,
  ) {
    return SliverAppBar(
      floating: true,
      pinned: true,
      backgroundColor: t.bgCanvas,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      toolbarHeight: 62,
      leadingWidth: 64,
      leading: Padding(
        padding: const EdgeInsets.only(left: 12),
        child: Center(
          child: FolioIconButton(
            icon: Icons.arrow_back_rounded,
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
      title: Row(
        children: [
          Flexible(
            child: FolioMonoBadge(
              label: folioUpper(context, l10n.leaderboard),
              fontSize: 12.5,
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricRail(Map<String, String> metrics) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.only(top: 10, bottom: 18),
        child: MetricSelector(
          metrics: metrics,
          selectedMetricKey: _selectedMetricKey,
          onMetricSelected: (key) {
            setState(() {
              _selectedMetricKey = key;
            });
            _loadLeaderboard();
          },
        ),
      ),
    );
  }

  Widget _buildStoryRankCard(
    BuildContext context,
    FolioTokens t,
    AppLocalizations l10n,
    LeaderboardStoryEntry story,
    int rank,
  ) {
    final Color rankBg = rank == 1
        ? const Color(0xFFF59E0B)
        : rank == 2
            ? const Color(0xFF94A3B8)
            : rank == 3
                ? const Color(0xFFB45309)
                : t.surfaceElevated;
    final Color rankFg = rank <= 3 ? Colors.white : t.inkPrimary;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: FolioBentoCard(
        padding: const EdgeInsets.all(12),
        borderRadius: FolioMetrics.midRadius,
        borderColor: rank == 1 ? t.signalCoral : t.borderSubtle,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => StoryDetailScreen(
                storyId: story.storyId,
                storyTitle: story.title,
                imageUrl: story.coverUrl,
              ),
            ),
          );
        },
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: rankBg,
                borderRadius: BorderRadius.circular(10),
                border: rank > 3 ? Border.all(color: t.borderSubtle) : null,
              ),
              child: Text(
                '#$rank',
                style: FolioTypography.mono(
                  color: rankFg,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                width: 44,
                height: 62,
                child: story.coverUrl.isNotEmpty
                    ? CodexCachedImage(
                        imageUrl: story.coverUrl,
                        fit: BoxFit.cover,
                      )
                    : Container(
                        color: t.surfaceElevated,
                        child: Icon(
                          Icons.menu_book_rounded,
                          color: t.inkMuted,
                          size: 20,
                        ),
                      ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    story.title,
                    style: FolioTypography.body(
                      color: t.inkPrimary,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${story.authorName} · ${story.chapters} ${l10n.leaderboardChapterShort}',
                    style: FolioTypography.body(
                      color: t.inkSecondary,
                      fontSize: 12,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Icon(Icons.visibility_outlined,
                          size: 13, color: t.signalCoral),
                      const SizedBox(width: 3),
                      Text(
                        _formatCompact(story.views),
                        style: FolioTypography.mono(
                          color: t.signalCoral,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Icon(Icons.favorite_rounded,
                          size: 12.5, color: t.inkMuted),
                      const SizedBox(width: 3),
                      Text(
                        _formatCompact(story.likes),
                        style: FolioTypography.mono(
                          color: t.inkMuted,
                          fontSize: 11,
                        ),
                      ),
                      if (story.rating > 0) ...[
                        const SizedBox(width: 10),
                        const Icon(Icons.star_rounded,
                            size: 13.5, color: Colors.amber),
                        const SizedBox(width: 2),
                        Text(
                          story.rating.toStringAsFixed(1),
                          style: FolioTypography.mono(
                            color: Colors.amber.shade700,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
