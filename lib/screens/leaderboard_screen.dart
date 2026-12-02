import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/leaderboard_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/leaderboard/metric_selector.dart';
import '../widgets/leaderboard/leaderboard_podium.dart';
import '../widgets/leaderboard/leaderboard_tile.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';
import '../database/models/cached_user.dart';
import 'web/leaderboard/web_leaderboard_screen.dart';

class LeaderboardScreen extends ConsumerStatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  ConsumerState<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends ConsumerState<LeaderboardScreen> {
  String _selectedMetricKey = "stats.words";
  late Future<List<CachedUser>> _leaderboardFuture;

  @override
  void initState() {
    super.initState();
    _loadLeaderboard();
  }

  void _loadLeaderboard() {
    setState(() {
      _leaderboardFuture = LeaderboardService.getLeaderboard(_selectedMetricKey);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return const WebLeaderboardScreen();
    }
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    final metrics = {
      "stats.words": l10n.metricWord,
      "stats.works": l10n.books,
      "stats.views": l10n.metricReads,
      "stats.chapters": l10n.chapter,
      "stats.ratings": l10n.metricRating,
      "stats.comments": l10n.comments,
      "stats.followers": l10n.metricFollower,
    };

    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = kIsWeb || screenWidth >= 900;

    final leaderboardBody = FutureBuilder<List<CachedUser>>(
      future: _leaderboardFuture,
      builder: (context, snapshot) {
        return CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverAppBar(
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
            ),
            SliverToBoxAdapter(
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
            ),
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
                      style: FolioTypography.body(color: t.inkSecondary, fontSize: 15),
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
                        const SizedBox(height: 16),
                        ...snapshot.data!
                            .sublist(snapshot.data!.length > 3 ? 3 : snapshot.data!.length)
                            .asMap()
                            .entries
                            .map((entry) {
                          return LeaderboardTile(
                            user: entry.value,
                            rank: entry.key + 4,
                            selectedMetricKey: _selectedMetricKey,
                            metrics: metrics,
                          );
                        }),
                        const SizedBox(height: 96),
                      ],
                    ),
                  ),
                ]),
              ),
          ],
        );
      },
    );

    return Scaffold(
      backgroundColor: t.bgCanvas,
      body: isDesktop
          ? Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1000),
                child: leaderboardBody,
              ),
            )
          : leaderboardBody,
    );
  }
}
