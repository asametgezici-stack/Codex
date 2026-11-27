import 'dart:ui';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/leaderboard_service.dart';
import '../widgets/leaderboard/metric_selector.dart';
import '../widgets/leaderboard/leaderboard_podium.dart';
import '../widgets/leaderboard/leaderboard_tile.dart';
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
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

    final leaderboardBody = Stack(
      children: [
        // Cinematic Background
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? [const Color(0xFF0F0F23), const Color(0xFF1a1a2e), const Color(0xFF0F0F23)]
                    : [Colors.orange.shade50, Colors.white, Colors.orange.shade50],
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: FutureBuilder<List<CachedUser>>(
            future: _leaderboardFuture,
            builder: (context, snapshot) {
              return CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverAppBar(
                    floating: true,
                    pinned: true,
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    stretch: true,
                    expandedHeight: 120,
                    flexibleSpace: FlexibleSpaceBar(
                      centerTitle: true,
                      title: Text(
                        l10n.leaderboard,
                        style: GoogleFonts.outfit(
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 10, bottom: 20),
                      child: MetricSelector(
                          metrics: metrics,
                          selectedMetricKey: _selectedMetricKey,
                          onMetricSelected: (key) {
                            setState(() {
                              _selectedMetricKey = key;
                            });
                            _loadLeaderboard();
                          }),
                    ),
                  ),
                  if (snapshot.connectionState == ConnectionState.waiting)
                    const SliverFillRemaining(
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else if (!snapshot.hasData || snapshot.data!.isEmpty)
                    SliverFillRemaining(
                      child: Center(
                          child: Text(l10n.noData,
                              style: GoogleFonts.outfit(color: Colors.grey))),
                    )
                  else
                    SliverList(
                      delegate: SliverChildListDelegate([
                        const SizedBox(height: 10),
                        LeaderboardPodium(
                            topThree: snapshot.data!.take(3).toList(),
                            selectedMetricKey: _selectedMetricKey,
                            metrics: metrics),
                        const SizedBox(height: 30),
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            color: isDark ? Colors.white.withValues(alpha: 0.02) : Colors.white70,
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(35)),
                            border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
                          ),
                          child: Column(
                            children: [
                              const SizedBox(height: 20),
                              ...snapshot.data!.sublist(snapshot.data!.length > 3 ? 3 : snapshot.data!.length).asMap().entries.map((entry) {
                                return LeaderboardTile(
                                  user: entry.value,
                                  rank: entry.key + 4,
                                  selectedMetricKey: _selectedMetricKey,
                                  metrics: metrics,
                                );
                              }),
                              const SizedBox(height: 100),
                            ],
                          ),
                        ),
                      ]),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );

    return Scaffold(
      extendBodyBehindAppBar: true,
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
