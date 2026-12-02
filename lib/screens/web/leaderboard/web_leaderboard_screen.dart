import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../database/models/cached_user.dart';
import '../../../providers/locale_provider.dart';
import '../../../providers/theme_mode_provider.dart';
import '../../../services/leaderboard_service.dart';
import '../../../theme/app_theme.dart';
import '../../../utils/web_url_helper.dart';
import '../../../widgets/common/codex_cached_image.dart';
import '../../../widgets/skeleton/skeleton_loaders.dart';
import '../profile/web_public_profile_screen.dart';
import '../web_main_screen.dart';
import '../widgets/web_app_shell.dart';
import '../widgets/web_footer.dart';

class WebLeaderboardScreen extends ConsumerStatefulWidget {
  const WebLeaderboardScreen({super.key});

  @override
  ConsumerState<WebLeaderboardScreen> createState() => _WebLeaderboardScreenState();
}

class _WebLeaderboardScreenState extends ConsumerState<WebLeaderboardScreen> {
  String _selectedMetricKey = 'stats.words';
  late Future<List<CachedUser>> _leaderboardFuture;

  @override
  void initState() {
    super.initState();
    _loadLeaderboard();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        final activeLocale = ref.read(localeProvider) ?? Localizations.localeOf(context);
        WebUrlHelper.setSeo(
          title: l10n.leaderboard,
          description: l10n.leaderboardSeoDesc,
          keywords: ['Codex', l10n.leaderboard, l10n.metricRating, l10n.writeTab, 'rankings'],
          path: '/leaderboard',
          langCode: activeLocale.languageCode,
        );
      }
    });
  }

  void _loadLeaderboard() {
    setState(() {
      _leaderboardFuture = LeaderboardService.getLeaderboard(_selectedMetricKey);
    });
  }

  void _goHome() {
    WebUrlHelper.setUrl('/');
    if (Navigator.canPop(context)) {
      Navigator.pop(context, 0);
    } else {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => WebMainScreen(
            isDarkMode: isDark,
            toggleTheme: () => ref.read(themeModeProvider.notifier).toggleLightDark(),
            initialTabIndex: 0,
          ),
        ),
      );
    }
  }

  void _navigateToProfile(String userId) {
    WebUrlHelper.setUrl('/user?id=$userId');
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => WebPublicProfileScreen(userId: userId)),
    ).then((_) {
      WebUrlHelper.setUrl('/leaderboard');
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = CodexTokens.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final width = MediaQuery.sizeOf(context).width;
    final isCompact = width < 760;

    final metrics = {
      'stats.words': l10n.metricWord,
      'stats.works': l10n.books,
      'stats.views': l10n.metricReads,
      'stats.chapters': l10n.chapter,
      'stats.ratings': l10n.metricRating,
      'stats.comments': l10n.comments,
      'stats.followers': l10n.metricFollower,
    };

    return WebAppShell(
      activeArea: WebShellActiveArea.leaderboard,
      returnPath: '/leaderboard',
      returnTitle: l10n.leaderboard,
      showGuestBanner: false,
      constrainContent: false,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isCompact ? 16 : 40,
                    vertical: isCompact ? 20 : 36,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(t, isDark, l10n),
                      const SizedBox(height: 24),
                      _buildMetricSelector(metrics, t),
                      const SizedBox(height: 32),
                      FutureBuilder<List<CachedUser>>(
                        future: _leaderboardFuture,
                        builder: (context, snap) {
                          if (snap.connectionState == ConnectionState.waiting) {
                            return const NotificationListSkeleton(count: 8);
                          }
                          if (!snap.hasData || snap.data!.isEmpty) {
                            return Padding(
                              padding: const EdgeInsets.all(64),
                              child: Center(
                                child: Text(
                                  l10n.noData,
                                  style: GoogleFonts.outfit(fontSize: 16, color: t.textSecondary),
                                ),
                              ),
                            );
                          }

                          final list = snap.data!;
                          final topThree = list.take(3).toList();
                          final rest = list.length > 3 ? list.sublist(3) : <CachedUser>[];

                          return Column(
                            children: [
                              _buildPodiumWeb(topThree, t, metrics, isCompact),
                              const SizedBox(height: 40),
                              if (rest.isNotEmpty) _buildRankingsList(rest, t, metrics),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 48),
            const WebFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(CodexTokens t, bool isDark, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 22),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: t.borderSubtle),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.04),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [t.accentPrimary, t.accentSecondary]),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: t.accentPrimary.withValues(alpha: 0.35),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(Icons.emoji_events_rounded, color: Colors.white, size: 30),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: _goHome,
                      child: Text(
                        l10n.homeTab,
                        style: GoogleFonts.outfit(
                          fontSize: 13,
                          color: t.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Icon(Icons.chevron_right_rounded, size: 14, color: t.textMuted),
                    ),
                    Text(
                      l10n.leaderboard,
                      style: GoogleFonts.outfit(
                        fontSize: 13,
                        color: t.accentPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.leaderboard,
                  style: GoogleFonts.outfit(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: t.textPrimary,
                  ),
                ),
                Text(
                  l10n.leaderboardSubtitle,
                  style: GoogleFonts.outfit(fontSize: 13, color: t.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricSelector(Map<String, String> metrics, CodexTokens t) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: metrics.entries.map((entry) {
        final isSelected = _selectedMetricKey == entry.key;
        return InkWell(
          onTap: () {
            setState(() => _selectedMetricKey = entry.key);
            _loadLeaderboard();
          },
          borderRadius: BorderRadius.circular(20),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? t.accentPrimary : t.surfaceCard,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected ? t.accentPrimary : t.borderSubtle,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: t.accentPrimary.withValues(alpha: 0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : [],
            ),
            child: Text(
              entry.value,
              style: GoogleFonts.outfit(
                color: isSelected ? Colors.white : t.textPrimary,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPodiumWeb(
    List<CachedUser> topThree,
    CodexTokens t,
    Map<String, String> metrics,
    bool isCompact,
  ) {
    if (topThree.isEmpty) return const SizedBox.shrink();

    if (isCompact) {
      return Column(
        children: [
          _buildPodiumCard(topThree[0], 1, const Color(0xFFFFD700), t, metrics, isFirst: true),
          if (topThree.length >= 2) ...[
            const SizedBox(height: 14),
            _buildPodiumCard(topThree[1], 2, const Color(0xFFC0C0C0), t, metrics),
          ],
          if (topThree.length >= 3) ...[
            const SizedBox(height: 14),
            _buildPodiumCard(topThree[2], 3, const Color(0xFFCD7F32), t, metrics),
          ],
        ],
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (topThree.length >= 2)
          Expanded(child: _buildPodiumCard(topThree[1], 2, const Color(0xFFC0C0C0), t, metrics)),
        const SizedBox(width: 20),
        Expanded(
          child: _buildPodiumCard(topThree[0], 1, const Color(0xFFFFD700), t, metrics, isFirst: true),
        ),
        const SizedBox(width: 20),
        if (topThree.length >= 3)
          Expanded(child: _buildPodiumCard(topThree[2], 3, const Color(0xFFCD7F32), t, metrics)),
      ],
    );
  }

  Widget _buildPodiumCard(
    CachedUser user,
    int rank,
    Color rankColor,
    CodexTokens t,
    Map<String, String> metrics, {
    bool isFirst = false,
  }) {
    final score = LeaderboardService.getScore(user, _selectedMetricKey);
    final String scoreFormatted = score > 10000 ? '${(score / 1000).toStringAsFixed(1)}K' : '$score';
    final metricName = metrics[_selectedMetricKey] ?? '';
    final displayName = user.displayName ?? user.username;

    return InkWell(
      onTap: () => _navigateToProfile(user.uid),
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: isFirst ? 34 : 24),
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isFirst ? rankColor.withValues(alpha: 0.65) : t.borderSubtle,
            width: isFirst ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: rankColor.withValues(alpha: isFirst ? 0.22 : 0.08),
              blurRadius: isFirst ? 22 : 12,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          children: [
            if (isFirst)
              const Padding(
                padding: EdgeInsets.only(bottom: 8),
                child: Icon(Icons.emoji_events_rounded, color: Color(0xFFFFD700), size: 34),
              ),
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                CodexAvatar(
                  imageUrl: user.photoURL,
                  name: displayName,
                  radius: isFirst ? 46 : 36,
                  showBorder: isFirst,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: rankColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 4)],
                  ),
                  child: Text(
                    '#$rank',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              displayName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.bold,
                fontSize: isFirst ? 18 : 15,
                color: t.textPrimary,
              ),
            ),
            Text(
              '@${user.username}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.outfit(fontSize: 12, color: t.textSecondary),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: t.accentPrimary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: t.accentPrimary.withValues(alpha: 0.3)),
              ),
              child: Text(
                '$scoreFormatted $metricName',
                style: GoogleFonts.outfit(
                  color: t.accentPrimary,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRankingsList(
    List<CachedUser> users,
    CodexTokens t,
    Map<String, String> metrics,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: t.borderSubtle),
      ),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: users.length,
        separatorBuilder: (_, __) => Divider(height: 1, color: t.borderSubtle),
        itemBuilder: (context, index) {
          final user = users[index];
          final rank = index + 4;
          final score = LeaderboardService.getScore(user, _selectedMetricKey);
          final String scoreFormatted = score > 10000 ? '${(score / 1000).toStringAsFixed(1)}K' : '$score';
          final metricName = metrics[_selectedMetricKey] ?? '';
          final displayName = user.displayName ?? user.username;

          return ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            onTap: () => _navigateToProfile(user.uid),
            leading: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 32,
                  child: Text(
                    '#$rank',
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.w800,
                      color: t.textMuted,
                      fontSize: 14,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CodexAvatar(
                  imageUrl: user.photoURL,
                  name: displayName,
                  radius: 22,
                ),
              ],
            ),
            title: Text(
              displayName,
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: t.textPrimary,
              ),
            ),
            subtitle: Text(
              '@${user.username}',
              style: GoogleFonts.outfit(fontSize: 12, color: t.textSecondary),
            ),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: t.accentPrimary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                '$scoreFormatted $metricName',
                style: GoogleFonts.outfit(
                  color: t.accentPrimary,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
