import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../../../providers/locale_provider.dart';
import '../../../providers/theme_mode_provider.dart';
import '../../../widgets/user_badge_widget.dart';
import '../../../widgets/author_avatar.dart';
import '../../../widgets/profile/reader_level_badge.dart';
import '../../../widgets/profile/story_dna_card.dart';
import '../../../widgets/auth/login_dialog.dart';
import '../../../services/notification_service.dart';
import '../../../services/discussion_service.dart';
import '../../../services/xp_service.dart';
import '../../../utils/badge_helper.dart';
import '../../../utils/web_url_helper.dart';
import '../../../widgets/web/web_native_ad_widget.dart';

import '../../leaderboard_screen.dart';
import '../../notification_screen.dart';
import '../../discover_feed_screen.dart';
import '../web_chat_screen.dart';
import '../web_main_screen.dart';
import '../../../widgets/profile/tabs/my_stories_tab.dart';
import '../../../widgets/profile/tabs/boards_tab.dart';
import '../../../widgets/profile/tabs/discussions_tab.dart';
import '../../../widgets/profile/tabs/reading_lists_tab.dart';
import '../../../widgets/profile/tabs/achievements_tab.dart';

class WebPublicProfileScreen extends ConsumerStatefulWidget {
  final String userId;

  const WebPublicProfileScreen({super.key, required this.userId});

  @override
  ConsumerState<WebPublicProfileScreen> createState() => _WebPublicProfileScreenState();
}

class _WebPublicProfileScreenState extends ConsumerState<WebPublicProfileScreen> {
  bool isFollowing = false;
  bool isBlocked = false;
  bool isBlockedByThem = false;
  bool isSubscribedToWriter = false;
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";
  int _selectedTab = 0;
  final TextEditingController _searchController = TextEditingController();
  late final Stream<DocumentSnapshot> _userStream =
      FirebaseFirestore.instance.collection('users').doc(widget.userId).snapshots();

  @override
  void initState() {
    super.initState();
    WebUrlHelper.setUrl('/user?id=${widget.userId}');
    _checkFollowStatus();
    _checkBlockStatus();
    _checkSubscriptionStatus();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _checkFollowStatus() async {
    if (currentUserId.isEmpty) return;
    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .collection('following')
          .doc(widget.userId)
          .get();
      if (mounted) setState(() => isFollowing = doc.exists);
    } catch (_) {}
  }

  void _checkSubscriptionStatus() async {
    if (currentUserId.isEmpty) return;
    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(widget.userId)
          .collection('subscribers')
          .doc(currentUserId)
          .get();
      if (mounted) setState(() => isSubscribedToWriter = doc.exists);
    } catch (_) {}
  }

  void _checkBlockStatus() async {
    if (currentUserId.isEmpty) return;
    try {
      final discussionService = DiscussionService();
      final blockedByMe = await discussionService.isUserBlocked(widget.userId);
      bool blockedByThem = false;
      try {
        final doc = await FirebaseFirestore.instance
            .collection('users')
            .doc(widget.userId)
            .collection('blocked_users')
            .doc(currentUserId)
            .get();
        blockedByThem = doc.exists;
      } catch (_) {}

      if (mounted) {
        setState(() {
          isBlocked = blockedByMe;
          isBlockedByThem = blockedByThem;
        });
      }
    } catch (_) {}
  }

  Future<void> _toggleFollow() async {
    if (currentUserId.isEmpty) {
      LoginDialog.show(context);
      return;
    }
    final l10n = AppLocalizations.of(context)!;
    try {
      await NotificationService.toggleFollow(
        targetUserId: widget.userId,
        isFollowing: isFollowing,
        l10n: l10n,
      );
      if (mounted) setState(() => isFollowing = !isFollowing);
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.hataE)));
    }
  }

  Future<void> _unblockUser() async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await DiscussionService().unblockUser(widget.userId);
      if (mounted) {
        setState(() => isBlocked = false);
        messenger.showSnackBar(SnackBar(content: Text(l10n.userUnblocked)));
      }
    } catch (e) {
      if (mounted) {
        messenger.showSnackBar(SnackBar(content: Text(l10n.error(e.toString()))));
      }
    }
  }

  Future<void> _toggleBlock(Map<String, dynamic> userData) async {
    if (currentUserId.isEmpty) return;
    final l10n = AppLocalizations.of(context)!;
    try {
      final service = DiscussionService();
      if (isBlocked) {
        await service.unblockUser(widget.userId);
        if (mounted) setState(() => isBlocked = false);
      } else {
        await service.blockUser(widget.userId, userData['name'] ?? l10n.author, userData['profilePic']);
        if (mounted) setState(() => isBlocked = true);
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.error(e.toString()))));
    }
  }

  void _showReportDialog() {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.reportUser, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(hintText: l10n.reportReason),
          maxLines: 3,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
          ElevatedButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                Navigator.pop(ctx);
                _reportUser(controller.text.trim());
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6C5CE7), foregroundColor: Colors.white),
            child: Text(l10n.send),
          ),
        ],
      ),
    );
  }

  Future<void> _reportUser(String reason) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      await DiscussionService().reportUser(widget.userId, reason);
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.reportSent)));
    } catch (_) {}
  }

  void _showSubscribeDialog(Map<String, dynamic> userData) {
    final l10n = AppLocalizations.of(context)!;
    final int price = userData['subscriptionPriceCoins'] ?? 50;
    final String benefits = userData['subscriptionBenefits'] ?? '';

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.amber.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.stars_rounded, color: Colors.amber, size: 26),
            ),
            const SizedBox(width: 12),
            Text(
              l10n.yazaraAboneOl,
              style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 19),
            ),
          ],
        ),
        content: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.buYazaraAboneOlarak, style: GoogleFonts.outfit(fontSize: 13.5, height: 1.5),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.amber.withValues(alpha: 0.25)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.monetization_on_rounded, color: Colors.amber, size: 26),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "$price Codex Jetonu / Ay",
                          style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 14.5),
                        ),
                        Text(l10n.aylikOtomatikYenilenir, style: GoogleFonts.outfit(fontSize: 11.5, color: Colors.grey)),
                      ],
                    ),
                  ],
                ),
              ),
              if (benefits.isNotEmpty) ...[
                const SizedBox(height: 14),
                Text(l10n.abonelereOzelAvantajlar, style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(benefits, style: GoogleFonts.outfit(fontSize: 12.5, color: Colors.grey.shade600)),
              ],
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF6C5CE7).withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFF6C5CE7).withValues(alpha: 0.25)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.phone_iphone_rounded, color: Color(0xFF6C5CE7), size: 24),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(l10n.yazaraAboneOlabilmekIcin, style: GoogleFonts.outfit(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF6C5CE7),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6C5CE7),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: Text(l10n.anladim),
          ),
        ],
      ),
    );
  }

  void _copyLink() {
    final l10n = AppLocalizations.of(context)!;
    final url = "https://codexstories.com/user?id=${widget.userId}";
    Clipboard.setData(ClipboardData(text: url));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.linkCopied)));
  }

  void _openChat(Map<String, dynamic> userData) {
    if (currentUserId.isEmpty) {
      LoginDialog.show(context);
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (c) => WebChatScreen(
          isDarkMode: Theme.of(context).brightness == Brightness.dark,
          initialUserId: widget.userId,
        ),
      ),
    );
  }

  void _onNavigateTab(int index, {String? query}) {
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
            toggleTheme: _toggleTheme,
            initialTabIndex: index,
          ),
        ),
      );
    }
  }

  void _toggleTheme() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    ref.read(themeModeProvider.notifier).setMode(
      isDark ? ThemeMode.light : ThemeMode.dark,
    );
  }

  // ==========================================
  // TOP APP BAR (ÜST MENÜ)
  // ==========================================
  PreferredSizeWidget _buildTopAppBar(BuildContext context, bool isDark, AppLocalizations l10n) {
    final l10n = AppLocalizations.of(context)!;
    final iconColor = isDark ? Colors.white : Colors.black87;
    final activeLocale = ref.watch(localeProvider) ?? Localizations.localeOf(context);
    final currentLangCode = activeLocale.languageCode.toLowerCase();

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
            // Logo & Back Button
            InkWell(
              onTap: () => _onNavigateTab(0),
              borderRadius: BorderRadius.circular(12),
              child: Image.asset('assets/images/logo.png', height: 72, fit: BoxFit.contain),
            ),
            const SizedBox(width: 16),
            IconButton(
              icon: Icon(Icons.arrow_back_rounded, color: iconColor),
              tooltip: l10n.geri,
              onPressed: () {
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                } else {
                  _onNavigateTab(0);
                }
              },
            ),
            const SizedBox(width: 24),

            // Search Bar
            Expanded(
              child: Container(
                height: 45,
                constraints: const BoxConstraints(maxWidth: 500),
                child: TextField(
                  controller: _searchController,
                  onSubmitted: (query) {
                    if (query.trim().isNotEmpty) {
                      _onNavigateTab(1, query: query.trim());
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
                    contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                  ),
                ),
              ),
            ),
            const Spacer(),

            // Header Actions (Coins, Leaderboard, Messages, Notifications, Theme, Lang, Avatar)
            StreamBuilder<DocumentSnapshot>(
              stream: currentUserId.isEmpty
                  ? null
                  : FirebaseFirestore.instance.collection('users').doc(currentUserId).snapshots(),
              builder: (context, userSnap) {
                final curUserData = userSnap.data?.data() as Map<String, dynamic>?;
                final int coins = curUserData?['codexCoins'] ?? 0;

                return Row(
                  mainAxisSize: MainAxisSize.min,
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
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          ),
                          icon: const Icon(Icons.login_rounded, size: 16),
                          label: Text(l10n.login, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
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
                      icon: Icon(Icons.explore_outlined, color: iconColor),
                      tooltip: l10n.codyTitle,
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (c) => const DiscoverFeedScreen()));
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.emoji_events_outlined, color: iconColor),
                      tooltip: l10n.leaderboard,
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (c) => const LeaderboardScreen()));
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.notifications_outlined, color: iconColor),
                      tooltip: l10n.notifications,
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (c) => const NotificationScreen()));
                      },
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
                              style: TextStyle(color: iconColor, fontWeight: FontWeight.bold, fontSize: 12),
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
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // GUEST BANNER
  // ==========================================
  Widget _buildGuestBanner(BuildContext context, AppLocalizations l10n) {
    final l10n = AppLocalizations.of(context)!;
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Determine selected index for Left NavigationRail
    final int? railIndex = widget.userId == currentUserId ? 6 : null;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F0F0F) : const Color(0xFFF9FAFB),
      appBar: _buildTopAppBar(context, isDark, l10n),
      body: Column(
        children: [
          if (currentUserId.isEmpty) _buildGuestBanner(context, l10n),
          Expanded(
            child: Row(
              children: [
                // 1. SOL MENÜ (NavigationRail)
                NavigationRail(
                  selectedIndex: railIndex,
                  onDestinationSelected: _onNavigateTab,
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

                // 2. MAIN PROFILE BODY
                Expanded(
                  child: StreamBuilder<DocumentSnapshot>(
                    stream: _userStream,
                    builder: (context, snapshot) {
                      if (isBlockedByThem) {
                          final l10n = AppLocalizations.of(context)!;
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.person_off_outlined, size: 80, color: Colors.grey.shade400),
                              const SizedBox(height: 16),
                              Text(l10n.userNotFound, style: GoogleFonts.outfit(fontSize: 20, color: Colors.grey.shade600)),
                            ],
                          ),
                        );
                      }

                      if (isBlocked) {
                          final l10n = AppLocalizations.of(context)!;
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(color: Colors.red.shade50, shape: BoxShape.circle),
                                child: Icon(Icons.block, size: 60, color: Colors.red.shade400),
                              ),
                              const SizedBox(height: 24),
                              Text(l10n.youBlockedThisUser, style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 32),
                              OutlinedButton.icon(
                                onPressed: _unblockUser,
                                icon: const Icon(Icons.lock_open),
                                label: Text(l10n.unblock),
                                style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12)),
                              ),
                            ],
                          ),
                        );
                      }

                      if (!snapshot.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (!snapshot.data!.exists) {
                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.all(40),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(24),
                                  decoration: BoxDecoration(
                                    color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey.shade100,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(Icons.person_off_rounded, size: 72, color: Colors.grey.shade400),
                                ),
                                const SizedBox(height: 20),
                                Text(
                                  l10n.userNotFound,
                                  style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black87),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  l10n.userProfileNotFoundDesc,
                                  style: GoogleFonts.outfit(fontSize: 15, color: Colors.grey.shade500),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 24),
                                ElevatedButton.icon(
                                  onPressed: () => _onNavigateTab(0),
                                  icon: const Icon(Icons.home_rounded, size: 18),
                                  label: Text(l10n.anaSayfayaDon),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF6C5CE7),
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }

                      final userData = (snapshot.data?.data() as Map<String, dynamic>?) ?? {};
                      if (userData['isDeleted'] == true || userData['deleted'] == true || userData['status'] == 'deleted') {
                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.all(40),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(24),
                                  decoration: BoxDecoration(
                                    color: Colors.red.withValues(alpha: 0.08),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(Icons.no_accounts_rounded, size: 72, color: Colors.red.shade400),
                                ),
                                const SizedBox(height: 20),
                                Text(
                                  l10n.accountDeleted,
                                  style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black87),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  l10n.accountDeletedDesc,
                                  style: GoogleFonts.outfit(fontSize: 15, color: Colors.grey.shade500),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 24),
                                ElevatedButton.icon(
                                  onPressed: () => _onNavigateTab(0),
                                  icon: const Icon(Icons.home_rounded, size: 18),
                                  label: Text(l10n.anaSayfayaDon),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF6C5CE7),
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }

                      final stats = (userData['stats'] as Map<String, dynamic>?) ?? {};
                      final badges = BadgeHelper.calculateBadges(stats, l10n, userData);

                      // Robust author name extraction
                      final rawName = userData['name']?.toString().trim() ?? '';
                      final rawDisplayName = userData['displayName']?.toString().trim() ?? '';
                      final rawFullName = userData['fullName']?.toString().trim() ?? '';
                      final rawUsername = userData['username']?.toString().trim() ?? '';
                      final rawEmail = userData['email']?.toString().trim() ?? '';

                      // Invalid name patterns to filter out
                      bool isValidName(String n) {
                        if (n.isEmpty) return false;
                        final lower = n.toLowerCase();
                        return lower != 'user' && lower != 'users' &&
                               lower != 'anonim' && lower != 'anonymous' &&
                               lower != 'null' && lower != 'bir kullanıcı' &&
                               lower != 'okur';
                      }

                      final String authorName = isValidName(rawName)
                          ? rawName
                          : isValidName(rawDisplayName)
                              ? rawDisplayName
                              : isValidName(rawFullName)
                                  ? rawFullName
                                  : (rawUsername.isNotEmpty && rawUsername != '@new_user' && rawUsername != '@okur')
                                      ? rawUsername.replaceAll('@', '')
                                      : (rawEmail.isNotEmpty && rawEmail.contains('@'))
                                          ? rawEmail.split('@')[0]
                                          : l10n.author;

                      final bio = (userData['bio'] ?? userData['about'] ?? '') as String;
                      final avatar = (userData['profilePic'] ??
                              userData['photoURL'] ??
                              userData['photoUrl'] ??
                              userData['profileImageUrl'] ??
                              userData['avatarUrl'] ??
                              userData['avatar'] ??
                              '')
                          .toString();

                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        WebUrlHelper.setProfileSeo(
                          name: authorName,
                          bio: bio,
                          avatarUrl: avatar,
                          userId: widget.userId,
                        );
                      });

                      return SingleChildScrollView(
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 1440),
                            child: Column(
                              children: [
                                // 1. Cinematic Header
                                _buildCinematicHeader(context, userData, stats, authorName, avatar, isDark, l10n),

                                // 2. Content Area
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // Left Panel: About, Stats, Level, Story DNA & Badges
                                      _buildProfileLeftPanel(userData, stats, badges, isDark, l10n),
                                      const SizedBox(width: 36),

                                      // Right Panel: Tabs Content
                                      Expanded(
                                        child: Column(
                                          children: [
                                            _buildWebTabs(l10n, isDark),
                                            const SizedBox(height: 24),
                                            _buildTabContent(stats, badges, userData),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // 1. CINEMATIC HEADER
  // ==========================================
  Widget _buildCinematicHeader(
    BuildContext context,
    Map<String, dynamic> userData,
    Map<String, dynamic> stats,
    String authorName,
    String avatarUrl,
    bool isDark,
    AppLocalizations l10n,
  ) {
    final String bannerUrl = userData['bannerUrl'] ??
        userData['coverPic'] ??
        "https://images.unsplash.com/photo-1541339907198-e08759df9a13?q=80&w=2070";

    final rawUsername = userData['username']?.toString().trim() ?? '';
    final rawName = userData['name']?.toString().trim() ?? '';
    final rawEmail = userData['email']?.toString().trim() ?? '';
    String cleanUsername;
    if (rawUsername.isNotEmpty && rawUsername != '@new_user' && rawUsername != '@okur' && !rawUsername.contains('user_')) {
      cleanUsername = rawUsername.replaceAll('@', '');
    } else if (rawName.isNotEmpty && rawName.toLowerCase() != 'user' && rawName != 'Okur' && !rawName.startsWith('user_')) {
      cleanUsername = rawName.toLowerCase().replaceAll(' ', '');
    } else if (rawEmail.isNotEmpty) {
      cleanUsername = rawEmail.split('@').first.toLowerCase();
    } else {
      cleanUsername = 'okur${widget.userId.length >= 4 ? widget.userId.substring(widget.userId.length - 4) : widget.userId}';
    }

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Banner Image
        SizedBox(
          height: 340,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                bannerUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: isDark
                          ? [const Color(0xFF1E1B4B), const Color(0xFF0F0F0F)]
                          : [Colors.indigo.shade100, const Color(0xFFF9FAFB)],
                    ),
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.2),
                      isDark ? const Color(0xFF0F0F0F) : const Color(0xFFF9FAFB),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        // Top Breadcrumbs
        Positioned(
          top: 24,
          left: 48,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.white24),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                InkWell(
                  onTap: () => _onNavigateTab(0),
                  child: Text(l10n.yazarlar, style: GoogleFonts.outfit(color: Colors.white70, fontSize: 13)),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Icon(Icons.chevron_right_rounded, color: Colors.white60, size: 16),
                ),
                Text(
                  authorName,
                  style: GoogleFonts.outfit(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),

        // Avatar & Identity Overlay
        Positioned(
          bottom: -50,
          left: 48,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isDark ? const Color(0xFF0F0F0F) : const Color(0xFFF9FAFB),
                    width: 4,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.25),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: AuthorAvatar(
                  name: authorName,
                  imageUrl: avatarUrl,
                  radius: 72,
                  showName: false,
                ),
              ),
              const SizedBox(width: 24),
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          authorName,
                          style: GoogleFonts.outfit(
                            fontSize: 34,
                            fontWeight: FontWeight.w800,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                        const SizedBox(width: 10),
                        UserBadgeWidget(userData: userData, iconSize: 26),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "@$cleanUsername",
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: isDark ? Colors.white60 : Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Actions Row (Follow, Subscribe, Message, Share, More)
        Positioned(
          bottom: 16,
          right: 48,
          child: Row(
            children: [
              if (currentUserId.isNotEmpty && currentUserId != widget.userId) ...[
                // Follow Button
                ElevatedButton.icon(
                  onPressed: _toggleFollow,
                  icon: Icon(isFollowing ? Icons.check_rounded : Icons.person_add_rounded, size: 16),
                  label: Text(isFollowing ? l10n.following : l10n.follow),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isFollowing
                        ? (isDark ? Colors.white12 : Colors.grey.shade300)
                        : const Color(0xFF6C5CE7),
                    foregroundColor: isFollowing
                        ? (isDark ? Colors.white : Colors.black87)
                        : Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    textStyle: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 10),

                // Author Subscription Button (Only visible if author subscription is enabled)
                if (userData['isSubscribedAuthor'] == true) ...[
                  ElevatedButton.icon(
                    onPressed: () => _showSubscribeDialog(userData),
                    icon: Icon(isSubscribedToWriter ? Icons.verified_rounded : Icons.stars_rounded, size: 16),
                    label: Text(isSubscribedToWriter ? l10n.subscribed.toUpperCase() : l10n.subscribe),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isSubscribedToWriter
                          ? Colors.amber.withValues(alpha: 0.2)
                          : Colors.amber.shade700,
                      foregroundColor: isSubscribedToWriter ? Colors.amber : Colors.white,
                      elevation: 0,
                      side: isSubscribedToWriter ? const BorderSide(color: Colors.amber) : null,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      textStyle: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(width: 10),
                ],

                // Message Button
                _buildHeaderActionButton(
                  icon: Icons.chat_bubble_outline_rounded,
                  label: l10n.messagesTab.toUpperCase(),
                  isDark: isDark,
                  onTap: () => _openChat(userData),
                ),
                const SizedBox(width: 10),
              ],

              // Share Button
              _buildHeaderActionButton(
                icon: Icons.share_outlined,
                label: l10n.share,
                isDark: isDark,
                onTap: _copyLink,
              ),

              if (currentUserId.isNotEmpty && currentUserId != widget.userId) ...[
                const SizedBox(width: 10),
                PopupMenuButton<String>(
                  onSelected: (val) {
                    if (val == 'block') _toggleBlock(userData);
                    if (val == 'report') _showReportDialog();
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'block',
                      child: Row(
                        children: [
                          Icon(isBlocked ? Icons.lock_open : Icons.block, color: isBlocked ? Colors.green : Colors.red, size: 18),
                          const SizedBox(width: 10),
                          Text(isBlocked ? l10n.unblock : l10n.blockUser),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: 'report',
                      child: Row(
                        children: [
                          const Icon(Icons.report_problem_outlined, color: Colors.orange, size: 18),
                          const SizedBox(width: 10),
                          Text(l10n.reportUser),
                        ],
                      ),
                    ),
                  ],
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: isDark ? Colors.white12 : Colors.black12),
                    ),
                    child: Icon(Icons.more_vert, color: isDark ? Colors.white : Colors.black87, size: 18),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHeaderActionButton({
    required IconData icon,
    required String label,
    required bool isDark,
    required VoidCallback onTap,
  }) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 16),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.05),
        foregroundColor: isDark ? Colors.white : Colors.black87,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: isDark ? Colors.white12 : Colors.black12),
        ),
        textStyle: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.w600),
      ),
    );
  }

  // ==========================================
  // 2. LEFT SIDEBAR PANEL
  // ==========================================
  Widget _buildProfileLeftPanel(
    Map<String, dynamic> userData,
    Map<String, dynamic> stats,
    List<dynamic> badges,
    bool isDark,
    AppLocalizations l10n,
  ) {
    final int xp = ((stats['xp'] as num?) ?? 0).toInt();
    final readerLevel = ReaderLevel.fromXp(xp);
    final double progress = ReaderLevel.progressToNext(xp);
    final String levelTitle = l10n.localeName == 'tr' ? readerLevel.nameTr : readerLevel.name;
    final levelColor = Color(readerLevel.color);

    return SizedBox(
      width: 360,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 70),

          // Level Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? [const Color(0xFF1E1B4B), const Color(0xFF13141F)]
                    : [const Color(0xFFEEF2FF), Colors.white],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: levelColor.withValues(alpha: 0.4),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    ReaderLevelBadge(
                      xp: xp,
                      size: 40,
                      showLabel: false,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: levelColor.withValues(alpha: 0.15),
                        ),
                        child: Icon(Icons.military_tech_rounded, color: levelColor, size: 22),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "$levelTitle (Lv. ${readerLevel.level})",
                            style: GoogleFonts.outfit(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : Colors.black87,
                            ),
                          ),
                          Text(
                            "$xp XP • ${l10n.level} ${readerLevel.level + 1} (%${(progress * 100).toInt()})",
                            style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 6,
                    backgroundColor: isDark ? Colors.white12 : Colors.grey.shade200,
                    valueColor: AlwaysStoppedAnimation<Color>(levelColor),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // About Section
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF13141F) : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.06),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.about,
                  style: GoogleFonts.outfit(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  (userData['bio'] != null && userData['bio'].toString().isNotEmpty)
                      ? userData['bio']
                      : l10n.noBioYet,
                  style: GoogleFonts.outfit(
                    fontSize: 13.5,
                    color: isDark ? Colors.white70 : Colors.black87,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 16),

                if (userData['location'] != null && userData['location'].toString().isNotEmpty) ...[
                  _buildMetaRow(Icons.location_on_outlined, userData['location'].toString(), isDark),
                  const SizedBox(height: 8),
                ],
                if (userData['writingStyle'] != null && userData['writingStyle'].toString().isNotEmpty) ...[
                  _buildMetaRow(Icons.edit_note_rounded, userData['writingStyle'].toString(), isDark),
                  const SizedBox(height: 8),
                ],
                if (userData['genres'] != null && (userData['genres'] as List).isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: (userData['genres'] as List).map((g) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFF6C5CE7).withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: const Color(0xFF6C5CE7).withValues(alpha: 0.25)),
                        ),
                        child: Text(
                          g.toString(),
                          style: GoogleFonts.outfit(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF6C5CE7),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 8),
                ],

                if ((userData['instagram']?.toString().isNotEmpty ?? false) ||
                    (userData['twitter']?.toString().isNotEmpty ?? false) ||
                    (userData['tiktok']?.toString().isNotEmpty ?? false) ||
                    (userData['customUrl']?.toString().isNotEmpty ?? false)) ...[
                  const Divider(height: 24),
                  Row(
                    children: [
                      if (userData['instagram']?.toString().isNotEmpty ?? false)
                        _buildSocialPill(Icons.camera_alt_outlined, "Instagram", isDark),
                      if (userData['twitter']?.toString().isNotEmpty ?? false)
                        _buildSocialPill(Icons.alternate_email, "Twitter / X", isDark),
                      if (userData['tiktok']?.toString().isNotEmpty ?? false)
                        _buildSocialPill(Icons.music_note, "TikTok", isDark),
                      if (userData['customUrl']?.toString().isNotEmpty ?? false)
                        _buildSocialPill(
                          Icons.link,
                          userData['customUrlTitle']?.toString().isNotEmpty == true
                              ? userData['customUrlTitle']
                              : "Website",
                          isDark,
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Story DNA Affinity Radar (if available)
          if ((stats['genre_affinity'] as Map?)?.isNotEmpty ?? false) ...[
            StoryDnaCard(
              genreAffinity: Map<String, dynamic>.from(stats['genre_affinity'] as Map),
            ),
            const SizedBox(height: 20),
          ],

          // Stats Summary Box
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF13141F) : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.06),
              ),
            ),
            child: Column(
              children: [
                _buildStatItemRow(l10n.followers, stats['followers'] ?? 0, Icons.people_outline, isDark),
                const Divider(height: 24),
                _buildStatItemRow(l10n.following, stats['following'] ?? 0, Icons.person_add_outlined, isDark),
                const Divider(height: 24),
                _buildStatItemRow(l10n.works, stats['works'] ?? 0, Icons.auto_stories_outlined, isDark),
                const Divider(height: 24),
                _buildStatItemRow("Okunan Kelime", stats['wordsRead'] ?? stats['words'] ?? 0, Icons.text_fields_rounded, isDark),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Badges Summary
          if (badges.isNotEmpty) ...[
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF13141F) : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.06),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l10n.badgeCollection,
                        style: GoogleFonts.outfit(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      Text(
                        "${badges.where((b) => (b['level'] ?? 0) > 0).length}/${badges.length}",
                        style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: badges.map((b) {
                      final int lvl = b['level'] ?? 0;
                      final Color rankColor = BadgeHelper.getBorderColor(lvl);
                      return Tooltip(
                        message: "${b['name']} (${BadgeHelper.getLevelName(lvl, l10n)})",
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: lvl > 0 ? rankColor.withValues(alpha: 0.12) : (isDark ? Colors.white10 : Colors.grey.shade100),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: lvl > 0 ? rankColor : (isDark ? Colors.white12 : Colors.grey.shade300),
                              width: 1.5,
                            ),
                          ),
                          child: Icon(
                            lvl > 0 ? (b['icon'] as IconData?) : Icons.lock_outline_rounded,
                            color: lvl > 0 ? rankColor : Colors.grey,
                            size: 20,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 20),
          const WebNativeAdWidget.sidebar(),
        ],
      ),
    );
  }

  Widget _buildMetaRow(IconData icon, String text, bool isDark) {
    return Row(
      children: [
        Icon(icon, size: 15, color: Colors.grey),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.outfit(fontSize: 12.5, color: isDark ? Colors.white70 : Colors.black87),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildSocialPill(IconData icon, String tooltip, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Tooltip(
        message: tooltip,
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.04),
            shape: BoxShape.circle,
            border: Border.all(color: isDark ? Colors.white12 : Colors.black12),
          ),
          child: Icon(icon, size: 16, color: isDark ? Colors.white70 : Colors.black87),
        ),
      ),
    );
  }

  Widget _buildStatItemRow(String label, dynamic value, IconData icon, bool isDark) {
    String formattedValue = "$value";
    if (value is num) {
      if (value >= 1000000) {
        formattedValue = "${(value / 1000000).toStringAsFixed(1)}M";
      } else if (value >= 1000) {
        formattedValue = "${(value / 1000).toStringAsFixed(1)}K";
      }
    }

    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey),
        const SizedBox(width: 10),
        Text(label, style: GoogleFonts.outfit(color: isDark ? Colors.white70 : Colors.black54, fontSize: 13)),
        const Spacer(),
        Text(
          formattedValue,
          style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black87),
        ),
      ],
    );
  }

  // ==========================================
  // 3. TABS BAR & CONTENT
  // ==========================================
  Widget _buildWebTabs(AppLocalizations l10n, bool isDark) {
      final l10n = AppLocalizations.of(context)!;
    final tabs = [
      {"label": l10n.stories, "icon": Icons.auto_stories_rounded},
      {"label": l10n.boards, "icon": Icons.dashboard_outlined},
      {"label": l10n.discussionTitle, "icon": Icons.chat_bubble_outline_rounded},
      {"label": l10n.readingLists, "icon": Icons.collections_bookmark_outlined},
      {"label": l10n.achievements, "icon": Icons.emoji_events_outlined},
    ];

    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF13141F) : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.06),
        ),
      ),
      child: Row(
        children: List.generate(tabs.length, (index) {
          final isSelected = _selectedTab == index;
          return Expanded(
            child: InkWell(
              onTap: () => setState(() => _selectedTab = index),
              borderRadius: BorderRadius.circular(10),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF6C5CE7) : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      tabs[index]["icon"] as IconData,
                      size: 16,
                      color: isSelected ? Colors.white : (isDark ? Colors.white60 : Colors.black54),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      tabs[index]["label"] as String,
                      style: GoogleFonts.outfit(
                        color: isSelected ? Colors.white : (isDark ? Colors.white70 : Colors.black87),
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                        fontSize: 13.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTabContent(
    Map<String, dynamic> stats,
    List<dynamic> badges,
    Map<String, dynamic> userData,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    switch (_selectedTab) {
      case 0:
        return MyStoriesTab(userId: widget.userId);
      case 1:
        return BoardsTab(userId: widget.userId, currentUserId: currentUserId);
      case 2:
        return DiscussionsTab(userId: widget.userId, currentUserId: currentUserId);
      case 3:
        return ReadingListsTab(
          userId: widget.userId,
          currentUserId: currentUserId,
          isDark: isDark,
          userData: userData,
        );
      case 4:
        return AchievementsTab(
          userId: widget.userId,
          isDark: isDark,
          stats: stats,
          badges: List<Map<String, dynamic>>.from(badges),
        );
      default:
        return const SizedBox.shrink();
    }
  }
}
