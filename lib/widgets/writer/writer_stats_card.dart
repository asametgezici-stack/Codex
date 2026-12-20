import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../../screens/writing_streak_screen.dart';
import '../../screens/follow_list_screen.dart';

class WriterStatsCard extends StatefulWidget {
  final String userId;
  final VoidCallback? onTapStories;

  const WriterStatsCard({
    super.key,
    required this.userId,
    this.onTapStories,
  });

  @override
  State<WriterStatsCard> createState() => _WriterStatsCardState();
}

class _WriterStatsCardState extends State<WriterStatsCard> {
  static final Map<String, (DateTime, int, int, int, int)> _cache = {};

  int _totalReads = 0;
  int _storyCount = 0;
  int _followersCount = 0;
  int _streakCount = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final c = _cache[widget.userId];
    if (c != null && DateTime.now().difference(c.$1) < const Duration(minutes: 3)) {
      if (mounted) {
        setState(() {
          _totalReads = c.$2;
          _storyCount = c.$3;
          _followersCount = c.$4;
          _streakCount = c.$5;
        });
      }
      return;
    }
    try {
      final results = await Future.wait([
        FirebaseFirestore.instance.collection('users').doc(widget.userId).get(),
        FirebaseFirestore.instance
            .collection('stories')
            .where('authorId', isEqualTo: widget.userId)
            .limit(80)
            .get(),
      ]);
      final uSnap = results[0] as DocumentSnapshot;
      final sSnap = results[1] as QuerySnapshot;
      int reads = 0;
      for (final d in sSnap.docs) {
        final data = d.data() as Map<String, dynamic>? ?? {};
        final st = data['stats'] as Map<String, dynamic>? ?? {};
        reads += (st['views'] as num? ?? 0).toInt();
      }
      int followers = 0;
      int streak = 0;
      if (uSnap.exists && uSnap.data() != null) {
        final u = uSnap.data() as Map<String, dynamic>;
        final st = u['stats'] as Map<String, dynamic>? ?? {};
        final streaks = u['streaks'] as Map<String, dynamic>? ?? {};
        final wStreak = streaks['writing'] as Map<String, dynamic>? ?? {};
        followers = ((u['followerCount'] ?? st['followers'] ?? 0) as num).toInt();
        streak = ((wStreak['current'] ?? st['streak'] ?? u['streak'] ?? 0) as num).toInt();
      }
      _cache[widget.userId] = (DateTime.now(), reads, sSnap.docs.length, followers, streak);
      if (mounted) {
        setState(() {
          _totalReads = reads;
          _storyCount = sSnap.docs.length;
          _followersCount = followers;
          _streakCount = streak;
        });
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final totalReads = _totalReads;
    final storyCount = _storyCount;
    final followersCount = _followersCount;
    final streakCount = _streakCount;
    final onTapStories = widget.onTapStories;
    final userId = widget.userId;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: FolioBentoCard(
        borderRadius: FolioMetrics.outerRadius,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
        backgroundColor: t.surfaceCard,
        borderColor: t.borderSubtle,
        child: Row(
          children: [
            Expanded(
              child: _buildInteractiveStatItem(
                context: context,
                t: t,
                label: l10n.writerStories,
                value: storyCount.toString(),
                icon: Icons.auto_stories_rounded,
                color: t.signalCoral,
                onTap: onTapStories,
              ),
            ),
            _buildDivider(t),
            Expanded(
              child: _buildInteractiveStatItem(
                context: context,
                t: t,
                label: l10n.writerReads,
                value: _formatNumber(totalReads),
                icon: Icons.trending_up_rounded,
                color: t.petrolTeal,
              ),
            ),
            _buildDivider(t),
            Expanded(
                      child: _buildInteractiveStatItem(
                        context: context,
                        t: t,
                        label: l10n.streakTitle,
                        value: '$streakCount',
                        icon: Icons.local_fire_department_rounded,
                        color: t.statusWarning,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const WritingStreakScreen(),
                            ),
                          );
                        },
                      ),
                    ),
                    _buildDivider(t),
                    Expanded(
                      child: _buildInteractiveStatItem(
                        context: context,
                        t: t,
                        label: l10n.writerFollowers,
                        value: _formatNumber(followersCount),
                        icon: Icons.people_alt_rounded,
                        color: t.inkPrimary,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => FollowListScreen(
                                userId: userId,
                                isFollowers: true,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
  }

  Widget _buildDivider(FolioTokens t) {
    return Container(
      height: 36,
      width: FolioMetrics.hairline,
      color: t.borderSubtle,
    );
  }

  Widget _buildInteractiveStatItem({
    required BuildContext context,
    required FolioTokens t,
    required String label,
    required String value,
    required IconData icon,
    required Color color,
    VoidCallback? onTap,
  }) {
    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
          ),
          child: Icon(icon, color: color, size: 17),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: FolioTypography.mono(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: t.inkPrimary,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 2),
        Text(
          label.toUpperCase(),
          style: FolioTypography.mono(
            fontSize: 9,
            color: t.inkMuted,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
        ),
      ],
    );

    if (onTap == null) return content;

    return InkWell(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: content,
      ),
    );
  }

  String _formatNumber(int number) {
    if (number >= 1000000) return '${(number / 1000000).toStringAsFixed(1)}M';
    if (number >= 1000) return '${(number / 1000).toStringAsFixed(1)}K';
    return number.toString();
  }
}
