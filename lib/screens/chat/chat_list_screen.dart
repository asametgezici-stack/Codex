import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../services/chat_service.dart';
import '../../services/message_cache_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../widgets/chat/chat_list_tabs.dart';
import '../../widgets/mobile/folio_bento.dart';
import '../../widgets/mobile/folio_buttons.dart';
import 'new_message_search_screen.dart';
import 'package:codex_app/screens/chat/tabs/channels_tab.dart';
import 'package:codex_app/screens/chat/channels/create_channel_screen.dart';

class ChatListScreen extends ConsumerStatefulWidget {
  const ChatListScreen({super.key});

  @override
  ConsumerState<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends ConsumerState<ChatListScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final ChatService _chatService = ChatService();
  final MessageCacheService _cacheService = MessageCacheService.instance;
  final ValueNotifier<List<ChatInboxEntry>> _sharedEntriesNotifier =
      ValueNotifier([]);
  StreamSubscription<QuerySnapshot>? _chatsSub;
  bool _hasLoadedRemote = false;

  int _messagesBadgeCount = 0;
  int _requestsBadgeCount = 0;
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(_handleTabSelection);
    if (currentUserId.isNotEmpty) {
      _chatService.resetUnreadMessagesCount(currentUserId);
      _initSingleInboxStream();
    }
  }

  Future<void> _initSingleInboxStream() async {
    final cached = await _cacheService.getChatSummaries();
    if (mounted && cached.isNotEmpty && _sharedEntriesNotifier.value.isEmpty) {
      _sharedEntriesNotifier.value =
          cached.map((s) => ChatInboxEntry(summary: s)).toList();
    }

    _chatsSub = _chatService.streamChats(currentUserId, limit: 60).listen(
      (snapshot) {
        final entries = snapshot.docs
            .map((doc) => ChatInboxEntry.fromFirestore(
                  doc.id,
                  doc.data() as Map<String, dynamic>,
                  currentUserId,
                ))
            .where((e) => !e.isHiddenForUser)
            .toList();

        _cacheService
            .saveChatSummaries(entries.map((e) => e.summary).toList());

        int primaryUnread = 0;
        int pendingRequests = 0;
        for (final entry in entries) {
          final s = entry.summary;
          if (s.isArchivedBy(currentUserId)) continue;
          if (s.isPendingRequestFor(currentUserId)) {
            pendingRequests += 1;
          } else {
            primaryUnread += s.unreadFor(currentUserId);
          }
        }

        _sharedEntriesNotifier.value = entries;
        if (mounted) {
          final changed = !_hasLoadedRemote ||
              _messagesBadgeCount != primaryUnread ||
              _requestsBadgeCount != pendingRequests;
          if (changed) {
            setState(() {
              _hasLoadedRemote = true;
              _messagesBadgeCount = primaryUnread;
              _requestsBadgeCount = pendingRequests;
            });
          }
        }
      },
      onError: (_) {
        if (mounted && !_hasLoadedRemote) {
          setState(() => _hasLoadedRemote = true);
        }
      },
    );
  }

  void _handleTabSelection() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabSelection);
    _tabController.dispose();
    _chatsSub?.cancel();
    _sharedEntriesNotifier.dispose();
    super.dispose();
  }

  void _updateBadgeCount(int count) {
    if (_messagesBadgeCount != count) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() => _messagesBadgeCount = count);
      });
    }
  }

  void _updateRequestsBadgeCount(int count) {
    if (_requestsBadgeCount != count) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() => _requestsBadgeCount = count);
      });
    }
  }

  Widget _buildTabLabel(FolioTokens t, String label, int badge) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Text(
            label,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),
        if (badge > 0) ...[
          const SizedBox(width: 5),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 5.5, vertical: 1.5),
            decoration: BoxDecoration(
              color: t.signalCoral,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              badge > 99 ? '99+' : '$badge',
              style: FolioTypography.mono(
                color: Colors.white,
                fontSize: 9.5,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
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
              icon: Icons.edit_square,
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
          preferredSize: const Size.fromHeight(54),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 4, 14, 8),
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
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                ),
                unselectedLabelStyle: FolioTypography.mono(
                  color: t.inkSecondary,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                tabs: [
                  Tab(
                    child: _buildTabLabel(
                        t, l10n.chatV2PrimaryTab, _messagesBadgeCount),
                  ),
                  Tab(
                    child: _buildTabLabel(
                        t, l10n.chatV2RequestsTab, _requestsBadgeCount),
                  ),
                  Tab(child: _buildTabLabel(t, l10n.channels, 0)),
                ],
              ),
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          MessagesTab(
            onUnreadCountChanged: _updateBadgeCount,
            onRequestsCountChanged: _updateRequestsBadgeCount,
            sharedEntriesListenable: _sharedEntriesNotifier,
            hasLoadedRemote: _hasLoadedRemote,
          ),
          RequestsTab(
            onUnreadCountChanged: _updateRequestsBadgeCount,
            sharedEntriesListenable: _sharedEntriesNotifier,
            hasLoadedRemote: _hasLoadedRemote,
          ),
          ChannelsTab(onUnreadCountChanged: (_) {}),
        ],
      ),
      floatingActionButton: GestureDetector(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => _tabController.index == 2
                ? const CreateChannelScreen()
                : const NewMessageSearchScreen(),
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
            boxShadow: [
              BoxShadow(
                color: t.signalCoral.withValues(alpha: 0.35),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Icon(
            _tabController.index == 2 ? Icons.add_rounded : Icons.edit_square,
            color: Colors.white,
            size: 24,
          ),
        ),
      ),
    );
  }
}
