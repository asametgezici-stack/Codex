import 'dart:ui';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../services/chat_service.dart';
import '../../widgets/chat/chat_list_tabs.dart';
import 'new_message_search_screen.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:codex_app/screens/chat/tabs/channels_tab.dart'; // Import ChannelsTab
import 'package:codex_app/screens/chat/channels/create_channel_screen.dart'; // Import CreateChannel
import '../web/web_chat_screen.dart';

class ChatListScreen extends ConsumerStatefulWidget {
  const ChatListScreen({super.key});

  @override
  ConsumerState<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends ConsumerState<ChatListScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _messagesBadgeCount = 0;
  int _matchesBadgeCount = 0;
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(_handleTabSelection); // Listen to changes
    if (currentUserId.isNotEmpty) {
      ChatService().resetUnreadMessagesCount(currentUserId);
    }
  }

  void _handleTabSelection() {
    if (mounted) setState(() {}); // Rebuild to update FAB
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabSelection);
    _tabController.dispose();
    super.dispose();
  }

  void _updateBadgeCount(int index, int count) {
    if (index == 0) {
      if (_messagesBadgeCount != count) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) setState(() => _messagesBadgeCount = count);
        });
      }
    } else if (index == 2) {
      if (_matchesBadgeCount != count) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) setState(() => _matchesBadgeCount = count);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    if (kIsWeb) {
      return WebChatScreen(isDarkMode: isDarkMode);
    }

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        extendBodyBehindAppBar: true,
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: isDarkMode
              ? const Color(0xFF0D0D1A).withValues(alpha: 0.8)
              : Colors.grey.shade50.withValues(alpha: 0.8),
          elevation: 0,
          flexibleSpace: ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                color: isDarkMode
                    ? const Color(0xFF0D0D1A).withValues(alpha: 0.5)
                    : Colors.grey.shade50.withValues(alpha: 0.5),
              ),
            ),
          ),
          title: Text(
            l10n.messages,
            style: GoogleFonts.outfit(
              color: isDarkMode ? Colors.white : Colors.black87,
              fontWeight: FontWeight.w800,
              fontSize: 22,
              letterSpacing: -0.5,
            ),
          ),
          actions: [
            IconButton(
              icon: Icon(
                Icons.search,
                color: isDarkMode ? Colors.white70 : Colors.black87,
              ),
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (c) => const NewMessageSearchScreen())),
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(56),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(25),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      color: isDarkMode
                          ? Colors.white.withValues(alpha: 0.06)
                          : Colors.black.withValues(alpha: 0.03),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(
                        color: isDarkMode
                            ? Colors.white.withValues(alpha: 0.08)
                            : Colors.black.withValues(alpha: 0.04),
                      ),
                    ),
                    child: TabBar(
                      controller: _tabController,
                      indicator: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF7C4DFF), Color(0xFFDD2476)],
                        ),
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF7C4DFF).withValues(alpha: 0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      labelColor: Colors.white,
                      unselectedLabelColor:
                          isDarkMode ? Colors.white54 : Colors.black54,
                      labelStyle: GoogleFonts.outfit(
                          fontWeight: FontWeight.w700, fontSize: 13),
                      unselectedLabelStyle: GoogleFonts.outfit(
                          fontWeight: FontWeight.w500, fontSize: 13),
                      indicatorSize: TabBarIndicatorSize.tab,
                      dividerColor: Colors.transparent,
                      tabs: [
                        Tab(
                            child: Badge(
                                label: Text('$_messagesBadgeCount'),
                                isLabelVisible: _messagesBadgeCount > 0,
                                child: Text(l10n.messages))),
                        Tab(child: Text(l10n.channels)),
                        Tab(
                            child: Badge(
                                label: Text('$_matchesBadgeCount'),
                                isLabelVisible: _matchesBadgeCount > 0,
                                child: Text(l10n.explore))),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: isDarkMode
                  ? [const Color(0xFF0D0D1A), const Color(0xFF0A0A14)]
                  : [Colors.grey.shade50, const Color(0xFFEDEEF0)],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(top: 0),
            child: TabBarView(
              controller: _tabController,
              children: [
                MessagesTab(
                    onUnreadCountChanged: (c) => _updateBadgeCount(0, c)),
                ChannelsTab(onUnreadCountChanged: (_) {}), // Channels Tab
                MatchesTab(
                    onUnreadCountChanged: (c) => _updateBadgeCount(2, c)),
              ],
            ),
          ),
        ),
        floatingActionButton: _tabController.index == 0
            ? Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF7C4DFF), Color(0xFFDD2476)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFDD2476).withValues(alpha: 0.4),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: FloatingActionButton(
                  onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (c) => const NewMessageSearchScreen())),
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  highlightElevation: 0,
                  child: const Icon(Icons.message, color: Colors.white),
                ),
              )
            : _tabController.index == 1
                ? Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF7C4DFF), Color(0xFFDD2476)],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFDD2476).withValues(alpha: 0.4),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: FloatingActionButton(
                      onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (c) => const CreateChannelScreen())),
                      backgroundColor: Colors.transparent,
                      elevation: 0,
                      highlightElevation: 0,
                      child: const Icon(Icons.add, color: Colors.white),
                    ),
                  )
                : null, // No FAB for Matches tab
      ),
    );
  }
}
