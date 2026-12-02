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
import 'web/notification/web_notification_screen.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';
  final FeedbackService _feedbackService = FeedbackService();
  final TextEditingController _feedbackController = TextEditingController();
  bool _isSendingFeedback = false;
  
  // Cache-first: instant UI data
  List<Map<String, dynamic>> _cachedNotifications = [];
  bool _hasCachedData = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadCachedNotifications();
    NotificationService.markAllAsRead();
  }

  void _loadCachedNotifications() {
    final cachedList = HiveCacheService.getList(
      '${HiveCacheService.keyNotifications}$currentUserId',
      maxAgeMinutes: 60 * 24, // 24 hours
    );
    
    if (cachedList != null && mounted) {
      // Fix Timestamp objects from JSON integers
      final processedList = cachedList.map((data) {
        if (data['timestamp'] is int) {
          data['timestamp'] = Timestamp.fromMillisecondsSinceEpoch(data['timestamp']);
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
    if (docs.isEmpty) return;
    
    // Take latest 20 notifications for cache
    final latestDocs = docs.take(20).toList();
    final List<Map<String, dynamic>> serializableList = [];

    for (var doc in latestDocs) {
      final data = doc.data() as Map<String, dynamic>;
      final serializableData = Map<String, dynamic>.from(data);
      
      // Convert Timestamp to int for JSON serialization
      if (serializableData['timestamp'] is Timestamp) {
        serializableData['timestamp'] = (serializableData['timestamp'] as Timestamp).millisecondsSinceEpoch;
      }
      
      // Store ID separately if needed, but data usually enough for display
      serializableList.add(serializableData);
    }

    HiveCacheService.putList(
      '${HiveCacheService.keyNotifications}$currentUserId',
      serializableList,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    _feedbackController.dispose();
    super.dispose();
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
              l10n.delete.toUpperCase(),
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
    if (_feedbackController.text.trim().isEmpty) return;

    setState(() => _isSendingFeedback = true);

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
    setState(() => _isSendingFeedback = false);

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
  }

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return const WebNotificationScreen();
    }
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

    final bodyScrollView = NestedScrollView(
      headerSliverBuilder: (context, innerBoxIsScrolled) => [
        SliverAppBar(
          expandedHeight: 112.0,
          floating: false,
          pinned: true,
          stretch: true,
          backgroundColor: t.bgCanvas,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          leadingWidth: Navigator.canPop(context) ? 58 : 0,
          leading: Navigator.canPop(context)
              ? Padding(
                  padding: const EdgeInsets.only(left: 14, top: 8, bottom: 8),
                  child: FolioIconButton(
                    icon: Icons.arrow_back_rounded,
                    size: 40,
                    onPressed: () => Navigator.pop(context),
                  ),
                )
              : null,
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 14, top: 8, bottom: 8),
              child: FolioIconButton(
                icon: Icons.delete_sweep_outlined,
                size: 40,
                tooltip: l10n.deleteAllConfirm,
                onPressed: _showDeleteConfirmDialog,
              ),
            ),
          ],
          flexibleSpace: FlexibleSpaceBar(
            titlePadding: const EdgeInsetsDirectional.only(
              start: 20,
              end: 64,
              bottom: 14,
            ),
            title: FolioMonoBadge(
              label: folioUpper(context, l10n.notificationsTitle),
              backgroundColor: t.surfaceElevated,
              textColor: t.inkPrimary,
              borderColor: t.borderSubtle,
              fontSize: 12.5,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            ),
            centerTitle: false,
          ),
        ),
        SliverPersistentHeader(
          pinned: true,
          delegate: _SliverAppBarDelegate(
            TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                color: t.contrastBlock,
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius - 2),
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              indicatorPadding: const EdgeInsets.all(4),
              dividerColor: Colors.transparent,
              labelColor: t.contrastInk,
              unselectedLabelColor: t.inkMuted,
              labelStyle: FolioTypography.mono(
                color: t.contrastInk,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.9,
              ),
              unselectedLabelStyle: FolioTypography.mono(
                color: t.inkMuted,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.9,
              ),
              tabs: [
                Tab(text: l10n.all.toUpperCase()),
                Tab(text: l10n.systemAndFeedback.toUpperCase()),
              ],
            ),
            context.isDarkFolio,
          ),
        ),
      ],
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildNotificationList(filterTypes: [
            'like',
            'like_comment',
            'comment',
            'inline_comment',
            'follow',
            'gift',
            'gift_chapter',
            'chapter',
            'new_chapter',
            'new_story',
            'mention',
            'co_author_invite',
            'chat',
            'social_interaction',
            'social_reply',
            'story_like',
            'library_add'
          ], useIncludeFilter: true),
          _buildSystemTabWithFeedback(l10n),
        ],
      ),
    );

    return Scaffold(
      backgroundColor: t.bgCanvas,
      body: isDesktop
          ? Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 840),
                child: bodyScrollView,
              ),
            )
          : bodyScrollView,
    );
  }

  Widget _buildSystemTabWithFeedback(AppLocalizations l10n) {
    final t = context.folio;
    return Column(
      children: [
        Expanded(
          child: DefaultTabController(
            length: 2,
            child: Column(
              children: [
                Container(
                  color: t.bgCanvas,
                  child: TabBar(
                    labelColor: t.signalCoral,
                    unselectedLabelColor: t.inkMuted,
                    indicatorColor: t.signalCoral,
                    indicatorWeight: 2,
                    labelStyle: FolioTypography.mono(
                      color: t.signalCoral,
                      fontWeight: FontWeight.w700,
                      fontSize: 11,
                      letterSpacing: 0.8,
                    ),
                    unselectedLabelStyle: FolioTypography.mono(
                      color: t.inkMuted,
                      fontWeight: FontWeight.w500,
                      fontSize: 11,
                      letterSpacing: 0.8,
                    ),
                    dividerColor: t.borderSubtle,
                    tabs: [
                      Tab(text: l10n.systemMessage.toUpperCase()),
                      Tab(text: l10n.sendFeedback.toUpperCase()),
                    ],
                  ),
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      // System Notifications List
                      _buildNotificationList(filterTypes: [
                        'system',
                        'admin',
                        'update',
                        'feedback_reply'
                      ], useIncludeFilter: true),

                      // Feedback Form & History
                      _buildFeedbackView(l10n),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFeedbackView(AppLocalizations l10n) {
    final t = context.folio;
    return Column(
      children: [
        // Feedback Form
        Padding(
          padding: const EdgeInsets.all(16),
          child: FolioBentoCard(
            padding: const EdgeInsets.all(18),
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
                    label: l10n.send.toUpperCase(),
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
                return const SingleChildScrollView(child: NotificationListSkeleton(count: 4));
              }
              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                return Center(
                  child: Text(
                    l10n.noFeedback,
                    style: FolioTypography.body(color: t.inkMuted),
                  ),
                );
              }
              _feedbackService.markUserRepliesAsRead();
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

  Widget _buildNotificationList(
      {List<String>? filterTypes, bool useIncludeFilter = false}) {
    var query = FirebaseFirestore.instance
        .collection('users')
        .doc(currentUserId)
        .collection('notifications')
        .orderBy('timestamp', descending: true)
        .limit(50);

    if (filterTypes != null && filterTypes.isNotEmpty) {
      if (useIncludeFilter) {
        query = query.where('type', whereIn: filterTypes);
      } else {
        query = query.where('type', whereNotIn: filterTypes);
      }
    }

    return StreamBuilder<QuerySnapshot>(
      stream: query.snapshots(),
      builder: (context, snapshot) {
        // Use cached data while Firestore is loading (Only for 'All' tab and if no filter applied or basic filters)
        bool useCache = (filterTypes?.contains('like') ?? false) && _hasCachedData;
        
        if (snapshot.connectionState == ConnectionState.waiting) {
           if (useCache) {
             return _buildNotificationListView(_cachedNotifications, isCached: true);
           }
           return const SingleChildScrollView(child: NotificationListSkeleton(count: 6));
        }
        
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return _buildEmptyState();
        }

        final docs = snapshot.data!.docs;
        
        // Cache the 'All' notifications (roughly approximated by check)
        if (useCache || (filterTypes?.contains('like') ?? false)) {
            _cacheNotifications(docs);
        }

        return _buildNotificationListView(
            docs.map((d) => d.data() as Map<String, dynamic>).toList(), 
            docs: docs
        );
      },
    );
  }

  Widget _buildNotificationListView(List<Map<String, dynamic>> dataList, {List<QueryDocumentSnapshot>? docs, bool isCached = false}) {
    final t = context.folio;
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: dataList.length,
      separatorBuilder: (c, i) => Divider(
        height: 1,
        color: t.borderSubtle,
      ),
      itemBuilder: (context, index) {
        final data = dataList[index];
        final docId = docs != null ? docs[index].id : 'cached_$index';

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
            Opacity(
              opacity: isCached ? 0.6 : 1.0, // Visual cue for cached data
              child: NotificationTile(
                data: data,
                docId: docId,
                currentUserId: currentUserId,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDateHeader(dynamic timestamp) {
    if (timestamp == null) return const SizedBox.shrink();
    final date = (timestamp as Timestamp).toDate();
    final now = DateTime.now();
    final l10n = AppLocalizations.of(context)!;
    String text = (date.year == now.year &&
            date.month == now.month &&
            date.day == now.day)
        ? l10n.today
        : (date.year == now.year &&
                date.month == now.month &&
                date.day == now.day - 1)
            ? l10n.yesterday
            : DateFormat('dd MMM yyyy').format(date);

    final t = context.folio;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: FolioMonoBadge(
        label: text.toUpperCase(),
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

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate(this._tabBar, this.isDark);

  final TabBar _tabBar;
  final bool isDark;

  @override
  double get minExtent => _tabBar.preferredSize.height + 16;
  @override
  double get maxExtent => _tabBar.preferredSize.height + 16;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    final t = context.folio;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: t.bgCanvas,
        border: Border(
          bottom: BorderSide(
            color: t.borderSubtle,
            width: FolioMetrics.hairline,
          ),
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          border: Border.all(
            color: t.borderSubtle,
            width: FolioMetrics.hairline,
          ),
        ),
        child: _tabBar,
      ),
    );
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return isDark != oldDelegate.isDark;
  }
}
