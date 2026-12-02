import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../providers/locale_provider.dart';
import '../../../providers/theme_mode_provider.dart';
import '../../../services/user_session_stream.dart';
import '../../../theme/app_theme.dart';
import '../../../utils/web_url_helper.dart';
import '../../../widgets/auth/login_dialog.dart';
import '../leaderboard/web_leaderboard_screen.dart';
import '../notification/web_notification_screen.dart';
import '../web_main_screen.dart';
import 'web_quick_search_dialog.dart';

enum WebShellActiveArea { none, leaderboard, notifications }

/// Persistent, responsive desktop & mobile-web shell shared across all Web pages.
/// Eliminates duplicated TopBar, SearchBar, NavigationRail, and HeaderAction boilerplate.
class WebAppShell extends ConsumerStatefulWidget {
  final int? selectedTabIndex;
  final WebShellActiveArea activeArea;
  final void Function(int index, {String? query})? onSelectTab;
  final String? returnPath;
  final String? returnTitle;
  final bool showGuestBanner;
  final bool constrainContent;
  final double maxContentWidth;
  final TextEditingController? searchController;
  final Widget child;

  const WebAppShell({
    super.key,
    this.selectedTabIndex,
    this.activeArea = WebShellActiveArea.none,
    this.onSelectTab,
    this.returnPath,
    this.returnTitle,
    this.showGuestBanner = true,
    this.constrainContent = true,
    this.maxContentWidth = 1400,
    this.searchController,
    required this.child,
  });

  static const List<String> tabRoutes = [
    '/',
    '/explore',
    '/discussions',
    '/messages',
    '/write',
    '/library',
    '/profile',
  ];

  static void navigateToTab(BuildContext context, int index, {String? query}) {
    final shellState = context.findAncestorStateOfType<_WebAppShellState>();
    if (shellState != null) {
      shellState._navigateTab(index, query: query);
      return;
    }
    if (Navigator.canPop(context)) {
      if (query != null && query.isNotEmpty) {
        Navigator.pop(context, {'tab': index, 'query': query});
      } else {
        Navigator.pop(context, index);
      }
    }
  }

  @override
  ConsumerState<WebAppShell> createState() => _WebAppShellState();
}

class _WebAppShellState extends ConsumerState<WebAppShell> {
  TextEditingController? _ownedSearchController;
  final String _currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';

  TextEditingController get _searchController =>
      widget.searchController ?? (_ownedSearchController ??= TextEditingController());

  late final Stream<DocumentSnapshot>? _userStream = _currentUserId.isNotEmpty
      ? UserSessionStream.instance.streamFor(_currentUserId)
      : null;

  @override
  void dispose() {
    _ownedSearchController?.dispose();
    super.dispose();
  }

  void _navigateTab(int index, {String? query}) {
    if (widget.onSelectTab != null) {
      widget.onSelectTab!(index, query: query);
      return;
    }
    if (index >= 0 && index < WebAppShell.tabRoutes.length) {
      if (index == 1 && query != null && query.isNotEmpty) {
        WebUrlHelper.setUrl('/explore?q=${Uri.encodeComponent(query)}');
      } else {
        WebUrlHelper.setUrl(WebAppShell.tabRoutes[index]);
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
          builder: (_) => WebMainScreen(
            isDarkMode: isDark,
            toggleTheme: () => ref.read(themeModeProvider.notifier).toggleLightDark(),
            initialTabIndex: index,
            initialExploreQuery: query,
          ),
        ),
      );
    }
  }

  void _restoreReturnMetadata() {
    if (widget.returnPath != null && widget.returnPath!.isNotEmpty) {
      WebUrlHelper.replaceUrl(widget.returnPath!);
    }
    if (widget.returnTitle != null && widget.returnTitle!.isNotEmpty) {
      WebUrlHelper.setTitle(widget.returnTitle!);
    }
  }

  void _openLeaderboard(AppLocalizations l10n) {
    if (widget.activeArea == WebShellActiveArea.leaderboard) return;
    WebUrlHelper.setUrl('/leaderboard');
    WebUrlHelper.setTitle(l10n.leaderboard);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const WebLeaderboardScreen()),
    ).then((res) {
      if (!mounted) return;
      if (res is int) {
        _navigateTab(res);
      } else if (res is Map) {
        _navigateTab((res['tab'] as int?) ?? 0, query: res['query'] as String?);
      } else {
        _restoreReturnMetadata();
      }
    });
  }

  void _openNotifications(AppLocalizations l10n) {
    if (widget.activeArea == WebShellActiveArea.notifications) return;
    WebUrlHelper.setUrl('/notifications');
    WebUrlHelper.setTitle(l10n.notifications);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const WebNotificationScreen()),
    ).then((res) {
      if (!mounted) return;
      if (res is int) {
        _navigateTab(res);
      } else if (res is Map) {
        _navigateTab((res['tab'] as int?) ?? 0, query: res['query'] as String?);
      } else {
        _restoreReturnMetadata();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = CodexTokens.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final width = MediaQuery.sizeOf(context).width;
    final isWide = width >= 840;

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.keyK, control: true): () =>
            WebQuickSearchDialog.show(context),
        const SingleActivator(LogicalKeyboardKey.keyK, meta: true): () =>
            WebQuickSearchDialog.show(context),
      },
      child: Focus(
        autofocus: true,
        child: Scaffold(
          backgroundColor: t.bgCanvas,
          drawer: isWide ? null : _buildMobileWebDrawer(context, l10n, t),
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(isWide ? 78.0 : 66.0),
            child: _buildTopBar(context, l10n, t, isDark, isWide),
          ),
          body: Column(
            children: [
              if (widget.showGuestBanner && _currentUserId.isEmpty)
                _buildGuestBanner(context, l10n, t),
              Expanded(
                child: Row(
                  children: [
                    if (isWide) ...[
                      _buildDesktopRail(l10n, t),
                      VerticalDivider(thickness: 1, width: 1, color: t.borderSubtle),
                    ],
                    Expanded(
                      child: widget.constrainContent
                          ? Center(
                              child: ConstrainedBox(
                                constraints: BoxConstraints(maxWidth: widget.maxContentWidth),
                                child: widget.child,
                              ),
                            )
                          : widget.child,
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

  Widget _buildTopBar(
    BuildContext context,
    AppLocalizations l10n,
    CodexTokens t,
    bool isDark,
    bool isWide,
  ) {
    final activeLocale = ref.watch(localeProvider) ?? Localizations.localeOf(context);
    final currentLangCode = activeLocale.languageCode.toLowerCase();

    return Container(
      padding: EdgeInsets.symmetric(horizontal: isWide ? 32 : 12, vertical: 8),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        border: Border(bottom: BorderSide(color: t.borderSubtle)),
      ),
      child: Row(
        children: [
          if (!isWide)
            Builder(
              builder: (ctx) => IconButton(
                icon: Icon(Icons.menu_rounded, color: t.textPrimary),
                onPressed: () => Scaffold.of(ctx).openDrawer(),
              ),
            ),
          InkWell(
            onTap: () => _navigateTab(0),
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              child: Image.asset(
                'assets/images/logo.png',
                height: isWide ? 58 : 44,
                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(width: isWide ? 28 : 8),
          if (isWide)
            Expanded(
              child: Container(
                height: 44,
                constraints: const BoxConstraints(maxWidth: 480),
                child: TextField(
                  controller: _searchController,
                  style: GoogleFonts.outfit(color: t.textPrimary, fontSize: 14),
                  onSubmitted: (query) {
                    if (query.trim().isNotEmpty) {
                      _navigateTab(1, query: query.trim());
                    }
                  },
                  decoration: InputDecoration(
                    hintText: l10n.searchBookTitle,
                    hintStyle: GoogleFonts.outfit(color: t.textMuted, fontSize: 13.5),
                    prefixIcon: Icon(Icons.search_rounded, color: t.textSecondary, size: 20),
                    suffixIcon: Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: InkWell(
                        onTap: () => WebQuickSearchDialog.show(context),
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: t.surfaceCard,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: t.borderSubtle),
                          ),
                          child: Text(
                            '⌘K',
                            style: GoogleFonts.outfit(
                              color: t.textMuted,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide(color: t.borderSubtle),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide(color: t.borderSubtle),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide(color: t.accentPrimary),
                    ),
                    filled: true,
                    fillColor: t.surfaceElevated,
                    contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                  ),
                ),
              ),
            )
          else
            const Spacer(),
          if (isWide) const Spacer(),
          StreamBuilder<DocumentSnapshot>(
            stream: _userStream,
            builder: (context, snapshot) {
              final userData = snapshot.data?.data() as Map<String, dynamic>?;
              final int coins = (userData?['codexCoins'] as num?)?.toInt() ?? 0;

              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (!isWide)
                    IconButton(
                      icon: Icon(Icons.search_rounded, color: t.textPrimary),
                      tooltip: l10n.searchBookTitle,
                      onPressed: () => WebQuickSearchDialog.show(context),
                    ),
                  if (_currentUserId.isEmpty)
                    Padding(
                      padding: EdgeInsets.only(right: isWide ? 12 : 4),
                      child: ElevatedButton.icon(
                        onPressed: () => LoginDialog.show(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: t.accentPrimary,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: EdgeInsets.symmetric(
                            horizontal: isWide ? 16 : 12,
                            vertical: 8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        icon: const Icon(Icons.login_rounded, size: 16),
                        label: Text(
                          l10n.login,
                          style: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 13),
                        ),
                      ),
                    )
                  else
                    Container(
                      margin: EdgeInsets.only(right: isWide ? 12 : 4),
                      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                      decoration: BoxDecoration(
                        color: t.accentPrimary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: t.accentPrimary.withValues(alpha: 0.35)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.diamond_rounded, size: 15, color: t.accentPrimary),
                          const SizedBox(width: 5),
                          Text(
                            '$coins',
                            style: GoogleFonts.outfit(
                              color: t.accentPrimary,
                              fontWeight: FontWeight.w800,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  IconButton(
                    icon: Icon(
                      widget.activeArea == WebShellActiveArea.leaderboard
                          ? Icons.emoji_events_rounded
                          : Icons.emoji_events_outlined,
                      color: widget.activeArea == WebShellActiveArea.leaderboard
                          ? t.accentPrimary
                          : t.textPrimary,
                    ),
                    tooltip: l10n.leaderboard,
                    onPressed: () => _openLeaderboard(l10n),
                  ),
                  IconButton(
                    icon: Icon(
                      widget.activeArea == WebShellActiveArea.notifications
                          ? Icons.notifications_rounded
                          : Icons.notifications_outlined,
                      color: widget.activeArea == WebShellActiveArea.notifications
                          ? t.accentPrimary
                          : t.textPrimary,
                    ),
                    tooltip: l10n.notifications,
                    onPressed: () => _openNotifications(l10n),
                  ),
                  IconButton(
                    icon: Icon(
                      isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                      color: t.textPrimary,
                    ),
                    tooltip: isDark ? l10n.themeLight : l10n.themeDark,
                    onPressed: () => ref.read(themeModeProvider.notifier).toggleLightDark(),
                  ),
                  if (isWide) ...[
                    const SizedBox(width: 6),
                    _buildLanguageMenu(l10n, t, currentLangCode),
                  ],
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageMenu(
    AppLocalizations l10n,
    CodexTokens t,
    String currentLangCode,
  ) {
    return PopupMenuButton<String>(
      tooltip: l10n.dilLanguage,
      color: t.surfaceCard,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: t.surfaceElevated,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: t.borderSubtle),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.language_rounded, color: t.textSecondary, size: 17),
            const SizedBox(width: 5),
            Text(
              currentLangCode.toUpperCase(),
              style: GoogleFonts.outfit(
                color: t.textPrimary,
                fontWeight: FontWeight.w700,
                fontSize: 12,
              ),
            ),
            const SizedBox(width: 2),
            Icon(Icons.arrow_drop_down_rounded, color: t.textSecondary, size: 18),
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
                style: GoogleFonts.outfit(
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected ? t.accentPrimary : t.textPrimary,
                ),
              ),
              if (isSelected) ...[
                const Spacer(),
                Icon(Icons.check_rounded, size: 18, color: t.accentPrimary),
              ],
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDesktopRail(AppLocalizations l10n, CodexTokens t) {
    return NavigationRail(
      backgroundColor: t.surfaceCard,
      selectedIndex: widget.selectedTabIndex,
      onDestinationSelected: (idx) => _navigateTab(idx),
      labelType: NavigationRailLabelType.all,
      minWidth: 96,
      indicatorColor: t.accentPrimary.withValues(alpha: 0.14),
      selectedIconTheme: IconThemeData(color: t.accentPrimary, size: 22),
      unselectedIconTheme: IconThemeData(color: t.textSecondary, size: 22),
      selectedLabelTextStyle: GoogleFonts.outfit(
        color: t.accentPrimary,
        fontWeight: FontWeight.w700,
        fontSize: 12,
      ),
      unselectedLabelTextStyle: GoogleFonts.outfit(
        color: t.textSecondary,
        fontWeight: FontWeight.w500,
        fontSize: 11.5,
      ),
      destinations: [
        NavigationRailDestination(
          icon: const Icon(Icons.home_outlined),
          selectedIcon: const Icon(Icons.home_rounded),
          label: Text(l10n.homeTab),
        ),
        NavigationRailDestination(
          icon: const Icon(Icons.explore_outlined),
          selectedIcon: const Icon(Icons.explore_rounded),
          label: Text(l10n.explore),
        ),
        NavigationRailDestination(
          icon: const Icon(Icons.forum_outlined),
          selectedIcon: const Icon(Icons.forum_rounded),
          label: Text(l10n.discussionTitle),
        ),
        NavigationRailDestination(
          icon: const Icon(Icons.mark_chat_unread_outlined),
          selectedIcon: const Icon(Icons.mark_chat_unread_rounded),
          label: Text(l10n.messagesTab),
        ),
        NavigationRailDestination(
          icon: const Icon(Icons.edit_note_outlined),
          selectedIcon: const Icon(Icons.edit_note_rounded),
          label: Text(l10n.writeTab),
        ),
        NavigationRailDestination(
          icon: const Icon(Icons.book_outlined),
          selectedIcon: const Icon(Icons.book_rounded),
          label: Text(l10n.library),
        ),
        NavigationRailDestination(
          icon: const Icon(Icons.person_outline_rounded),
          selectedIcon: const Icon(Icons.person_rounded),
          label: Text(l10n.profile),
        ),
      ],
    );
  }

  Widget _buildMobileWebDrawer(
    BuildContext context,
    AppLocalizations l10n,
    CodexTokens t,
  ) {
    final activeLocale = ref.watch(localeProvider) ?? Localizations.localeOf(context);
    final currentLangCode = activeLocale.languageCode.toLowerCase();
    final items = [
      (Icons.home_rounded, l10n.homeTab, 0),
      (Icons.explore_rounded, l10n.explore, 1),
      (Icons.forum_rounded, l10n.discussionTitle, 2),
      (Icons.mark_chat_unread_rounded, l10n.messagesTab, 3),
      (Icons.edit_note_rounded, l10n.writeTab, 4),
      (Icons.book_rounded, l10n.library, 5),
      (Icons.person_rounded, l10n.profile, 6),
    ];

    return Drawer(
      backgroundColor: t.surfaceCard,
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 16, 12),
              child: Row(
                children: [
                  Image.asset('assets/images/logo.png', height: 42, fit: BoxFit.contain),
                  const Spacer(),
                  _buildLanguageMenu(l10n, t, currentLangCode),
                ],
              ),
            ),
            Divider(color: t.borderSubtle, height: 1),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 8),
                children: [
                  for (final item in items)
                    ListTile(
                      leading: Icon(
                        item.$1,
                        color: widget.selectedTabIndex == item.$3
                            ? t.accentPrimary
                            : t.textSecondary,
                      ),
                      title: Text(
                        item.$2,
                        style: GoogleFonts.outfit(
                          fontWeight: widget.selectedTabIndex == item.$3
                              ? FontWeight.w700
                              : FontWeight.w500,
                          color: widget.selectedTabIndex == item.$3
                              ? t.accentPrimary
                              : t.textPrimary,
                        ),
                      ),
                      selected: widget.selectedTabIndex == item.$3,
                      selectedTileColor: t.accentPrimary.withValues(alpha: 0.08),
                      onTap: () {
                        Navigator.pop(context);
                        _navigateTab(item.$3);
                      },
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGuestBanner(BuildContext context, AppLocalizations l10n, CodexTokens t) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [t.accentPrimary, t.accentSecondary],
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1400),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.lock_outline_rounded, color: Colors.white, size: 17),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  l10n.webGuestBannerText,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 13.5,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: () => LoginDialog.show(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: t.accentSecondary,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
                child: Text(
                  l10n.login,
                  style: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 13),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
