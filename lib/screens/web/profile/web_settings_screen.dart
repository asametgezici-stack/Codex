import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../wallet_screen.dart';
import '../../auth_screen.dart';
import '../../blocked_users_screen.dart';
import '../../subscribers_screen.dart';
import '../../my_subscriptions_screen.dart';
import '../../story_pricing_settings_screen.dart';
import '../../book_club_screen.dart';
import '../../writing_marathon_screen.dart';
import '../../reading_challenges_screen.dart';
import '../../writing_streak_screen.dart';
import '../../codex_wrapped_screen.dart';
import '../../leaderboard_screen.dart';
import '../../notification_screen.dart';
import '../../../widgets/auth/login_dialog.dart';
import '../admin/web_admin_screen.dart';
import '../../../utils/web_url_helper.dart';
import '../../../services/settings_service.dart';
import '../../../providers/locale_provider.dart';
import '../../../providers/theme_mode_provider.dart';
import '../../../widgets/settings/application_dialogs.dart';
import '../../../widgets/settings/manage_subscription_dialog.dart';
import '../../../widgets/profile/change_password_dialog.dart';
import '../widgets/web_footer.dart';
import '../../../widgets/web/web_info_dialog.dart';
import '../web_main_screen.dart';

class WebSettingsScreen extends ConsumerStatefulWidget {
  final String? initialTab;
  final int? initialTabIndex;

  const WebSettingsScreen({
    super.key,
    this.initialTab,
    this.initialTabIndex,
  });

  static int tabIndexFromName(String? name) {
    if (name == null) return 0;
    switch (name.toLowerCase().trim()) {
      case 'account':
      case 'hesap':
        return 0;
      case 'language':
      case 'lang':
      case 'dil':
        return 1;
      case 'appearance':
      case 'theme':
      case 'gorunum':
        return 2;
      case 'income':
      case 'monetization':
      case 'writer':
      case 'gelir':
      case 'yazar':
        return 3;
      case 'features':
      case 'community':
      case 'ozellikler':
      case 'topluluk':
        return 4;
      case 'legal':
      case 'yasal':
        return 5;
      case 'admin':
      case 'yonetici':
        return 6;
      default:
        return 0;
    }
  }

  static String tabNameFromIndex(int index) {
    switch (index) {
      case 0:
        return 'account';
      case 1:
        return 'language';
      case 2:
        return 'appearance';
      case 3:
        return 'income';
      case 4:
        return 'features';
      case 5:
        return 'legal';
      case 6:
        return 'admin';
      default:
        return 'account';
    }
  }

  @override
  ConsumerState<WebSettingsScreen> createState() => _WebSettingsScreenState();
}

class _WebSettingsScreenState extends ConsumerState<WebSettingsScreen> {
  final _service = SettingsService();
  final TextEditingController _searchController = TextEditingController();
  int _selectedCategoryIndex = 0; // 0: Hesap, 1: Dil & Bölge, 2: Görünüm, 3: Yazar & Gelir, 4: Topluluk, 5: Yasal, 6: Admin
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";
  String _languageSearchQuery = '';

  late final Stream<DocumentSnapshot>? _userStream = currentUserId.isNotEmpty
      ? FirebaseFirestore.instance.collection('users').doc(currentUserId).snapshots()
      : null;

  @override
  void initState() {
    super.initState();
    if (widget.initialTabIndex != null) {
      _selectedCategoryIndex = widget.initialTabIndex!;
    } else if (widget.initialTab != null) {
      _selectedCategoryIndex = WebSettingsScreen.tabIndexFromName(widget.initialTab);
    } else {
      final queryTab = WebUrlHelper.getQueryParams()['tab'];
      _selectedCategoryIndex = WebSettingsScreen.tabIndexFromName(queryTab);
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _updateTabTitle();
      }
    });
    WebUrlHelper.setUrl('/settings?tab=${WebSettingsScreen.tabNameFromIndex(_selectedCategoryIndex)}');
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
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

  void _updateTabTitle() {
    final l10n = AppLocalizations.of(context);
    if (l10n != null) {
      final tabTitle = _getCategoryTitle(_selectedCategoryIndex, l10n);
      WebUrlHelper.setTitle("$tabTitle - ${l10n.ayarlarCodex}");
    }
  }

  String _getCategoryTitle(int index, AppLocalizations l10n) {
    switch (index) {
      case 0:
        return l10n.account;
      case 1:
        return l10n.localeName == 'tr' ? 'Dil ve Bölge' : 'Language & Region';
      case 2:
        return l10n.appearance;
      case 3:
        return l10n.incomeSection;
      case 4:
        return l10n.featuresSection;
      case 5:
        return l10n.legalSection;
      case 6:
        return l10n.adminPanel;
      default:
        return l10n.settings;
    }
  }

  void _openSubpage(String path, Widget screen, {String? title}) {
    if (title != null) WebUrlHelper.setTitle(title);
    WebUrlHelper.setUrl(path);
    Navigator.push(context, MaterialPageRoute(builder: (context) => screen)).then((_) {
      final current = WebUrlHelper.getCurrentFullPath().toLowerCase();
      final pushed = path.toLowerCase().split('?').first;
      if (current.startsWith(pushed)) {
        WebUrlHelper.setUrl('/settings?tab=${WebSettingsScreen.tabNameFromIndex(_selectedCategoryIndex)}');
        _updateTabTitle();
      }
    });
  }

  void _openLegalInfo(int tabIndex, String path, String title) {
    WebUrlHelper.setTitle(title);
    WebUrlHelper.setUrl(path);
    WebInfoDialog.show(context, initialTab: tabIndex).then((_) {
      final current = WebUrlHelper.getCurrentFullPath().toLowerCase();
      if (current.startsWith(path)) {
        WebUrlHelper.setUrl('/settings?tab=legal');
        _updateTabTitle();
      }
    });
  }

  void _logout(BuildContext context) async {
    await _service.logout();
    if (mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (context) => AuthScreen(
            isDarkMode: Theme.of(context).brightness == Brightness.dark,
            toggleTheme: () {},
          ),
        ),
        (route) => false,
      );
    }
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
          icon: Icon(Icons.emoji_events_outlined, color: iconColor),
          tooltip: l10n.leaderboard,
          onPressed: () => _openSubpage('/leaderboard', const LeaderboardScreen(), title: l10n.leaderboard),
        ),
        IconButton(
          icon: Icon(Icons.notifications_outlined, color: iconColor),
          tooltip: l10n.notifications,
          onPressed: () => _openSubpage('/notifications', const NotificationScreen(), title: l10n.notifications),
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

  Widget _buildGuestBanner(BuildContext context, AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.orange.shade800,
            Colors.deepOrange.shade600,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withValues(alpha: 0.25),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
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
                child: const Icon(Icons.lock_outline_rounded, color: Colors.white, size: 18),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  "✨ Codex'teki hikayeleri ve bölümleri okumak için lütfen giriş yapın.",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 16),
              ElevatedButton(
                onPressed: () => LoginDialog.show(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.deepOrange.shade700,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Text(
                  l10n.login,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ),
            ],
          ),
        ),
      ),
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

    return StreamBuilder<DocumentSnapshot>(
      stream: _userStream,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        final userData = snapshot.data!.data() as Map<String, dynamic>?;
        final bool isAdmin = userData?['role'] == 'admin';

        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: _buildTopAppBar(context, isDark, l10n, iconColor, userData),
          body: Column(
            children: [
              if (currentUserId.isEmpty) _buildGuestBanner(context, l10n),
              Expanded(
                child: Row(
                  children: [
                    NavigationRail(
                      selectedIndex: 6,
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
                          constraints: const BoxConstraints(maxWidth: 1400),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 36),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Top Breadcrumb & Page Banner (NO BACK BUTTON)
                                _buildTopHeader(isDark, l10n, userData),
                                const SizedBox(height: 32),

                                // Main 2-Column Layout
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Left Navigation Rail for Settings Sub-categories
                                    _buildModernSidebar(isDark, isAdmin, l10n),
                                    const SizedBox(width: 36),

                                    // Right Dynamic Content Panel
                                    Expanded(
                                      child: _buildContentPanel(userData, isDark, l10n, isAdmin),
                                    ),
                                  ],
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
        ),
      ],
    ),
  );
},
);
}

  // ==========================================
  // TOP BREADCRUMB & HEADER (BACK BUTTON REMOVED)
  // ==========================================
  Widget _buildTopHeader(bool isDark, AppLocalizations l10n, Map<String, dynamic>? userData) {
    final name = userData?['name'] ?? userData?['username'] ?? 'Kullanıcı';
    final isVerified = userData?['isVerified'] == true;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 22),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF13141F) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? Colors.white12 : Colors.black.withValues(alpha: 0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.04),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      l10n.profile,
                      style: GoogleFonts.outfit(
                        fontSize: 13,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Icon(Icons.chevron_right_rounded, size: 14, color: Colors.grey),
                    ),
                    Text(
                      l10n.settings,
                      style: GoogleFonts.outfit(
                        fontSize: 13,
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      l10n.settings,
                      style: GoogleFonts.outfit(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.orange.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.orange.withValues(alpha: 0.3)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(isVerified ? Icons.verified : Icons.account_circle, size: 14, color: Colors.orange),
                          const SizedBox(width: 5),
                          Text(
                            name,
                            style: GoogleFonts.outfit(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.orange,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          ElevatedButton.icon(
            onPressed: () => _logout(context),
            icon: const Icon(Icons.logout_rounded, size: 16),
            label: Text(l10n.logout),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.withValues(alpha: 0.1),
              foregroundColor: Colors.redAccent,
              elevation: 0,
              side: BorderSide(color: Colors.red.withValues(alpha: 0.25)),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              textStyle: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // MODERN SIDEBAR NAVIGATION
  // ==========================================
  Widget _buildModernSidebar(bool isDark, bool isAdmin, AppLocalizations l10n) {
    return Container(
      width: 320,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF13141F) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: isDark ? Colors.white12 : Colors.black.withValues(alpha: 0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.04),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 14, bottom: 12, top: 4),
            child: Text(
              l10n.settings.toUpperCase(),
              style: GoogleFonts.outfit(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
                color: Colors.grey,
              ),
            ),
          ),
          _buildSidebarItem(0, Icons.shield_outlined, Icons.shield, l10n.account, isDark),
          _buildSidebarItem(1, Icons.translate_rounded, Icons.translate, l10n.localeName == 'tr' ? 'Dil ve Bölge' : 'Language & Region', isDark),
          _buildSidebarItem(2, Icons.palette_outlined, Icons.palette, l10n.appearance, isDark),
          _buildSidebarItem(3, Icons.monetization_on_outlined, Icons.monetization_on, l10n.incomeSection, isDark),
          _buildSidebarItem(4, Icons.groups_outlined, Icons.groups, l10n.featuresSection, isDark),
          _buildSidebarItem(5, Icons.gavel_outlined, Icons.gavel, l10n.legalSection, isDark),
          if (isAdmin) ...[
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.only(left: 14, bottom: 8),
              child: Text(
                l10n.adminPanel.toUpperCase(),
                style: GoogleFonts.outfit(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                  color: Colors.orange,
                ),
              ),
            ),
            _buildSidebarItem(6, Icons.admin_panel_settings_outlined, Icons.admin_panel_settings, l10n.adminPanel, isDark, isSpecial: true),
          ],
          const Divider(height: 32, indent: 10, endIndent: 10),
          _buildSidebarItem(7, Icons.logout_rounded, Icons.logout, l10n.logout, isDark, isDestructive: true),
        ],
      ),
    );
  }

  Widget _buildSidebarItem(
    int index,
    IconData iconOutline,
    IconData iconFilled,
    String label,
    bool isDark, {
    bool isDestructive = false,
    bool isSpecial = false,
  }) {
    final isSelected = _selectedCategoryIndex == index;

    Color itemColor;
    if (isDestructive) {
      itemColor = Colors.redAccent;
    } else if (isSpecial) {
      itemColor = Colors.orange;
    } else if (isSelected) {
      itemColor = Colors.orange;
    } else {
      itemColor = isDark ? Colors.white70 : Colors.black87;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: InkWell(
        onTap: () {
          if (index == 7) {
            _logout(context);
          } else {
            setState(() => _selectedCategoryIndex = index);
            WebUrlHelper.setUrl('/settings?tab=${WebSettingsScreen.tabNameFromIndex(index)}');
            _updateTabTitle();
          }
        },
        borderRadius: BorderRadius.circular(14),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          decoration: BoxDecoration(
            color: isSelected
                ? (isSpecial ? Colors.orange.withValues(alpha: 0.15) : Colors.orange.withValues(alpha: 0.1))
                : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isSelected ? Colors.orange.withValues(alpha: 0.3) : Colors.transparent,
            ),
          ),
          child: Row(
            children: [
              Icon(isSelected ? iconFilled : iconOutline, color: itemColor, size: 20),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  label,
                  style: GoogleFonts.outfit(
                    color: itemColor,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                    fontSize: 15,
                  ),
                ),
              ),
              if (isSelected)
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: Colors.orange,
                    shape: BoxShape.circle,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // ==========================================
  // DYNAMIC CONTENT PANELS
  // ==========================================
  Widget _buildContentPanel(Map<String, dynamic>? userData, bool isDark, AppLocalizations l10n, bool isAdmin) {
    return Consumer(
      builder: (context, ref, _) {
        switch (_selectedCategoryIndex) {
          case 0:
            return _buildAccountPanel(userData, isDark, l10n);
          case 1:
            return _buildLanguagePanel(isDark, l10n, ref);
          case 2:
            return _buildAppearancePanel(isDark, l10n, ref);
          case 3:
            return _buildMonetizationPanel(userData, isDark, l10n);
          case 4:
            return _buildCommunityPanel(userData, isDark, l10n);
          case 5:
            return _buildLegalPanel(userData, isDark, l10n);
          case 6:
            return isAdmin ? _buildAdminPanel(userData, isDark, l10n) : const SizedBox.shrink();
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  // ==========================================
  // 1. ACCOUNT PANEL
  // ==========================================
  Widget _buildAccountPanel(Map<String, dynamic>? userData, bool isDark, AppLocalizations l10n) {
    return _buildDashboardSection(
      title: l10n.account,
      subtitle: l10n.hesapGuvenligiVeKullaniciTercihleriniziYonetin,
      children: [
        _buildWebCard(
          child: Row(
            children: [
              CircleAvatar(
                radius: 42,
                backgroundColor: Colors.orange.withValues(alpha: 0.2),
                backgroundImage: userData?['profilePic'] != null && userData!['profilePic'].toString().isNotEmpty
                    ? NetworkImage(userData['profilePic'])
                    : null,
                child: userData?['profilePic'] == null || userData!['profilePic'].toString().isEmpty
                    ? const Icon(Icons.person, size: 42, color: Colors.orange)
                    : null,
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      userData?['name'] ?? userData?['username'] ?? 'Kullanıcı',
                      style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "@${(userData?['username'] ?? 'username').toString().replaceAll('@', '')}",
                      style: GoogleFonts.outfit(color: Colors.grey, fontSize: 15),
                    ),
                    if (userData?['email'] != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        userData!['email'],
                        style: GoogleFonts.outfit(color: Colors.grey.shade600, fontSize: 13),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        _buildActionTile(
          icon: Icons.subscriptions_rounded,
          iconColor: Colors.amber,
          title: l10n.mySubscriptionsTitle,
          desc: l10n.localeName == 'tr' ? 'Abone olduğunuz yazarları ve planlarınızı görüntüleyin.' : 'View your active author subscriptions.',
          onTap: () => _openSubpage('/subscriptions', MySubscriptionsScreen(currentUserId: currentUserId), title: l10n.mySubscriptionsTitle),
        ),
        _buildActionTile(
          icon: Icons.lock_reset_rounded,
          iconColor: Colors.blueAccent,
          title: l10n.changePassword,
          desc: l10n.localeName == 'tr' ? 'Hesap şifrenizi güvenli bir şekilde güncelleyin.' : 'Update your account security password.',
          onTap: () => showDialog(
            context: context,
            builder: (context) => const ChangePasswordDialog(),
          ),
        ),
        _buildActionTile(
          icon: Icons.block_flipped,
          iconColor: Colors.orangeAccent,
          title: l10n.blockUser,
          desc: l10n.localeName == 'tr' ? 'Engellediğiniz kullanıcıları listeleyin ve engel durumlarını yönetin.' : 'Manage your blocked users list.',
          onTap: () => _openSubpage('/blocked-users', const BlockedUsersScreen(), title: l10n.blockUser),
        ),
        _buildActionTile(
          icon: Icons.delete_forever_rounded,
          iconColor: Colors.redAccent,
          title: l10n.deleteAccount,
          desc: l10n.localeName == 'tr' ? 'Hesabınızı ve tüm verilerinizi kalıcı olarak silin. Bu işlem geri alınamaz.' : 'Permanently delete your account and data.',
          isDestructive: true,
          onTap: () => _startDeleteProcess(context),
        ),
      ],
    );
  }

  // ==========================================
  // 2. LANGUAGE & REGION PANEL (60 LANGUAGES)
  // ==========================================
  Widget _buildLanguagePanel(bool isDark, AppLocalizations l10n, WidgetRef ref) {
    final currentLocale = ref.watch(localeProvider);
    final currentCode = currentLocale?.languageCode ?? Localizations.localeOf(context).languageCode;

    final filteredLanguages = kSupportedLanguageCodes.where((code) {
      final name = kLanguageNames[code] ?? code;
      final q = _languageSearchQuery.toLowerCase().trim();
      if (q.isEmpty) return true;
      return name.toLowerCase().contains(q) || code.toLowerCase().contains(q);
    }).toList();

    return _buildDashboardSection(
      title: l10n.localeName == 'tr' ? 'Dil ve Bölge Seçimi' : 'Language & Region',
      subtitle: l10n.localeName == 'tr'
          ? 'Codex 60 dünya dilini destekler. Tercih ettiğiniz dili seçin.'
          : 'Codex supports 60 world languages. Choose your preferred language.',
      children: [
        // Search bar
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF13141F) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: isDark ? Colors.white12 : Colors.black12),
          ),
          child: TextField(
            onChanged: (val) => setState(() => _languageSearchQuery = val),
            style: GoogleFonts.outfit(fontSize: 15),
            decoration: InputDecoration(
              icon: const Icon(Icons.search_rounded, color: Colors.grey, size: 20),
              hintText: l10n.localeName == 'tr' ? 'Dil veya ülke ara...' : 'Search language or country...',
              hintStyle: GoogleFonts.outfit(color: Colors.grey, fontSize: 14),
              border: InputBorder.none,
            ),
          ),
        ),
        const SizedBox(height: 20),

        // Languages Grid
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: filteredLanguages.map((code) {
            final isSelected = code.toLowerCase() == currentCode.toLowerCase();
            final label = kLanguageNames[code] ?? code;

            return InkWell(
              onTap: () async {
                await ref.read(localeProvider.notifier).setLocale(code);
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("$label seçildi / selected"),
                      duration: const Duration(seconds: 2),
                      backgroundColor: Colors.orange,
                    ),
                  );
                }
              },
              borderRadius: BorderRadius.circular(14),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 240,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.orange.withValues(alpha: 0.15)
                      : (isDark ? const Color(0xFF13141F) : Colors.white),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isSelected
                        ? Colors.orange
                        : (isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.08)),
                    width: isSelected ? 1.8 : 1,
                  ),
                  boxShadow: [
                    if (!isDark)
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.02),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        label,
                        style: GoogleFonts.outfit(
                          fontSize: 14,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                          color: isSelected ? Colors.orange : (isDark ? Colors.white : Colors.black87),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (isSelected)
                      const Icon(Icons.check_circle_rounded, color: Colors.orange, size: 18),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  // ==========================================
  // 3. APPEARANCE & THEME PANEL
  // ==========================================
  Widget _buildAppearancePanel(bool isDark, AppLocalizations l10n, WidgetRef ref) {
    final currentThemeMode = ref.watch(themeModeProvider);

    return _buildDashboardSection(
      title: l10n.appearance,
      subtitle: l10n.localeName == 'tr'
          ? 'Karanlık ve aydınlık mod tercihinizi belirleyin.'
          : 'Customize your visual experience and theme mode.',
      children: [
        Row(
          children: [
            _buildThemeCard(
              mode: ThemeMode.dark,
              title: l10n.themeDark,
              subtitle: l10n.darkThemeDesc,
              icon: Icons.dark_mode_rounded,
              isSelected: currentThemeMode == ThemeMode.dark,
              color: const Color(0xFF6366F1),
              isDark: isDark,
              ref: ref,
            ),
            const SizedBox(width: 16),
            _buildThemeCard(
              mode: ThemeMode.light,
              title: l10n.themeLight,
              subtitle: l10n.brightTheme,
              icon: Icons.light_mode_rounded,
              isSelected: currentThemeMode == ThemeMode.light,
              color: const Color(0xFFF59E0B),
              isDark: isDark,
              ref: ref,
            ),
            const SizedBox(width: 16),
            _buildThemeCard(
              mode: ThemeMode.system,
              title: l10n.themeSystem,
              subtitle: l10n.followDeviceSetting,
              icon: Icons.brightness_auto_rounded,
              isSelected: currentThemeMode == ThemeMode.system,
              color: const Color(0xFF10B981),
              isDark: isDark,
              ref: ref,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildThemeCard({
    required ThemeMode mode,
    required String title,
    required String subtitle,
    required IconData icon,
    required bool isSelected,
    required Color color,
    required bool isDark,
    required WidgetRef ref,
  }) {
    return Expanded(
      child: InkWell(
        onTap: () => ref.read(themeModeProvider.notifier).setMode(mode),
        borderRadius: BorderRadius.circular(20),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: isSelected
                ? color.withValues(alpha: 0.12)
                : (isDark ? const Color(0xFF13141F) : Colors.white),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected ? color : (isDark ? Colors.white10 : Colors.black12),
              width: isSelected ? 2 : 1,
            ),
            boxShadow: [
              if (!isDark)
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 15,
                  offset: const Offset(0, 6),
                ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(icon, color: color, size: 24),
                  ),
                  if (isSelected)
                    Icon(Icons.check_circle_rounded, color: color, size: 20),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                title,
                style: GoogleFonts.outfit(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? color : null,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                style: GoogleFonts.outfit(fontSize: 13, color: Colors.grey, height: 1.4),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==========================================
  // 4. CREATOR & MONETIZATION PANEL
  // ==========================================
  Widget _buildMonetizationPanel(Map<String, dynamic>? userData, bool isDark, AppLocalizations l10n) {
    final bool isVerified = userData?['isVerified'] ?? false;
    final bool isVerRequested = userData?['verificationRequested'] ?? false;
    final bool isSubscribed = userData?['isSubscribedAuthor'] ?? false;
    final bool isSubRequested = userData?['subscriptionRequested'] ?? false;

    return _buildDashboardSection(
      title: l10n.incomeSection,
      subtitle: l10n.eserlerinizdenKazancEldeEdinYazarStatunuzu,
      children: [
        _buildActionTile(
          icon: Icons.stars_rounded,
          iconColor: Colors.amber,
          title: isSubscribed
              ? (l10n.localeName == 'tr' ? 'Abonelik Yönetimi' : 'Manage Subscription')
              : (isSubRequested ? l10n.subscriptionPending : l10n.subscriptionApply),
          desc: isSubscribed ? l10n.subscriptionRevenue : "Özel abonelik sistemi ile gelir elde etmeye başlayın.",
          trailing: isSubscribed ? const Icon(Icons.check_circle, color: Colors.amber) : null,
          onTap: () {
            if (isSubscribed) {
              showDialog(context: context, builder: (ctx) => ManageSubscriptionDialog(userData: userData ?? {}, userId: currentUserId));
            } else if (!isSubRequested) {
              showDialog(context: context, builder: (ctx) => SubscriptionDialog(userData: userData, userId: currentUserId));
            }
          },
        ),
        if (isSubscribed)
          _buildActionTile(
            icon: Icons.people_alt_rounded,
            iconColor: Colors.orange,
            title: l10n.localeName == 'tr' ? 'Abonelerim' : 'My Subscribers',
            desc: l10n.localeName == 'tr' ? 'Abonelerinizi görüntüleyin ve takip edin.' : 'View and track your subscribers.',
            onTap: () => _openSubpage('/subscribers', SubscribersScreen(writerId: currentUserId), title: l10n.localeName == 'tr' ? 'Abonelerim' : 'My Subscribers'),
          ),
        _buildActionTile(
          icon: Icons.price_change_rounded,
          iconColor: Colors.teal,
          title: l10n.localeName == 'tr' ? 'Eser Ücretlendirme Ayarları' : 'Story Pricing Settings',
          desc: l10n.localeName == 'tr' ? 'Premium bölümler ve toplu kilit açma jeton fiyatlarını düzenleyin.' : 'Set chapter and bulk unlock coin pricing.',
          onTap: () => _openSubpage('/pricing-settings', const StoryPricingSettingsScreen(), title: l10n.localeName == 'tr' ? 'Eser Ücretlendirme Ayarları' : 'Story Pricing Settings'),
        ),
        _buildActionTile(
          icon: Icons.verified_user_rounded,
          iconColor: Colors.blue,
          title: isVerified ? l10n.verificationActive : (isVerRequested ? l10n.verificationPending : l10n.verificationApply),
          desc: l10n.localeName == 'tr' ? 'Doğrulanmış yazar rozeti alarak güvenilirliğinizi artırın.' : 'Apply for a verified creator badge.',
          trailing: isVerified ? const Icon(Icons.verified, color: Colors.blue) : null,
          onTap: (isVerified || isVerRequested)
              ? null
              : () => showDialog(context: context, builder: (ctx) => VerificationDialog(userData: userData, userId: currentUserId)),
        ),
        _buildActionTile(
          icon: Icons.account_balance_wallet_rounded,
          iconColor: Colors.orange,
          title: l10n.writerWallet,
          desc: l10n.localeName == 'tr' ? 'Jeton bakiyenizi takip edin ve banka para çekme taleplerinizi yönetin.' : 'Track balance and payout requests.',
          onTap: () => _openSubpage('/wallet', const WalletScreen(), title: l10n.writerWallet),
        ),
      ],
    );
  }

  // ==========================================
  // 5. COMMUNITY & FEATURES PANEL
  // ==========================================
  Widget _buildCommunityPanel(Map<String, dynamic>? userData, bool isDark, AppLocalizations l10n) {
    return _buildDashboardSection(
      title: l10n.featuresSection,
      subtitle: l10n.localeName == 'tr'
          ? 'Okuma ve yazma hedeflerinize ulaşın, topluluk etkinliklerine katılın.'
          : 'Participate in community events and level up your streaks.',
      children: [
        _buildActionTile(
          icon: Icons.auto_stories_rounded,
          iconColor: Colors.indigoAccent,
          title: l10n.localeName == 'tr' ? 'Kitap Kulübü' : 'Book Club',
          desc: l10n.localeName == 'tr' ? 'Toplulukla birlikte haftanın kitabını okuyun ve tartışın.' : 'Read and discuss community books.',
          onTap: () => _openSubpage('/book-club', const BookClubScreen(), title: l10n.localeName == 'tr' ? 'Kitap Kulübü' : 'Book Club'),
        ),
        _buildActionTile(
          icon: Icons.speed_rounded,
          iconColor: Colors.deepOrange,
          title: l10n.localeName == 'tr' ? 'Yazma Maratonu' : 'Writing Marathon',
          desc: l10n.localeName == 'tr' ? 'Zamanlı yazma maratonlarına katılın ve ekstra XP kazanın.' : 'Join writing marathons and gain XP.',
          onTap: () => _openSubpage('/writing-marathon', const WritingMarathonScreen(), title: l10n.localeName == 'tr' ? 'Yazma Maratonu' : 'Writing Marathon'),
        ),
        _buildActionTile(
          icon: Icons.local_fire_department_rounded,
          iconColor: Colors.orangeAccent,
          title: l10n.writingStreak,
          desc: l10n.writingStreakDesc,
          onTap: () => _openSubpage('/writing-streak', const WritingStreakScreen(), title: l10n.writingStreak),
        ),
        _buildActionTile(
          icon: Icons.flag_rounded,
          iconColor: Colors.green,
          title: l10n.localeName == 'tr' ? 'Okuma Hedefleri' : 'Reading Challenges',
          desc: l10n.localeName == 'tr' ? 'Yıllık ve aylık okuma hedeflerinizi belirleyin.' : 'Set and track reading challenges.',
          onTap: () => _openSubpage('/reading-challenges', const ReadingChallengesScreen(), title: l10n.localeName == 'tr' ? 'Okuma Hedefleri' : 'Reading Challenges'),
        ),
        _buildActionTile(
          icon: Icons.auto_graph_rounded,
          iconColor: Colors.pinkAccent,
          title: l10n.codexWrapped1,
          desc: l10n.localeName == 'tr' ? 'Yıllık okuma ve yazma istatistik özetinizi inceleyin.' : 'Explore your yearly reading summary.',
          onTap: () => _openSubpage('/wrapped', const CodexWrappedScreen(), title: l10n.codexWrapped1),
        ),
      ],
    );
  }

  // ==========================================
  // 6. LEGAL & POLICIES PANEL
  // ==========================================
  Widget _buildLegalPanel(Map<String, dynamic>? userData, bool isDark, AppLocalizations l10n) {
    return _buildDashboardSection(
      title: l10n.legalSection,
      subtitle: l10n.platformKurallariKullanimKosullariVeGizlilik,
      children: [
        _buildActionTile(
          icon: Icons.gavel_rounded,
          iconColor: Colors.deepOrange,
          title: l10n.legalNotice,
          desc: l10n.localeName == 'tr' ? 'Sorumluluk reddi ve yasal bilgilendirmeleri okuyun.' : 'Read platform disclaimers and legal disclosures.',
          onTap: () => _openLegalInfo(3, '/legal', l10n.legalNotice),
        ),
        _buildActionTile(
          icon: Icons.privacy_tip_outlined,
          iconColor: Colors.blueGrey,
          title: l10n.privacyPolicyTitle,
          desc: l10n.localeName == 'tr' ? 'Verilerinizin nasıl işlendiği ve korunduğu hakkında bilgi edinin.' : 'Learn how your data is handled and protected.',
          onTap: () => _openLegalInfo(2, '/privacy', l10n.privacyPolicyTitle),
        ),
        _buildActionTile(
          icon: Icons.article_outlined,
          iconColor: Colors.blueGrey,
          title: l10n.termsOfUseTitle,
          desc: l10n.localeName == 'tr' ? 'Codex kullanım koşulları ve topluluk kuralları.' : 'Terms of use and platform rules.',
          onTap: () => _openLegalInfo(1, '/terms', l10n.termsOfUseTitle),
        ),
      ],
    );
  }

  // ==========================================
  // 7. ADMIN PANEL
  // ==========================================
  Widget _buildAdminPanel(Map<String, dynamic>? userData, bool isDark, AppLocalizations l10n) {
    return _buildDashboardSection(
      title: l10n.adminPanel,
      subtitle: l10n.sistemYonetimiModerasyonFinansVeVitrin,
      children: [
        _buildWebCard(
          gradient: const LinearGradient(
            colors: [Color(0xFF1E140C), Color(0xFF2B1D0F), Color(0xFF13141F)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.orange.withValues(alpha: 0.3)),
                ),
                child: const Icon(Icons.admin_panel_settings_rounded, color: Colors.orange, size: 44),
              ),
              const SizedBox(width: 25),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.codexYoneticiKonsolu,
                      style: GoogleFonts.outfit(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.istatistiklerSatislarParaCekme,
                      style: GoogleFonts.outfit(color: Colors.white70, fontSize: 14),
                    ),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => _openSubpage('/admin', const WebAdminScreen(), title: l10n.adminPanel),
                icon: const Icon(Icons.launch_rounded, size: 18),
                label: Text(l10n.yoneticiPaneliniAc),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  textStyle: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 15),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ==========================================
  // SHARED UI HELPERS
  // ==========================================
  Widget _buildDashboardSection({required String title, required String subtitle, required List<Widget> children}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: GoogleFonts.outfit(fontSize: 28, fontWeight: FontWeight.w800)),
        const SizedBox(height: 6),
        Text(subtitle, style: GoogleFonts.outfit(fontSize: 15, color: Colors.grey)),
        const SizedBox(height: 24),
        ...children,
      ],
    );
  }

  Widget _buildWebCard({required Widget child, Gradient? gradient}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: gradient == null ? (isDark ? const Color(0xFF13141F) : Colors.white) : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(20),
        border: gradient == null ? Border.all(color: isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.08)) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.04),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildActionTile({
    required IconData icon,
    Color? iconColor,
    required String title,
    required String desc,
    Widget? trailing,
    VoidCallback? onTap,
    bool isDestructive = false,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF13141F) : Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isDestructive
                  ? Colors.red.withValues(alpha: 0.3)
                  : (isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.06)),
            ),
            boxShadow: [
              if (!isDark)
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: (iconColor ?? Colors.grey).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: iconColor ?? (isDark ? Colors.white70 : Colors.black87), size: 22),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isDestructive ? Colors.redAccent : null,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      desc,
                      style: GoogleFonts.outfit(fontSize: 13, color: Colors.grey, height: 1.3),
                    ),
                  ],
                ),
              ),
              trailing ?? Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey.withValues(alpha: 0.6)),
            ],
          ),
        ),
      ),
    );
  }

  void _startDeleteProcess(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isTr = l10n.localeName == 'tr';
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(l10n.deleteAccount, style: GoogleFonts.outfit(color: Colors.red, fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.deleteAccountWarning, style: GoogleFonts.outfit(fontSize: 14, height: 1.5)),
            const SizedBox(height: 12),
            Text(
              isTr
                  ? 'Not: Aktif bir mağaza aboneliğiniz varsa hesap silme işlemi aboneliği otomatik iptal etmez; mağaza abonelik ayarlarınızdan iptal etmelisiniz.'
                  : 'Note: Deleting your account does not automatically cancel active store subscriptions.',
              style: GoogleFonts.outfit(fontSize: 12, color: Colors.orangeAccent, height: 1.4),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel.toUpperCase())),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              final currentUser = FirebaseAuth.instance.currentUser;
              final providers =
                  currentUser?.providerData.map((p) => p.providerId).toSet() ?? {};
              final hasPasswordProvider = providers.contains('password') &&
                  !providers.contains('apple.com') &&
                  !providers.contains('google.com');
              if (hasPasswordProvider) {
                _showPasswordConfirmation(context);
              } else {
                _showSocialDeleteConfirmation(context, providers);
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text(l10n.continueBtn, style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showSocialDeleteConfirmation(BuildContext context, Set<String> providers) {
    final l10n = AppLocalizations.of(context)!;
    final isTr = l10n.localeName == 'tr';
    final isApple = providers.contains('apple.com');
    bool isLoading = false;
    String? errorMessage;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(l10n.securityCheck, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isTr
                    ? (isApple
                        ? 'Hesabınızı kalıcı olarak silmek için Apple ile doğrulayın.'
                        : 'Hesabınızı kalıcı olarak silmek için Google ile doğrulayın.')
                    : (isApple
                        ? 'Verify with Apple to permanently delete your account.'
                        : 'Verify with Google to permanently delete your account.'),
              ),
              if (errorMessage != null) ...[
                const SizedBox(height: 10),
                Text(errorMessage!, style: const TextStyle(color: Colors.red, fontSize: 12)),
              ],
              if (isLoading)
                const Padding(
                  padding: EdgeInsets.only(top: 15),
                  child: Center(child: CircularProgressIndicator()),
                ),
            ],
          ),
          actions: [
            TextButton(onPressed: isLoading ? null : () => Navigator.pop(ctx), child: Text(l10n.cancel.toUpperCase())),
            ElevatedButton(
              onPressed: isLoading
                  ? null
                  : () async {
                      setState(() {
                        isLoading = true;
                        errorMessage = null;
                      });
                      try {
                        await _service.deleteAccount();
                        if (ctx.mounted) Navigator.pop(ctx);
                        if (mounted) {
                          Navigator.of(this.context).popUntil((route) => route.isFirst);
                        }
                      } catch (e) {
                        setState(() {
                          isLoading = false;
                          errorMessage = isTr
                              ? 'Doğrulama veya silme başarısız: $e'
                              : 'Verification or deletion failed: $e';
                        });
                      }
                    },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text(l10n.delete.toUpperCase(), style: const TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  void _showPasswordConfirmation(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final passwordController = TextEditingController();
    bool isLoading = false;
    String? errorMessage;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(l10n.securityCheck, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.enterPasswordConfirm),
              const SizedBox(height: 15),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: l10n.password,
                  errorText: errorMessage,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              if (isLoading) const Padding(padding: EdgeInsets.only(top: 15), child: CircularProgressIndicator()),
            ],
          ),
          actions: [
            TextButton(onPressed: isLoading ? null : () => Navigator.pop(ctx), child: Text(l10n.cancel.toUpperCase())),
            ElevatedButton(
              onPressed: isLoading
                  ? null
                  : () async {
                      setState(() {
                        isLoading = true;
                        errorMessage = null;
                      });
                      final nav = Navigator.of(this.context);
                      try {
                        await _service.deleteAccount(passwordController.text);
                        if (ctx.mounted) {
                          Navigator.pop(ctx);
                        }
                        if (mounted) {
                          nav.popUntil((route) => route.isFirst);
                        }
                      } on FirebaseAuthException catch (_) {
                        setState(() {
                          isLoading = false;
                          errorMessage = l10n.passwordWrong;
                        });
                      }
                    },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text(l10n.delete.toUpperCase(), style: const TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
