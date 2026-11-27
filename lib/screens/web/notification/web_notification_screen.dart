import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../../../services/notification_service.dart';
import '../../../services/feedback_service.dart';
import '../../../utils/web_url_helper.dart';
import '../../../providers/locale_provider.dart';
import '../../../providers/theme_mode_provider.dart';
import '../../../widgets/auth/login_dialog.dart';
import '../widgets/web_footer.dart';
import '../web_main_screen.dart';
import '../leaderboard/web_leaderboard_screen.dart';
import '../profile/web_public_profile_screen.dart';
import '../story_detail/web_story_detail_screen.dart';
import '../story_detail/web_reading_screen.dart';
import '../discussion/web_discussion_detail_screen.dart';

class WebNotificationScreen extends ConsumerStatefulWidget {
  const WebNotificationScreen({super.key});

  @override
  ConsumerState<WebNotificationScreen> createState() => _WebNotificationScreenState();
}

class _WebNotificationScreenState extends ConsumerState<WebNotificationScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _feedbackController = TextEditingController();
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";
  final FeedbackService _feedbackService = FeedbackService();
  bool _isSendingFeedback = false;

  late final Stream<DocumentSnapshot>? _userStream = currentUserId.isNotEmpty
      ? FirebaseFirestore.instance.collection('users').doc(currentUserId).snapshots()
      : null;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    if (currentUserId.isNotEmpty) {
      NotificationService.markAllAsRead();
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        final activeLocale = ref.read(localeProvider) ?? Localizations.localeOf(context);
        WebUrlHelper.setSeo(
          title: l10n.notifications,
          description: l10n.notificationsSeoDesc,
          keywords: ["Codex", l10n.notifications, l10n.messagesTab, "notifications"],
          path: "/notifications",
          langCode: activeLocale.languageCode,
        );
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    _feedbackController.dispose();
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
          onPressed: () {
            WebUrlHelper.setUrl('/leaderboard');
            Navigator.push(context, MaterialPageRoute(builder: (c) => const WebLeaderboardScreen())).then((_) {
              WebUrlHelper.setUrl('/notifications');
            });
          },
        ),
        IconButton(
          icon: const Icon(Icons.notifications, color: Colors.orange),
          tooltip: l10n.notifications,
          onPressed: () {},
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
                          constraints: const BoxConstraints(maxWidth: 1100),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 36),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Breadcrumb & Header
                                _buildHeader(isDark, l10n),
                                const SizedBox(height: 28),

                                // Tabs & Actions
                                _buildTabsBar(isDark, l10n),
                                const SizedBox(height: 28),

                                // Content Area
                                if (currentUserId.isEmpty)
                                  _buildLoginRequired(l10n, isDark)
                                else
                                  SizedBox(
                                    height: 700,
                                    child: TabBarView(
                                      controller: _tabController,
                                      children: [
                                        _buildNotificationsList(isDark, l10n),
                                        _buildFeedbackSection(isDark, l10n),
                                      ],
                                    ),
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
            child: const Icon(Icons.notifications_active_rounded, color: Colors.white, size: 32),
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
                      l10n.notifications,
                      style: GoogleFonts.outfit(fontSize: 13, color: Colors.orange, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.notifications,
                  style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.w900),
                ),
                Text(
                  l10n.notificationsSubtitle,
                  style: GoogleFonts.outfit(fontSize: 13, color: Colors.grey),
                ),
              ],
            ),
          ),
          if (currentUserId.isNotEmpty)
            OutlinedButton.icon(
              onPressed: () async {
                await NotificationService.markAllAsRead();
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.markAllReadSuccess),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              },
              icon: const Icon(Icons.done_all_rounded, size: 18),
              label: Text(l10n.markAllRead),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTabsBar(bool isDark, AppLocalizations l10n) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF13141F) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? Colors.white12 : Colors.black.withValues(alpha: 0.08)),
      ),
      child: TabBar(
        controller: _tabController,
        indicatorColor: Colors.orange,
        indicatorWeight: 3,
        labelColor: Colors.orange,
        unselectedLabelColor: Colors.grey,
        labelStyle: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 14),
        tabs: [
          Tab(
            icon: const Icon(Icons.notifications_none_rounded, size: 20),
            text: l10n.notifications,
          ),
          Tab(
            icon: const Icon(Icons.support_agent_rounded, size: 20),
            text: l10n.supportAndFeedback,
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationsList(bool isDark, AppLocalizations l10n) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .collection('notifications')
          .orderBy('timestamp', descending: true)
          .limit(50)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(color: Colors.orange));
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.notifications_off_outlined, size: 64, color: Colors.grey.withValues(alpha: 0.5)),
                const SizedBox(height: 16),
                Text(
                  l10n.noNotificationsYet,
                  style: GoogleFonts.outfit(fontSize: 16, color: Colors.grey),
                ),
              ],
            ),
          );
        }

        final docs = snapshot.data!.docs;

        return Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF13141F) : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: isDark ? Colors.white12 : Colors.black.withValues(alpha: 0.08)),
          ),
          child: ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: docs.length,
            separatorBuilder: (_, __) => Divider(height: 1, color: isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.05)),
            itemBuilder: (context, index) {
              final doc = docs[index];
              final data = doc.data() as Map<String, dynamic>;
              final String type = data['type'] ?? 'info';
              final String title = data['title'] ?? '';
              final String body = data['body'] ?? data['message'] ?? '';
              final bool isRead = data['isRead'] == true;
              final Timestamp? ts = data['timestamp'] as Timestamp?;
              final timeStr = ts != null ? timeago.format(ts.toDate()) : '';

              IconData iconData = Icons.notifications_rounded;
              Color iconColor = Colors.orange;

              if (type == 'like') {
                iconData = Icons.favorite_rounded;
                iconColor = Colors.redAccent;
              } else if (type == 'comment') {
                iconData = Icons.comment_rounded;
                iconColor = Colors.blueAccent;
              } else if (type == 'follow') {
                iconData = Icons.person_add_rounded;
                iconColor = Colors.green;
              } else if (type == 'chapter' || type == 'story') {
                iconData = Icons.menu_book_rounded;
                iconColor = Colors.orangeAccent;
              } else if (type == 'coin' || type == 'gift') {
                iconData = Icons.diamond_rounded;
                iconColor = Colors.amber;
              }

              final String? senderId = data['senderId'] ?? data['userId'];

              return ListTile(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                tileColor: isRead ? Colors.transparent : Colors.orange.withValues(alpha: isDark ? 0.08 : 0.04),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                leading: GestureDetector(
                  onTap: (senderId != null && senderId.isNotEmpty && senderId != currentUserId)
                      ? () => _navigateToProfile(senderId)
                      : null,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: iconColor.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(iconData, color: iconColor, size: 20),
                  ),
                ),
                title: Text(
                  title.isNotEmpty ? title : body,
                  style: GoogleFonts.outfit(
                    fontWeight: isRead ? FontWeight.w500 : FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (title.isNotEmpty && body.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(body, style: GoogleFonts.outfit(fontSize: 13, color: Colors.grey)),
                      ),
                    const SizedBox(height: 4),
                    Text(timeStr, style: GoogleFonts.outfit(fontSize: 11, color: Colors.grey.shade500)),
                  ],
                ),
                trailing: !isRead
                    ? Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Colors.orange,
                          shape: BoxShape.circle,
                        ),
                      )
                    : null,
                onTap: () => _handleNotificationTap(data, doc.id),
              );
            },
          ),
        );
      },
    );
  }

  void _handleNotificationTap(Map<String, dynamic> data, String docId) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null && uid.isNotEmpty) {
      NotificationService.markAsRead(docId);
    }

    final String type = (data['type'] ?? 'info').toString().toLowerCase();
    final String? relatedId = data['relatedId']?.toString();
    final String? storyId = (data['storyId'] ??
        (['story', 'new_story', 'story_like', 'chapter', 'new_chapter', 'gift', 'library_add', 'like'].contains(type)
            ? relatedId
            : null))?.toString();
    final String? chapterId = data['chapterId']?.toString();
    final String? postId = (data['postId'] ??
        (['comment', 'social_reply', 'like_comment', 'social_interaction', 'mention', 'repost', 'forum', 'discussion', 'post'].contains(type)
            ? relatedId
            : null))?.toString();
    final String? userId = (type == 'follow'
            ? (relatedId ?? data['senderId'] ?? data['userId'])
            : (data['senderId'] ?? data['userId']))
        ?.toString();

    // 1. Follow notification -> Profile
    if (type == 'follow' && userId != null && userId.isNotEmpty) {
      _navigateToProfile(userId);
      return;
    }

    // 2. Chapter / Read Screen notification
    if (chapterId != null && chapterId.isNotEmpty && storyId != null && storyId.isNotEmpty) {
      _navigateToReading(storyId, chapterId,
          storyTitle: data['storyTitle'], chapterTitle: data['chapterTitle']);
      return;
    }

    // 3. Discussion / Forum Post notification
    if (['comment', 'social_reply', 'like_comment', 'social_interaction', 'mention', 'repost', 'forum', 'discussion', 'post'].contains(type)) {
      if (postId != null && postId.isNotEmpty) {
        _navigateToDiscussion(postId);
        return;
      }
    }

    // 4. Story Detail notification
    if (storyId != null && storyId.isNotEmpty) {
      _navigateToStory(storyId, title: data['storyTitle']);
      return;
    }

    // 5. Discussion Post fallback
    if (postId != null && postId.isNotEmpty) {
      _navigateToDiscussion(postId);
      return;
    }

    // 6. User Profile fallback
    if (userId != null && userId.isNotEmpty && userId != currentUserId) {
      _navigateToProfile(userId);
      return;
    }

    // 7. System / Admin Dialog notification
    if (type == 'system' || type == 'admin' || type == 'announcement') {
      _showSystemMessageDialog(data);
      return;
    }

    // 8. General relatedId fallback
    if (relatedId != null && relatedId.isNotEmpty) {
      if (data['chapterTitle'] != null || data['storyTitle'] != null) {
        _navigateToStory(relatedId);
      } else {
        _navigateToDiscussion(relatedId);
      }
    }
  }

  void _navigateToStory(String storyId, {String? title}) {
    WebUrlHelper.setUrl('/story?id=$storyId');
    if (title != null && title.isNotEmpty) {
      WebUrlHelper.setTitle('$title - Codex');
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (c) => WebStoryDetailScreen(
          storyId: storyId,
          storyTitle: title ?? '',
        ),
      ),
    ).then((_) {
      WebUrlHelper.setUrl('/notifications');
      WebUrlHelper.setTitle(AppLocalizations.of(context)!.notifications);
    });
  }

  void _navigateToReading(String storyId, String chapterId,
      {String? storyTitle, String? chapterTitle}) {
    WebUrlHelper.setUrl('/read?storyId=$storyId&chapterId=$chapterId');
    if (storyTitle != null && storyTitle.isNotEmpty) {
      WebUrlHelper.setTitle('$storyTitle - Codex');
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (c) => WebReadingScreen(
          storyId: storyId,
          chapterId: chapterId,
          storyTitle: storyTitle,
          chapterTitle: chapterTitle,
        ),
      ),
    ).then((_) {
      WebUrlHelper.setUrl('/notifications');
      WebUrlHelper.setTitle(AppLocalizations.of(context)!.notifications);
    });
  }

  void _navigateToDiscussion(String postId) {
    final l10n = AppLocalizations.of(context)!;
    WebUrlHelper.setUrl('/discussions?id=$postId');
    WebUrlHelper.setTitle(l10n.tartismaCodex);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (c) => WebDiscussionDetailScreen(postId: postId),
      ),
    ).then((_) {
      WebUrlHelper.replaceUrl('/notifications');
      WebUrlHelper.setTitle(l10n.notifications);
    });
  }

  void _navigateToProfile(String userId) {
    WebUrlHelper.setUrl('/user?id=$userId');
    Navigator.push(
      context,
      MaterialPageRoute(builder: (c) => WebPublicProfileScreen(userId: userId)),
    ).then((_) {
      WebUrlHelper.setUrl('/notifications');
      WebUrlHelper.setTitle(AppLocalizations.of(context)!.notifications);
    });
  }

  void _showSystemMessageDialog(Map<String, dynamic> data) {
    final l10n = AppLocalizations.of(context)!;
    final title = data['title'] ?? l10n.notifications;
    final message = data['body'] ?? data['message'] ?? data['content'] ?? '';

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Icon(Icons.campaign_rounded, color: Colors.orange),
            const SizedBox(width: 10),
            Expanded(
              child: Text(title,
                  style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
        content: Text(
          message,
          style: GoogleFonts.outfit(fontSize: 14, height: 1.4),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            child: Text(l10n.ok),
          ),
        ],
      ),
    );
  }

  Widget _buildFeedbackSection(bool isDark, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF13141F) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? Colors.white12 : Colors.black.withValues(alpha: 0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.contactCodexTeam,
            style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.contactCodexTeamDesc,
            style: GoogleFonts.outfit(fontSize: 13, color: Colors.grey),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _feedbackController,
            maxLines: 6,
            decoration: InputDecoration(
              hintText: l10n.feedbackPlaceholder,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
              filled: true,
              fillColor: isDark ? const Color(0xFF1B1C2A) : Colors.grey.shade50,
            ),
          ),
          const SizedBox(height: 18),
          ElevatedButton.icon(
            onPressed: _isSendingFeedback
                ? null
                : () async {
                    final text = _feedbackController.text.trim();
                    if (text.isEmpty) return;
                    setState(() => _isSendingFeedback = true);
                    try {
                      await _feedbackService.sendFeedback(
                        message: text,
                      );
                      _feedbackController.clear();
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(l10n.feedbackSentSuccess),
                            backgroundColor: Colors.green,
                          ),
                        );
                      }
                    } catch (e) {
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${l10n.error}: $e'), backgroundColor: Colors.red),
                        );
                      }
                    } finally {
                      if (mounted) setState(() => _isSendingFeedback = false);
                    }
                  },
            icon: _isSendingFeedback
                ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                : const Icon(Icons.send_rounded, size: 16),
            label: Text(l10n.sendFeedback),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              textStyle: GoogleFonts.outfit(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginRequired(AppLocalizations l10n, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(48),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF13141F) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? Colors.white12 : Colors.black.withValues(alpha: 0.08)),
      ),
      child: Center(
        child: Column(
          children: [
            const Icon(Icons.lock_outline_rounded, size: 54, color: Colors.orange),
            const SizedBox(height: 16),
            Text(
              l10n.loginToViewNotifications,
              style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => LoginDialog.show(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              child: Text(l10n.login, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
