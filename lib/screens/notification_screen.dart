import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';
import '../services/notification_service.dart';
import '../services/feedback_service.dart';
import '../widgets/notification/notification_tile.dart';
import '../widgets/notification/feedback_message_tile.dart';
import '../services/hive_cache_service.dart';
import 'help_support_screen.dart';

enum _NotifCategory {
  all,
  social,
  stories,
  clubs,
  economy,
  system,
  feedback,
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';
  final FeedbackService _feedbackService = FeedbackService();
  final TextEditingController _feedbackController = TextEditingController();
  bool _isSendingFeedback = false;
  bool _isMarkingAllRead = false;
  _NotifCategory _selectedCategory = _NotifCategory.all;

  // Cache-first: instant UI data
  List<Map<String, dynamic>> _cachedNotifications = [];
  bool _hasCachedData = false;
  late final Stream<QuerySnapshot>? _notificationsStream;

  @override
  void initState() {
    super.initState();
    _loadCachedNotifications();
    _notificationsStream = currentUserId.isEmpty
        ? null
        : FirebaseFirestore.instance
            .collection('users')
            .doc(currentUserId)
            .collection('notifications')
            .orderBy('timestamp', descending: true)
            .limit(50)
            .snapshots();
  }

  void _loadCachedNotifications() {
    if (currentUserId.isEmpty) return;
    final cachedList = HiveCacheService.getList(
      '${HiveCacheService.keyNotifications}$currentUserId',
      maxAgeMinutes: 60 * 24,
    );

    if (cachedList != null && mounted) {
      final processedList = cachedList.map((data) {
        if (data['timestamp'] is int) {
          data['timestamp'] =
              Timestamp.fromMillisecondsSinceEpoch(data['timestamp']);
        }
        return data;
      }).toList();

      setState(() {
        _cachedNotifications = processedList;
        _hasCachedData = true;
      });
    }
  }

  void _cacheNotifications(List<QueryDocumentSnapshot> docs) {
    if (docs.isEmpty || currentUserId.isEmpty) return;
    final latestDocs = docs.take(20).toList();
    final List<Map<String, dynamic>> serializableList = [];

    for (var doc in latestDocs) {
      final data = doc.data() as Map<String, dynamic>;
      final serializableData = Map<String, dynamic>.from(data);
      if (serializableData['timestamp'] is Timestamp) {
        serializableData['timestamp'] =
            (serializableData['timestamp'] as Timestamp).millisecondsSinceEpoch;
      }
      serializableList.add(serializableData);
    }

    HiveCacheService.putList(
      '${HiveCacheService.keyNotifications}$currentUserId',
      serializableList,
    );
  }

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  bool _matchesCategory(String rawType, _NotifCategory cat) {
    if (cat == _NotifCategory.all) return true;
    final type = rawType.toLowerCase();
    switch (cat) {
      case _NotifCategory.social:
        return type.contains('follow') ||
            type.contains('comment') && !type.contains('story') && !type.contains('chapter') && !type.contains('inline') && !type.contains('teaser') ||
            type.contains('reply') && !type.contains('feedback') && !type.contains('support') ||
            type.contains('discussion') ||
            type.contains('repost') ||
            type.contains('quote') ||
            type.contains('mention') ||
            type.contains('chat') ||
            type.contains('message') ||
            type == 'like';
      case _NotifCategory.stories:
        return type.contains('story') ||
            type.contains('chapter') ||
            type.contains('inline') ||
            type.contains('teaser') ||
            type.contains('library') ||
            type.contains('coauthor');
      case _NotifCategory.clubs:
        return type.contains('club') ||
            type.contains('channel') ||
            type.contains('sprint') ||
            type.contains('poll');
      case _NotifCategory.economy:
        return type.contains('tip') ||
            type.contains('patron') ||
            type.contains('gift') ||
            type.contains('purchase') ||
            type.contains('sub') ||
            type.contains('withdrawal') ||
            type.contains('coin') ||
            type.contains('growth') ||
            type.contains('reward');
      case _NotifCategory.system:
        return type == 'system' ||
            type == 'admin' ||
            type == 'update' ||
            type.contains('announcement') ||
            type.contains('support') ||
            type == 'feedback_reply' ||
            type.contains('security');
      case _NotifCategory.all:
      case _NotifCategory.feedback:
        return true;
    }
  }

  Future<void> _handleMarkAllRead() async {
    if (_isMarkingAllRead) return;
    setState(() => _isMarkingAllRead = true);
    try {
      await NotificationService.markAllAsRead();
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        final t = context.folio;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n.markAllReadSuccess,
              style: FolioTypography.body(color: Colors.white),
            ),
            backgroundColor: t.statusSuccess,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isMarkingAllRead = false);
    }
  }

  void _showDeleteConfirmDialog() {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        title: Text(
          l10n.deleteAllConfirm,
          style: FolioTypography.display(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: t.inkPrimary,
          ),
        ),
        content: Text(
          l10n.deleteAllWarning,
          style: FolioTypography.body(
            fontSize: 14,
            height: 1.45,
            color: t.inkSecondary,
          ),
        ),
        actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              l10n.cancel,
              style: FolioTypography.body(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: t.inkMuted,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              NotificationService.deleteAllNotifications();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: t.statusDanger,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              ),
            ),
            child: Text(
              folioUpper(context, l10n.delete),
              style: FolioTypography.display(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _sendFeedback() async {
    if (_feedbackController.text.trim().isEmpty || currentUserId.isEmpty) return;
    setState(() => _isSendingFeedback = true);

    try {
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .get();
      final userData = userDoc.data();

      await _feedbackService.sendFeedback(
        message: _feedbackController.text.trim(),
        userName: userData?['name'],
        userProfilePic: userData?['profilePic'],
      );

      _feedbackController.clear();
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        final t = context.folio;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n.feedbackSent,
              style: FolioTypography.body(color: Colors.white),
            ),
            backgroundColor: t.statusSuccess,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSendingFeedback = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    if (currentUserId.isEmpty) {
      return Scaffold(
        backgroundColor: t.bgCanvas,
        body: Center(
          child: Text(
            l10n.pleaseLogin,
            style: FolioTypography.body(color: t.inkSecondary),
          ),
        ),
      );
    }

    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = kIsWeb || screenWidth >= 900;

    final content = Column(
      children: [
        // Top Header Bar
        SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
            child: Row(
              children: [
                if (Navigator.canPop(context)) ...[
                  FolioIconButton(
                    icon: Icons.arrow_back_rounded,
                    size: 40,
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 10),
                ],
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: FolioMonoBadge(
                      label: folioUpper(context, l10n.notificationsTitle),
                      backgroundColor: t.surfaceElevated,
                      textColor: t.inkPrimary,
                      borderColor: t.borderSubtle,
                      fontSize: 12,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FolioIconButton(
                  icon: Icons.done_all_rounded,
                  size: 38,
                  tooltip: l10n.markAllRead,
                  onPressed: _isMarkingAllRead ? null : _handleMarkAllRead,
                ),
                const SizedBox(width: 6),
                FolioIconButton(
                  icon: Icons.support_agent_rounded,
                  size: 38,
                  tooltip: l10n.helpSupport,
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const HelpSupportScreen(initialTabIndex: 1),
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                FolioIconButton(
                  icon: Icons.delete_sweep_outlined,
                  size: 38,
                  tooltip: l10n.deleteAllConfirm,
                  onPressed: _showDeleteConfirmDialog,
                ),
              ],
            ),
          ),
        ),

        // Single-Row Nocturnal Folio Category Filter Chips (1:1 Web Parity)
        _buildCategoryChipStrip(l10n, t),
        Divider(height: 1, color: t.borderSubtle),

        // Main Body
        Expanded(
          child: _selectedCategory == _NotifCategory.feedback
              ? _buildFeedbackView(l10n)
              : _buildNotificationStreamBody(),
        ),
      ],
    );

    return Scaffold(
      backgroundColor: t.bgCanvas,
      body: isDesktop
          ? Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 840),
                child: content,
              ),
            )
          : content,
    );
  }

  Widget _buildCategoryChipStrip(AppLocalizations l10n, FolioTokens t) {
    final chips = <(_NotifCategory, String, IconData)>[
      (_NotifCategory.all, l10n.all, Icons.notifications_rounded),
      (_NotifCategory.social, l10n.social, Icons.forum_rounded),
      (_NotifCategory.stories, l10n.stories, Icons.auto_stories_rounded),
      (_NotifCategory.clubs, l10n.bookClubs, Icons.groups_rounded),
      (
        _NotifCategory.economy,
        l10n.writerWallet,
        Icons.account_balance_wallet_rounded
      ),
      (_NotifCategory.system, l10n.systemMessage, Icons.campaign_rounded),
      (_NotifCategory.feedback, l10n.sendFeedback, Icons.support_agent_rounded),
    ];

    return SizedBox(
      height: 46,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(16, 2, 16, 10),
        itemCount: chips.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, idx) {
          final (cat, label, icon) = chips[idx];
          final isSelected = _selectedCategory == cat;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = cat),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: isSelected ? t.signalCoral : t.surfaceCard,
                borderRadius:
                    BorderRadius.circular(FolioMetrics.capsuleRadius),
                border: Border.all(
                  color: isSelected ? t.signalCoral : t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icon,
                    size: 14,
                    color: isSelected ? Colors.white : t.inkMuted,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    folioUpper(context, label),
                    style: FolioTypography.mono(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: isSelected ? Colors.white : t.inkSecondary,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildNotificationStreamBody() {
    return StreamBuilder<QuerySnapshot>(
      stream: _notificationsStream,
      builder: (context, snapshot) {
        final bool useCache =
            _selectedCategory == _NotifCategory.all && _hasCachedData;

        if (snapshot.connectionState == ConnectionState.waiting) {
          if (useCache) {
            return _buildNotificationListView(_cachedNotifications,
                isCached: true);
          }
          return const SingleChildScrollView(
              child: NotificationListSkeleton(count: 6));
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return _buildEmptyState();
        }

        final allDocs = snapshot.data!.docs;

        WidgetsBinding.instance.addPostFrameCallback((_) {
          _cacheNotifications(allDocs);
        });

        final filteredDocs = allDocs.where((doc) {
          final map = doc.data() as Map<String, dynamic>? ?? const {};
          return _matchesCategory(
            (map['type'] ?? '').toString(),
            _selectedCategory,
          );
        }).toList();

        if (filteredDocs.isEmpty) {
          return _buildEmptyState();
        }

        return _buildNotificationListView(
          filteredDocs
              .map((d) => d.data() as Map<String, dynamic>)
              .toList(),
          docs: filteredDocs,
        );
      },
    );
  }

  Widget _buildFeedbackView(AppLocalizations l10n) {
    final t = context.folio;
    return Column(
      children: [
        // Live Support Quick Bridge Card
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
          child: FolioBentoCard(
            backgroundColor: t.contrastBlock,
            borderColor: t.signalCoral.withValues(alpha: 0.35),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const HelpSupportScreen(initialTabIndex: 1),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: t.signalCoral.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.support_agent_rounded,
                      color: t.signalCoral, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.helpSupport,
                        style: FolioTypography.display(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: t.contrastInk,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.systemAndFeedback,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.body(
                          fontSize: 12,
                          color: t.contrastInk.withValues(alpha: 0.72),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(Icons.arrow_forward_ios_rounded,
                    size: 15, color: t.signalCoral),
              ],
            ),
          ),
        ),

        // Feedback Form
        Padding(
          padding: const EdgeInsets.all(16),
          child: FolioBentoCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FolioMonoBadge(
                  label: folioUpper(context, l10n.sendFeedback),
                  backgroundColor: t.signalCoral.withValues(alpha: 0.12),
                  textColor: t.signalCoral,
                  borderColor: t.signalCoral.withValues(alpha: 0.25),
                  fontSize: 11.5,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4.5,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _feedbackController,
                  maxLines: 3,
                  style: FolioTypography.body(fontSize: 14, color: t.inkPrimary),
                  decoration: InputDecoration(
                    hintText: l10n.feedbackPlaceholder,
                    hintStyle: FolioTypography.body(
                      color: t.inkMuted,
                      fontSize: 13.5,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                      borderSide: BorderSide(
                        color: t.borderSubtle,
                        width: FolioMetrics.hairline,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                      borderSide: BorderSide(
                        color: t.borderSubtle,
                        width: FolioMetrics.hairline,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                      borderSide: BorderSide(color: t.signalCoral, width: 1.4),
                    ),
                    filled: true,
                    fillColor: t.surfaceElevated,
                  ),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: FolioTactileButton(
                    label: folioUpper(context, l10n.send),
                    leadingIcon: Icons.send_rounded,
                    height: 40,
                    phase: _isSendingFeedback
                        ? FolioButtonPhase.loading
                        : FolioButtonPhase.idle,
                    onPressed: _isSendingFeedback ? null : _sendFeedback,
                  ),
                ),
              ],
            ),
          ),
        ),
        // User's feedback messages
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: _feedbackService.streamUserFeedback(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const SingleChildScrollView(
                    child: NotificationListSkeleton(count: 4));
              }
              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                return Center(
                  child: Text(
                    l10n.noFeedback,
                    style: FolioTypography.body(color: t.inkMuted),
                  ),
                );
              }
              WidgetsBinding.instance.addPostFrameCallback((_) {
                _feedbackService.markUserRepliesAsRead();
              });
              return ListView.builder(
                padding: const EdgeInsets.only(bottom: 16),
                itemCount: snapshot.data!.docs.length,
                itemBuilder: (context, index) =>
                    FeedbackMessageTile(feedback: snapshot.data!.docs[index]),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildNotificationListView(List<Map<String, dynamic>> dataList,
      {List<QueryDocumentSnapshot>? docs, bool isCached = false}) {
    final t = context.folio;
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 28),
      itemCount: dataList.length,
      itemBuilder: (context, index) {
        final data = dataList[index];
        final docId = docs != null ? docs[index].id : 'cached_$index';
        final bool isUnread = data['isRead'] != true;

        bool showHeader = index == 0;
        if (index > 0) {
          final prevData = dataList[index - 1];
          final pDate = (prevData['timestamp'] as Timestamp?)?.toDate();
          final cDate = (data['timestamp'] as Timestamp?)?.toDate();
          if (pDate != null &&
              cDate != null &&
              (pDate.year != cDate.year ||
                  pDate.month != cDate.month ||
                  pDate.day != cDate.day)) {
            showHeader = true;
          }
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (showHeader) _buildDateHeader(data['timestamp']),
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Opacity(
                opacity: isCached ? 0.6 : 1.0,
                child: Container(
                  decoration: BoxDecoration(
                    color: t.surfaceCard,
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.midRadius),
                    border: Border.all(
                      color: isUnread
                          ? t.signalCoral.withValues(alpha: 0.45)
                          : t.borderSubtle,
                      width: FolioMetrics.hairline,
                    ),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: NotificationTile(
                    data: data,
                    docId: docId,
                    currentUserId: currentUserId,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDateHeader(dynamic timestamp) {
    if (timestamp == null) return const SizedBox.shrink();
    final date = timestamp is Timestamp
        ? timestamp.toDate()
        : (timestamp is String ? DateTime.tryParse(timestamp) : null);
    if (date == null) return const SizedBox.shrink();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final dDay = DateTime(date.year, date.month, date.day);
    final l10n = AppLocalizations.of(context)!;
    String text;
    if (dDay == today) {
      text = l10n.today;
    } else if (dDay == yesterday) {
      text = l10n.yesterday;
    } else {
      try {
        text = DateFormat('dd MMM yyyy', l10n.localeName).format(date);
      } catch (_) {
        text = DateFormat('dd MMM yyyy').format(date);
      }
    }

    final t = context.folio;

    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 8),
      child: FolioMonoBadge(
        label: folioUpper(context, text),
        backgroundColor: t.surfaceElevated,
        textColor: t.inkSecondary,
        borderColor: t.borderSubtle,
      ),
    );
  }

  Widget _buildEmptyState() {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: FolioBentoCard(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  color: t.signalCoral.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: t.signalCoral.withValues(alpha: 0.28),
                    width: FolioMetrics.hairline,
                  ),
                ),
                child: Icon(
                  Icons.notifications_none_rounded,
                  size: 32,
                  color: t.signalCoral,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.noNotifications,
                textAlign: TextAlign.center,
                style: FolioTypography.display(
                  color: t.inkPrimary,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
