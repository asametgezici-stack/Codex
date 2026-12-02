import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../services/chat_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../widgets/chat/chat_list_tabs.dart';
import '../../widgets/mobile/folio_bento.dart';
import '../../widgets/mobile/folio_buttons.dart';
import 'new_message_search_screen.dart';

import 'package:codex_app/screens/chat/tabs/channels_tab.dart';
import 'package:codex_app/screens/chat/channels/create_channel_screen.dart';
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
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(_handleTabSelection);
    if (currentUserId.isNotEmpty) {
      ChatService().resetUnreadMessagesCount(currentUserId);
    }
  }

  void _handleTabSelection() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabSelection);
    _tabController.dispose();
    super.dispose();
  }

  void _updateBadgeCount(int count) {
    if (_messagesBadgeCount != count) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() => _messagesBadgeCount = count);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    if (kIsWeb) {
      return WebChatScreen(isDarkMode: isDarkMode);
    }

    final t = context.folio;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 62,
        title: Row(
          children: [
            Flexible(
              child: FolioMonoBadge(
                label: folioUpper(context, l10n.messages),
                backgroundColor: t.contrastBlock,
                textColor: t.contrastInk,
                borderColor: t.contrastBlock,
                fontSize: 13,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5.5,
                ),
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FolioIconButton(
              icon: Icons.search_rounded,
              tooltip: l10n.search,
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (c) => const NewMessageSearchScreen(),
                ),
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
            child: Container(
              height: 42,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: t.surfaceCard,
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                border: Border.all(
                  color: t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
              child: TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  color: t.contrastBlock,
                  borderRadius: BorderRadius.circular(11),
                ),
                labelColor: t.contrastInk,
                unselectedLabelColor: t.inkSecondary,
                labelStyle: FolioTypography.mono(
                  color: t.contrastInk,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
                unselectedLabelStyle: FolioTypography.mono(
                  color: t.inkSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                tabs: [
                  Tab(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(l10n.messages),
                        if (_messagesBadgeCount > 0) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: t.signalCoral,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              '$_messagesBadgeCount',
                              style: FolioTypography.mono(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Tab(child: Text(l10n.channels)),
                ],
              ),
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          MessagesTab(onUnreadCountChanged: _updateBadgeCount),
          ChannelsTab(onUnreadCountChanged: (_) {}),
        ],
      ),
      floatingActionButton: GestureDetector(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => _tabController.index == 0
                ? const NewMessageSearchScreen()
                : const CreateChannelScreen(),
          ),
        ),
        child: Container(
          width: 54,
          height: 54,
          decoration: BoxDecoration(
            color: t.signalCoral,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: t.contrastBlock,
              width: 1.5,
            ),
          ),
          child: Icon(
            _tabController.index == 0 ? Icons.edit_square : Icons.add_rounded,
            color: Colors.white,
            size: 24,
          ),
        ),
      ),
    );
  }
}
