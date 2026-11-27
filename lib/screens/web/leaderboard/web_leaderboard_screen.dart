import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../../../services/leaderboard_service.dart';
import '../../../database/models/cached_user.dart';
import '../../../utils/web_url_helper.dart';
import '../../../providers/locale_provider.dart';
import '../../../providers/theme_mode_provider.dart';
import '../../../widgets/auth/login_dialog.dart';
import '../widgets/web_footer.dart';
import '../web_main_screen.dart';
import '../profile/web_public_profile_screen.dart';
import '../notification/web_notification_screen.dart';

class WebLeaderboardScreen extends ConsumerStatefulWidget {
  const WebLeaderboardScreen({super.key});

  @override
  ConsumerState<WebLeaderboardScreen> createState() => _WebLeaderboardScreenState();
}

class _WebLeaderboardScreenState extends ConsumerState<WebLeaderboardScreen> {
  final TextEditingController _searchController = TextEditingController();
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";
  String _selectedMetricKey = "stats.words";
  late Future<List<CachedUser>> _leaderboardFuture;

  late final Stream<DocumentSnapshot>? _userStream = currentUserId.isNotEmpty
      ? FirebaseFirestore.instance.collection('users').doc(currentUserId).snapshots()
      : null;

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
          keywords: ["Codex", l10n.leaderboard, l10n.metricRating, l10n.writeTab, "rankings"],
          path: "/leaderboard",
          langCode: activeLocale.languageCode,
        );
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _loadLeaderboard() {
    setState(() {
      _leaderboardFuture = LeaderboardService.getLeaderboard(_selectedMetricKey);
    });
  }

  void _onNavigateRail(int index, {String? query}) {
    final routes = [
      '/',
      '/explore',
      '/discussions',
      '/messages',
      '/write',
      '/library',
      '/profile',
    ];
    if (index >= 0 && index < routes.length) {
      if (index == 1 && query != null && query.isNotEmpty) {
        WebUrlHelper.setUrl('/explore?q=${Uri.encodeComponent(query)}');
      } else {
        WebUrlHelper.setUrl(routes[index]);
      }
    }
    if (Navigator.canPop(context)) {
      if (query != null && query.isNotEmpty) {
        Navigator.pop(context, {'tab': index, 'query': query});
      } else {
        Navigator.pop(context, index);
      }
    } else {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (c) => WebMainScreen(
            isDarkMode: isDark,
            toggleTheme: () => ref.read(themeModeProvider.notifier).toggleLightDark(),
            initialTabIndex: index,
          ),
        ),
      );
    }
  }

  void _navigateToProfile(String userId) {
    WebUrlHelper.setUrl('/user?id=$userId');
    Navigator.push(
      context,
      MaterialPageRoute(builder: (c) => WebPublicProfileScreen(userId: userId)),
    ).then((_) {
      WebUrlHelper.setUrl('/leaderboard');
    });
  }

  Widget _buildWebHeaderActions(Color iconColor, Map<String, dynamic>? userData, AppLocalizations l10n) {
    final activeLocale = ref.watch(localeProvider) ?? Localizations.localeOf(context);
    final currentLangCode = activeLocale.languageCode.toLowerCase();
    final int coins = userData?['codexCoins'] ?? 0;

    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        if (currentUserId.isEmpty)
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: ElevatedButton.icon(
              onPressed: () => LoginDialog.show(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                elevation: 1,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              icon: const Icon(Icons.login_rounded, size: 16),
              label: Text(
                l10n.login,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ),
          )
        else
          Container(
            margin: const EdgeInsets.only(right: 15),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.orange.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.orange.withValues(alpha: 0.4)),
            ),
            child: Row(
              children: [
                const Icon(Icons.diamond, size: 16, color: Colors.orange),
                const SizedBox(width: 6),
                Text("$coins", style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        IconButton(
          icon: const Icon(Icons.emoji_events, color: Colors.orange),
          tooltip: l10n.leaderboard,
          onPressed: () {},
        ),
        IconButton(
          icon: Icon(Icons.notifications_outlined, color: iconColor),
          tooltip: l10n.notifications,
          onPressed: () {
            WebUrlHelper.setUrl('/notifications');
            Navigator.push(context, MaterialPageRoute(builder: (c) => const WebNotificationScreen())).then((_) {
              WebUrlHelper.setUrl('/leaderboard');
            });
          },
        ),
        IconButton(
          icon: Icon(Theme.of(context).brightness == Brightness.dark ? Icons.light_mode : Icons.dark_mode, color: iconColor),
          onPressed: () => ref.read(themeModeProvider.notifier).toggleLightDark(),
        ),
        const SizedBox(width: 6),
        PopupMenuButton<String>(
          tooltip: l10n.dilLanguage,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.language, color: iconColor, size: 18),
                const SizedBox(width: 6),
                Text(
                  currentLangCode.toUpperCase(),
                  style: TextStyle(
                    color: iconColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(Icons.arrow_drop_down, color: iconColor, size: 18),
              ],
            ),
          ),
          onSelected: (String code) {
            ref.read(localeProvider.notifier).setLocale(code);
          },
          itemBuilder: (context) => kSupportedLanguageCodes.map((code) {
            final name = kLanguageNames[code] ?? code.toUpperCase();
            final isSelected = code == currentLangCode;
            return PopupMenuItem<String>(
              value: code,
              child: Row(
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      color: isSelected ? Colors.orange : null,
                    ),
                  ),
                  if (isSelected) ...[
                    const Spacer(),
                    const Icon(Icons.check, size: 18, color: Colors.orange),
                  ],
                ],
              ),
            );
          }).toList(),
        ),
        const SizedBox(width: 10),
      ],
    );
  }

  PreferredSizeWidget _buildTopAppBar(BuildContext context, bool isDark, AppLocalizations l10n, Color iconColor, Map<String, dynamic>? userData) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(88.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 8),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          border: Border(bottom: BorderSide(color: Colors.grey.withValues(alpha: 0.1))),
        ),
        child: Row(
          children: [
            InkWell(
              onTap: () => _onNavigateRail(0),
              borderRadius: BorderRadius.circular(12),
              child: Image.asset('assets/images/logo.png', height: 72, fit: BoxFit.contain),
            ),
            const SizedBox(width: 40),
            Expanded(
              child: Container(
                height: 45,
                constraints: const BoxConstraints(maxWidth: 500),
                child: TextField(
                  controller: _searchController,
                  onSubmitted: (query) {
                    if (query.trim().isNotEmpty) {
                      _onNavigateRail(1, query: query.trim());
                    }
                  },
                  decoration: InputDecoration(
                    hintText: l10n.searchBookTitle,
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.grey.withValues(alpha: 0.1),
                  ),
                ),
              ),
            ),
            const Spacer(),
            _buildWebHeaderActions(iconColor, userData, l10n),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final iconColor = isDark ? Colors.white : Colors.black87;

    final metrics = {
      "stats.words": l10n.metricWord,
      "stats.works": l10n.books,
      "stats.views": l10n.metricReads,
      "stats.chapters": l10n.chapter,
      "stats.ratings": l10n.metricRating,
      "stats.comments": l10n.comments,
      "stats.followers": l10n.metricFollower,
    };

    return StreamBuilder<DocumentSnapshot>(
      stream: _userStream,
      builder: (context, snapshot) {
        final userData = snapshot.data?.data() as Map<String, dynamic>?;

        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: _buildTopAppBar(context, isDark, l10n, iconColor, userData),
          body: Row(
            children: [
              NavigationRail(
                selectedIndex: null,
                onDestinationSelected: _onNavigateRail,
                labelType: NavigationRailLabelType.all,
                minWidth: 100,
                destinations: [
                  NavigationRailDestination(
                    icon: const Icon(Icons.home_outlined),
                    selectedIcon: const Icon(Icons.home),
                    label: Text(l10n.homeTab),
                  ),
                  NavigationRailDestination(
                    icon: const Icon(Icons.explore_outlined),
                    selectedIcon: const Icon(Icons.explore),
                    label: Text(l10n.explore),
                  ),
                  NavigationRailDestination(
                    icon: const Icon(Icons.forum_outlined),
                    selectedIcon: const Icon(Icons.forum),
                    label: Text(l10n.discussionTitle),
                  ),
                  NavigationRailDestination(
                    icon: const Icon(Icons.mark_chat_unread_outlined),
                    selectedIcon: const Icon(Icons.mark_chat_unread),
                    label: Text(l10n.messagesTab),
                  ),
                  NavigationRailDestination(
                    icon: const Icon(Icons.edit_note_outlined),
                    selectedIcon: const Icon(Icons.edit_note),
                    label: Text(l10n.writeTab),
                  ),
                  NavigationRailDestination(
                    icon: const Icon(Icons.book_outlined),
                    selectedIcon: const Icon(Icons.book),
                    label: Text(l10n.library),
                  ),
                  NavigationRailDestination(
                    icon: const Icon(Icons.person_outline),
                    selectedIcon: const Icon(Icons.person),
                    label: Text(l10n.profile),
                  ),
                ],
              ),
              const VerticalDivider(thickness: 1, width: 1),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1200),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 36),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Breadcrumb & Header
                                _buildHeader(isDark, l10n),
                                const SizedBox(height: 28),

                                // Metric Selector Filter Pills
                                _buildMetricSelector(metrics, isDark),
                                const SizedBox(height: 36),

                                // Main Leaderboard Future Content
                                FutureBuilder<List<CachedUser>>(
                                  future: _leaderboardFuture,
                                  builder: (context, snap) {
                                    if (snap.connectionState == ConnectionState.waiting) {
                                      return const Padding(
                                        padding: EdgeInsets.all(80.0),
                                        child: Center(child: CircularProgressIndicator(color: Colors.orange)),
                                      );
                                    }
                                    if (!snap.hasData || snap.data!.isEmpty) {
                                      return Padding(
                                        padding: const EdgeInsets.all(80.0),
                                        child: Center(
                                          child: Text(
                                            l10n.noData,
                                            style: GoogleFonts.outfit(fontSize: 16, color: Colors.grey),
                                          ),
                                        ),
                                      );
                                    }

                                    final list = snap.data!;
                                    final topThree = list.take(3).toList();
                                    final rest = list.length > 3 ? list.sublist(3) : <CachedUser>[];

                                    return Column(
                                      children: [
                                        // 🏆 Top 3 Podium
                                        _buildPodiumWeb(topThree, isDark, metrics),
                                        const SizedBox(height: 48),

                                        // 📊 Rankings List
                                        if (rest.isNotEmpty) _buildRankingsList(rest, isDark, metrics),
                                      ],
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 60),
                      const WebFooter(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader(bool isDark, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF13141F) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? Colors.white12 : Colors.black.withValues(alpha: 0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.04),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFFFF9F43), Color(0xFFFF5252)]),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.orange.withValues(alpha: 0.35),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(Icons.emoji_events_rounded, color: Colors.white, size: 32),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: () => _onNavigateRail(0),
                      child: Text(
                        l10n.homeTab,
                        style: GoogleFonts.outfit(fontSize: 13, color: Colors.grey, fontWeight: FontWeight.w500),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Icon(Icons.chevron_right_rounded, size: 14, color: Colors.grey),
                    ),
                    Text(
                      l10n.leaderboard,
                      style: GoogleFonts.outfit(fontSize: 13, color: Colors.orange, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.leaderboard,
                  style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.w900),
                ),
                Text(
                  l10n.leaderboardSubtitle,
                  style: GoogleFonts.outfit(fontSize: 13, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricSelector(Map<String, String> metrics, bool isDark) {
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
              color: isSelected
                  ? Colors.orange
                  : (isDark ? const Color(0xFF13141F) : Colors.white),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected
                    ? Colors.orange
                    : (isDark ? Colors.white12 : Colors.black.withValues(alpha: 0.08)),
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: Colors.orange.withValues(alpha: 0.35),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      )
                    ]
                  : [],
            ),
            child: Text(
              entry.value,
              style: GoogleFonts.outfit(
                color: isSelected ? Colors.white : (isDark ? Colors.white70 : Colors.black87),
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPodiumWeb(List<CachedUser> topThree, bool isDark, Map<String, String> metrics) {
    if (topThree.isEmpty) return const SizedBox.shrink();

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (topThree.length >= 2)
          Expanded(child: _buildPodiumCard(topThree[1], 2, const Color(0xFFC0C0C0), isDark, metrics)),
        const SizedBox(width: 20),
        Expanded(child: _buildPodiumCard(topThree[0], 1, const Color(0xFFFFD700), isDark, metrics, isFirst: true)),
        const SizedBox(width: 20),
        if (topThree.length >= 3)
          Expanded(child: _buildPodiumCard(topThree[2], 3, const Color(0xFFCD7F32), isDark, metrics)),
      ],
    );
  }

  Widget _buildPodiumCard(CachedUser user, int rank, Color rankColor, bool isDark, Map<String, String> metrics, {bool isFirst = false}) {
    final score = LeaderboardService.getScore(user, _selectedMetricKey);
    final String scoreFormatted = score > 10000 ? "${(score / 1000).toStringAsFixed(1)}K" : "$score";
    final metricName = metrics[_selectedMetricKey] ?? "";

    return InkWell(
      onTap: () => _navigateToProfile(user.uid),
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: isFirst ? 36 : 24),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF13141F) : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isFirst ? rankColor.withValues(alpha: 0.6) : (isDark ? Colors.white12 : Colors.black.withValues(alpha: 0.08)),
            width: isFirst ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: rankColor.withValues(alpha: isFirst ? 0.25 : 0.08),
              blurRadius: isFirst ? 24 : 12,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          children: [
            if (isFirst)
              const Padding(
                padding: EdgeInsets.only(bottom: 8),
                child: Icon(Icons.emoji_events_rounded, color: Color(0xFFFFD700), size: 36),
              ),
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                CircleAvatar(
                  radius: isFirst ? 48 : 38,
                  backgroundColor: rankColor.withValues(alpha: 0.2),
                  backgroundImage: user.photoURL != null && user.photoURL!.isNotEmpty
                      ? NetworkImage(user.photoURL!)
                      : null,
                  child: user.photoURL == null || user.photoURL!.isEmpty
                      ? Icon(Icons.person, size: isFirst ? 48 : 38, color: rankColor)
                      : null,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: rankColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 4)],
                  ),
                  child: Text(
                    "#$rank",
                    style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              user.displayName ?? user.username,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.bold,
                fontSize: isFirst ? 18 : 15,
              ),
            ),
            Text(
              "@${user.username}",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.orange.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.orange.withValues(alpha: 0.3)),
              ),
              child: Text(
                "$scoreFormatted $metricName",
                style: GoogleFonts.outfit(color: Colors.orange, fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRankingsList(List<CachedUser> users, bool isDark, Map<String, String> metrics) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF13141F) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: isDark ? Colors.white12 : Colors.black.withValues(alpha: 0.08)),
      ),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: users.length,
        separatorBuilder: (_, __) => Divider(height: 1, color: isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.05)),
        itemBuilder: (context, index) {
          final user = users[index];
          final rank = index + 4;
          final score = LeaderboardService.getScore(user, _selectedMetricKey);
          final String scoreFormatted = score > 10000 ? "${(score / 1000).toStringAsFixed(1)}K" : "$score";
          final metricName = metrics[_selectedMetricKey] ?? "";

          return ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            onTap: () => _navigateToProfile(user.uid),
            leading: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 32,
                  child: Text(
                    "#$rank",
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.w800,
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  radius: 22,
                  backgroundImage: user.photoURL != null && user.photoURL!.isNotEmpty
                      ? NetworkImage(user.photoURL!)
                      : null,
                  child: user.photoURL == null || user.photoURL!.isEmpty
                      ? const Icon(Icons.person, size: 22)
                      : null,
                ),
              ],
            ),
            title: Text(
              user.displayName ?? user.username,
              style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            subtitle: Text(
              "@${user.username}",
              style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey),
            ),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.orange.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                "$scoreFormatted $metricName",
                style: GoogleFonts.outfit(color: Colors.orange, fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ),
          );
        },
      ),
    );
  }
}
