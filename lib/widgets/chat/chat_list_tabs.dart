import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/chat_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../widgets/chat/glass_chat_list_item.dart';
import '../../widgets/mobile/folio_bento.dart';
import '../../widgets/skeleton/skeleton_loaders.dart';
import '../../services/message_cache_service.dart';
import 'package:codex_app/models/chat_summary.dart';

Widget _buildFolioChatEmptyState(
  BuildContext context,
  String text,
  IconData icon,
) {
  final t = context.folio;
  return Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: FolioBentoCard(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: t.signalCoral.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: t.signalCoral.withValues(alpha: 0.25),
                ),
              ),
              child: Icon(
                icon,
                size: 30,
                color: t.signalCoral,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              text,
              textAlign: TextAlign.center,
              style: FolioTypography.body(
                color: t.inkSecondary,
                fontSize: 15,
                fontWeight: FontWeight.w600,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class MessagesTab extends StatefulWidget {
  final Function(int) onUnreadCountChanged;
  const MessagesTab({super.key, required this.onUnreadCountChanged});

  @override
  State<MessagesTab> createState() => _MessagesTabState();
}

class _MessagesTabState extends State<MessagesTab> {
  final ChatService _chatService = ChatService();
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";
  final ValueNotifier<List<ChatSummary>> _summariesNotifier = ValueNotifier([]);
  final MessageCacheService _cacheService = MessageCacheService.instance;

  @override
  void initState() {
    super.initState();
    _loadCache();
  }

  Future<void> _loadCache() async {
    final cached = await _cacheService.getChatSummaries();
    if (mounted) _summariesNotifier.value = cached;
  }

  @override
  void dispose() {
    _summariesNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (currentUserId.isEmpty) {
      return Center(
        child: Text(
          l10n.noInternetOrStoryNotFound,
          style: FolioTypography.body(color: context.folio.inkSecondary),
        ),
      );
    }

    return StreamBuilder<QuerySnapshot>(
      stream: _chatService.streamChats(currentUserId),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          final List<ChatSummary> summaries = snapshot.data!.docs
              .map((doc) => ChatSummary.fromFirestore(
                  doc.id, doc.data() as Map<String, dynamic>))
              .toList();

          // Update Cache
          _cacheService.saveChatSummaries(summaries);

          // Update Notifier
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _summariesNotifier.value = summaries;
          });
        }

        return ValueListenableBuilder<List<ChatSummary>>(
          valueListenable: _summariesNotifier,
          builder: (context, summaries, child) {
            if (summaries.isEmpty && !snapshot.hasData) {
              return const SingleChildScrollView(
                child: NotificationListSkeleton(count: 6),
              );
            }
            if (summaries.isEmpty) {
              final l10n = AppLocalizations.of(context)!;
              return _buildFolioChatEmptyState(
                context,
                l10n.noMessagesYet,
                Icons.chat_bubble_outline_rounded,
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.only(top: 6, bottom: 96),
              physics: const BouncingScrollPhysics(),
              itemCount: summaries.length,
              itemBuilder: (context, index) {
                final summary = summaries[index];
                return GlassChatListItem(
                  chatId: summary.chatId,
                  currentUserId: currentUserId,
                  lastMessage: summary.lastMessage,
                  lastMessageTimestamp:
                      Timestamp.fromDate(summary.lastMessageTimestamp),
                  onUnreadCountChanged: widget.onUnreadCountChanged,
                  relationCheck: _chatService.isMutualFollow,
                );
              },
            );
          },
        );
      },
    );
  }
}

class RequestsTab extends StatefulWidget {
  final Function(int) onUnreadCountChanged;
  const RequestsTab({super.key, required this.onUnreadCountChanged});

  @override
  State<RequestsTab> createState() => _RequestsTabState();
}

class _RequestsTabState extends State<RequestsTab> {
  final ChatService _chatService = ChatService();
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (currentUserId.isEmpty) {
      return Center(
        child: Text(
          l10n.noInternetOrStoryNotFound,
          style: FolioTypography.body(color: context.folio.inkSecondary),
        ),
      );
    }

    return StreamBuilder<QuerySnapshot>(
      stream: _chatService.streamChats(currentUserId),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const SingleChildScrollView(
            child: NotificationListSkeleton(count: 5),
          );
        }
        final docs = snapshot.data!.docs;
        if (docs.isEmpty) {
          final l10n = AppLocalizations.of(context)!;
          widget.onUnreadCountChanged(0);
          return _buildFolioChatEmptyState(
            context,
            l10n.noRequests,
            Icons.mark_email_unread_outlined,
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.only(top: 6, bottom: 96),
          physics: const BouncingScrollPhysics(),
          itemCount: docs.length,
          itemBuilder: (context, index) {
            final data = docs[index].data() as Map<String, dynamic>;
            final chatId = docs[index].id;
            return GlassChatListItem(
              chatId: chatId,
              currentUserId: currentUserId,
              lastMessage: data['lastMessage'] ?? "",
              lastMessageTimestamp: data['lastMessageTimestamp'] as Timestamp?,
              onUnreadCountChanged: widget.onUnreadCountChanged,
              relationCheck: _chatService.isRequest,
            );
          },
        );
      },
    );
  }
}

class MatchesTab extends StatefulWidget {
  final Function(int) onUnreadCountChanged;
  const MatchesTab({super.key, required this.onUnreadCountChanged});

  @override
  State<MatchesTab> createState() => _MatchesTabState();
}

class _MatchesTabState extends State<MatchesTab> {
  final ChatService _chatService = ChatService();
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (currentUserId.isEmpty) {
      return Center(
        child: Text(
          l10n.noInternetOrStoryNotFound,
          style: FolioTypography.body(color: context.folio.inkSecondary),
        ),
      );
    }

    return StreamBuilder<QuerySnapshot>(
      stream: _chatService.streamChats(currentUserId, isMatch: true),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const SingleChildScrollView(
            child: NotificationListSkeleton(count: 5),
          );
        }
        final docs = snapshot.data!.docs;
        if (docs.isEmpty) {
          final l10n = AppLocalizations.of(context)!;
          widget.onUnreadCountChanged(0);
          return _buildFolioChatEmptyState(
            context,
            l10n.noMatchesYet,
            Icons.favorite_border_rounded,
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.only(top: 6, bottom: 96),
          physics: const BouncingScrollPhysics(),
          itemCount: docs.length,
          itemBuilder: (context, index) {
            final data = docs[index].data() as Map<String, dynamic>;
            final chatId = docs[index].id;
            return GlassChatListItem(
              chatId: chatId,
              currentUserId: currentUserId,
              lastMessage: data['lastMessage'] ?? "",
              lastMessageTimestamp: data['lastMessageTimestamp'] as Timestamp?,
              onUnreadCountChanged: widget.onUnreadCountChanged,
              relationCheck: (_, __) => Future.value(true),
              isMatchTab: true,
            );
          },
        );
      },
    );
  }
}
