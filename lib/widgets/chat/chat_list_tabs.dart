import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/models/chat_summary.dart';
import '../../services/chat_service.dart';
import '../../services/message_cache_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../widgets/chat/glass_chat_list_item.dart';
import '../../widgets/mobile/folio_bento.dart';
import '../../widgets/skeleton/skeleton_loaders.dart';

/// Parsed inbox item combining [ChatSummary] with denormalized `participantInfo`,
/// per-user soft-delete watermark (`deletedAtMap`), and clean request rejection state.
class ChatInboxEntry {
  final ChatSummary summary;
  final Map<String, dynamic>? otherParticipantInfo;
  final DateTime? deletedAt;
  final bool isRejected;

  const ChatInboxEntry({
    required this.summary,
    this.otherParticipantInfo,
    this.deletedAt,
    this.isRejected = false,
  });

  bool get isHiddenForUser {
    if (isRejected) return true;
    if (deletedAt != null &&
        !summary.lastMessageTimestamp.isAfter(deletedAt!)) {
      return true;
    }
    return false;
  }

  static DateTime? _parseTimestamp(dynamic raw) {
    if (raw is Timestamp) return raw.toDate();
    if (raw is int) return DateTime.fromMillisecondsSinceEpoch(raw);
    if (raw is DateTime) return raw;
    return null;
  }

  factory ChatInboxEntry.fromFirestore(
    String id,
    Map<String, dynamic> data,
    String currentUserId,
  ) {
    final summary = ChatSummary.fromFirestore(id, data);
    final otherId = summary.otherParticipantId(currentUserId);

    Map<String, dynamic>? otherInfo;
    final rawParticipantInfo = data['participantInfo'];
    if (rawParticipantInfo is Map && rawParticipantInfo[otherId] is Map) {
      otherInfo = Map<String, dynamic>.from(rawParticipantInfo[otherId] as Map);
    }

    DateTime? deletedAt;
    final rawDeletedAtMap = data['deletedAtMap'];
    if (rawDeletedAtMap is Map && rawDeletedAtMap[currentUserId] != null) {
      deletedAt = _parseTimestamp(rawDeletedAtMap[currentUserId]);
    }

    final rejectedBy = (data['rejectedBy'] as List?)
            ?.map((e) => e.toString())
            .toList() ??
        const <String>[];
    final status = data['status']?.toString() ?? '';
    final isRejected = rejectedBy.contains(currentUserId) ||
        (status == 'rejected' && summary.isPendingRequestFor(currentUserId));

    return ChatInboxEntry(
      summary: summary,
      otherParticipantInfo: otherInfo,
      deletedAt: deletedAt,
      isRejected: isRejected,
    );
  }
}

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

enum _InboxFilter { all, unread, archived }

/// Modern single-listener inbox supporting Primary DMs, Requests, Unread, Archived,
/// and instant local search with ZERO N+1 Firestore queries.
/// When [sharedEntriesListenable] is provided by [ChatListScreen], NO extra Firestore
/// listener is created — Primary, Unread, Archived, and Requests all share ONE stream.
class MessagesTab extends StatefulWidget {
  final Function(int) onUnreadCountChanged;
  final Function(int)? onRequestsCountChanged;
  final bool requestsOnly;
  final ValueListenable<List<ChatInboxEntry>>? sharedEntriesListenable;
  final bool hasLoadedRemote;

  const MessagesTab({
    super.key,
    required this.onUnreadCountChanged,
    this.onRequestsCountChanged,
    this.requestsOnly = false,
    this.sharedEntriesListenable,
    this.hasLoadedRemote = false,
  });

  @override
  State<MessagesTab> createState() => _MessagesTabState();
}

class _MessagesTabState extends State<MessagesTab> {
  final ChatService _chatService = ChatService();
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';
  final ValueNotifier<List<ChatInboxEntry>> _localEntriesNotifier =
      ValueNotifier([]);
  final MessageCacheService _cacheService = MessageCacheService.instance;
  final TextEditingController _searchController = TextEditingController();

  _InboxFilter _filter = _InboxFilter.all;
  String _searchQuery = '';
  int _lastReportedUnread = -1;
  int _lastReportedRequests = -1;

  bool get _usesSharedStream => widget.sharedEntriesListenable != null;

  @override
  void initState() {
    super.initState();
    if (!_usesSharedStream) {
      _loadCache();
    }
  }

  Future<void> _loadCache() async {
    final cached = await _cacheService.getChatSummaries();
    if (mounted && cached.isNotEmpty) {
      _localEntriesNotifier.value =
          cached.map((s) => ChatInboxEntry(summary: s)).toList();
    }
  }

  @override
  void dispose() {
    _localEntriesNotifier.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _reportCounts(List<ChatInboxEntry> all) {
    int primaryUnread = 0;
    int pendingRequests = 0;
    for (final entry in all) {
      if (entry.isHiddenForUser) continue;
      final s = entry.summary;
      if (s.isArchivedBy(currentUserId)) continue;
      if (s.isPendingRequestFor(currentUserId)) {
        pendingRequests += 1;
      } else {
        primaryUnread += s.unreadFor(currentUserId);
      }
    }
    if (primaryUnread != _lastReportedUnread) {
      _lastReportedUnread = primaryUnread;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) widget.onUnreadCountChanged(primaryUnread);
      });
    }
    if (pendingRequests != _lastReportedRequests &&
        widget.onRequestsCountChanged != null) {
      _lastReportedRequests = pendingRequests;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) widget.onRequestsCountChanged!(pendingRequests);
      });
    }
  }

  List<ChatInboxEntry> _applyFilter(List<ChatInboxEntry> all) {
    final filtered = all.where((entry) {
      if (entry.isHiddenForUser) return false;
      final s = entry.summary;
      final isReq = s.isPendingRequestFor(currentUserId);
      final isArch = s.isArchivedBy(currentUserId);
      if (widget.requestsOnly) {
        return isReq && !isArch;
      }
      if (isReq) return false;
      if (_filter == _InboxFilter.archived) return isArch;
      if (isArch) return false;
      if (_filter == _InboxFilter.unread) {
        return s.unreadFor(currentUserId) > 0;
      }
      return true;
    }).toList();

    // Sort: Pinned first, then newest activity
    filtered.sort((a, b) {
      final aPin = a.summary.isPinnedBy(currentUserId) ? 0 : 1;
      final bPin = b.summary.isPinnedBy(currentUserId) ? 0 : 1;
      if (aPin != bPin) return aPin.compareTo(bPin);
      return b.summary.lastMessageTimestamp
          .compareTo(a.summary.lastMessageTimestamp);
    });
    return filtered;
  }

  Widget _buildFilterChip({
    required FolioTokens t,
    required String label,
    required bool selected,
    required VoidCallback onTap,
    int badge = 0,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6.5),
        decoration: BoxDecoration(
          color: selected ? t.contrastBlock : t.surfaceCard,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? t.contrastBlock : t.borderSubtle,
            width: FolioMetrics.hairline,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: FolioTypography.mono(
                color: selected ? t.contrastInk : t.inkSecondary,
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (badge > 0) ...[
              const SizedBox(width: 5),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 5.5, vertical: 1),
                decoration: BoxDecoration(
                  color: t.signalCoral,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '$badge',
                  style: FolioTypography.mono(
                    color: Colors.white,
                    fontSize: 9.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildInboxBody(
    BuildContext context,
    List<ChatInboxEntry> allEntries,
    bool hasRemoteData,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    if (allEntries.isEmpty && !hasRemoteData) {
      return const SingleChildScrollView(
        child: NotificationListSkeleton(count: 6),
      );
    }

    final activeEntries =
        allEntries.where((e) => !e.isHiddenForUser).toList(growable: false);

    final archivedCount = activeEntries
        .where((e) => e.summary.isArchivedBy(currentUserId))
        .length;
    final unreadChatsCount = activeEntries
        .where((e) =>
            !e.summary.isArchivedBy(currentUserId) &&
            !e.summary.isPendingRequestFor(currentUserId) &&
            e.summary.unreadFor(currentUserId) > 0)
        .length;

    final visible = _applyFilter(activeEntries);

    return Column(
      children: [
        if (!widget.requestsOnly) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 6, 14, 6),
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: t.surfaceCard,
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                border: Border.all(
                  color: t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (v) => setState(() => _searchQuery = v.trim()),
                style: FolioTypography.body(
                  color: t.inkPrimary,
                  fontSize: 13.5,
                ),
                decoration: InputDecoration(
                  hintText: l10n.chatV2SearchChatsHint,
                  hintStyle: FolioTypography.body(
                    color: t.inkMuted,
                    fontSize: 13.5,
                  ),
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    size: 18,
                    color: t.inkMuted,
                  ),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: Icon(Icons.close_rounded,
                              size: 16, color: t.inkMuted),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _searchQuery = '');
                          },
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 9),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 2, 14, 6),
            child: Row(
              children: [
                _buildFilterChip(
                  t: t,
                  label: l10n.all,
                  selected: _filter == _InboxFilter.all,
                  onTap: () => setState(() => _filter = _InboxFilter.all),
                ),
                const SizedBox(width: 8),
                _buildFilterChip(
                  t: t,
                  label: l10n.chatV2UnreadFilter,
                  selected: _filter == _InboxFilter.unread,
                  badge: unreadChatsCount,
                  onTap: () => setState(() => _filter = _InboxFilter.unread),
                ),
                if (archivedCount > 0 || _filter == _InboxFilter.archived) ...[
                  const SizedBox(width: 8),
                  _buildFilterChip(
                    t: t,
                    label: l10n.chatV2ArchivedFilter,
                    selected: _filter == _InboxFilter.archived,
                    badge: archivedCount,
                    onTap: () =>
                        setState(() => _filter = _InboxFilter.archived),
                  ),
                ],
              ],
            ),
          ),
        ],
        Expanded(
          child: visible.isEmpty
              ? _buildFolioChatEmptyState(
                  context,
                  widget.requestsOnly ? l10n.noRequests : l10n.noMessagesYet,
                  widget.requestsOnly
                      ? Icons.mark_email_unread_outlined
                      : Icons.chat_bubble_outline_rounded,
                )
              : ListView.builder(
                  padding: const EdgeInsets.only(top: 2, bottom: 96),
                  physics: const BouncingScrollPhysics(),
                  itemCount: visible.length,
                  itemBuilder: (context, index) {
                    final entry = visible[index];
                    return GlassChatListItem(
                      key: ValueKey(entry.summary.chatId),
                      summary: entry.summary,
                      currentUserId: currentUserId,
                      searchFilter: _searchQuery,
                      participantInfo: entry.otherParticipantInfo,
                    );
                  },
                ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    if (currentUserId.isEmpty) {
      return Center(
        child: Text(
          l10n.noInternetOrStoryNotFound,
          style: FolioTypography.body(color: t.inkSecondary),
        ),
      );
    }

    if (_usesSharedStream) {
      return ValueListenableBuilder<List<ChatInboxEntry>>(
        valueListenable: widget.sharedEntriesListenable!,
        builder: (context, entries, _) {
          return _buildInboxBody(context, entries, widget.hasLoadedRemote);
        },
      );
    }

    return StreamBuilder<QuerySnapshot>(
      stream: _chatService.streamChats(currentUserId, limit: 60),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          final entries = snapshot.data!.docs
              .map((doc) => ChatInboxEntry.fromFirestore(
                    doc.id,
                    doc.data() as Map<String, dynamic>,
                    currentUserId,
                  ))
              .where((e) => !e.isHiddenForUser)
              .toList();

          _cacheService
              .saveChatSummaries(entries.map((e) => e.summary).toList());
          _reportCounts(entries);

          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _localEntriesNotifier.value = entries;
          });
        }

        return ValueListenableBuilder<List<ChatInboxEntry>>(
          valueListenable: _localEntriesNotifier,
          builder: (context, allEntries, _) {
            return _buildInboxBody(context, allEntries, snapshot.hasData);
          },
        );
      },
    );
  }
}

class RequestsTab extends StatelessWidget {
  final Function(int) onUnreadCountChanged;
  final ValueListenable<List<ChatInboxEntry>>? sharedEntriesListenable;
  final bool hasLoadedRemote;

  const RequestsTab({
    super.key,
    required this.onUnreadCountChanged,
    this.sharedEntriesListenable,
    this.hasLoadedRemote = false,
  });

  @override
  Widget build(BuildContext context) {
    return MessagesTab(
      onUnreadCountChanged: (_) {},
      onRequestsCountChanged: onUnreadCountChanged,
      requestsOnly: true,
      sharedEntriesListenable: sharedEntriesListenable,
      hasLoadedRemote: hasLoadedRemote,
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
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';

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
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) widget.onUnreadCountChanged(0);
          });
          return _buildFolioChatEmptyState(
            context,
            l10n.noMatchesYet,
            Icons.favorite_border_rounded,
          );
        }

        final entries = docs
            .map((d) => ChatInboxEntry.fromFirestore(
                  d.id,
                  d.data() as Map<String, dynamic>,
                  currentUserId,
                ))
            .where((e) => !e.isHiddenForUser)
            .toList();

        return ListView.builder(
          padding: const EdgeInsets.only(top: 6, bottom: 96),
          physics: const BouncingScrollPhysics(),
          itemCount: entries.length,
          itemBuilder: (context, index) {
            return GlassChatListItem(
              key: ValueKey(entries[index].summary.chatId),
              summary: entries[index].summary,
              currentUserId: currentUserId,
              participantInfo: entries[index].otherParticipantInfo,
            );
          },
        );
      },
    );
  }
}
