import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:cloud_firestore/cloud_firestore.dart';


import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF161522) : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          l10n.deleteAllConfirm,
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.black87,
          ),
        ),
        content: Text(
          l10n.deleteAllWarning,
          style: GoogleFonts.outfit(
            color: isDark ? Colors.white70 : Colors.black54,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel, style: TextStyle(color: isDark ? Colors.white70 : Colors.black54)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              NotificationService.deleteAllNotifications();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text(l10n.delete, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(l10n.feedbackSent), backgroundColor: Colors.green),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return const WebNotificationScreen();
    }
    final l10n = AppLocalizations.of(context)!;
    if (currentUserId.isEmpty)
      return Scaffold(body: Center(child: Text(l10n.pleaseLogin)));

    final isDark = Theme.of(context).brightness == Brightness.dark;

    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = kIsWeb || screenWidth >= 900;

    final bodyScrollView = NestedScrollView(
      headerSliverBuilder: (context, innerBoxIsScrolled) => [
        SliverAppBar(
          expandedHeight: 120.0,
          floating: false,
          pinned: true,
          stretch: true,
          backgroundColor: isDark
              ? const Color(0xFF0D0D1A).withValues(alpha: 0.9)
              : Colors.grey.shade50.withValues(alpha: 0.9),
          actions: [
            IconButton(
              icon: Icon(
                Icons.delete_sweep_outlined,
                color: isDark ? Colors.white70 : Colors.black54,
              ),
              tooltip: l10n.deleteAllConfirm,
              onPressed: _showDeleteConfirmDialog,
            ),
          ],
          flexibleSpace: FlexibleSpaceBar(
            title: Text(
              l10n.notificationsTitle,
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.w800,
                fontSize: 20,
                letterSpacing: -0.5,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            centerTitle: true,
          ),
        ),
        SliverPersistentHeader(
          pinned: true,
          delegate: _SliverAppBarDelegate(
            TabBar(
              controller: _tabController,
              indicatorColor: Colors.orangeAccent,
              labelColor: isDark ? Colors.white : Colors.black,
              unselectedLabelColor: Colors.grey,
              tabs: [
                Tab(text: l10n.all.toUpperCase()),
                Tab(text: l10n.systemAndFeedback.toUpperCase()),
              ],
            ),
            isDark,
          ),
        ),
      ],
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildNotificationList(filterTypes: [
            'like',
            'comment',
            'inline_comment',
            'follow',
            'gift',
            'chapter',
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
      backgroundColor: isDark ? const Color(0xFF0D0D1A) : Colors.grey.shade50,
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
      final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        Expanded(
          child: DefaultTabController(
            length: 2,
            child: Column(
              children: [
                TabBar(
                  labelColor: Colors.orange,
                  unselectedLabelColor: Colors.grey,
                  indicatorColor: Colors.orange,
                  labelStyle: GoogleFonts.outfit(
                      fontWeight: FontWeight.w700, fontSize: 12),
                  unselectedLabelStyle: GoogleFonts.outfit(
                      fontWeight: FontWeight.w500, fontSize: 12),
                  dividerColor: Colors.transparent,
                  tabs: [
                    Tab(text: l10n.systemMessage),
                    Tab(text: l10n.sendFeedback),
                  ],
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
      final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      children: [
        // Glassmorphic Feedback Form
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
            child: Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.06)
                    : Colors.white.withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.1)
                      : Colors.black.withValues(alpha: 0.05),
                ),
                boxShadow: [
                  BoxShadow(
                    color: isDark
                        ? Colors.black.withValues(alpha: 0.2)
                        : Colors.grey.withValues(alpha: 0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.sendFeedback,
                      style: GoogleFonts.outfit(
                          fontWeight: FontWeight.w700, fontSize: 15)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _feedbackController,
                    maxLines: 2,
                    style: GoogleFonts.outfit(fontSize: 14),
                    decoration: InputDecoration(
                      hintText: l10n.feedbackPlaceholder,
                      hintStyle: GoogleFonts.outfit(
                          color: Colors.grey, fontSize: 13),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(
                              color: isDark
                                  ? Colors.white12
                                  : Colors.grey.shade300)),
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(
                              color: isDark
                                  ? Colors.white12
                                  : Colors.grey.shade300)),
                      focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(
                              color: Colors.orange, width: 1.5)),
                      filled: true,
                      fillColor: isDark
                          ? Colors.white.withValues(alpha: 0.04)
                          : Colors.grey.shade50,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFF8C00), Color(0xFFE65100)],
                        ),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.orange.withValues(alpha: 0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed:
                            _isSendingFeedback ? null : _sendFeedback,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                        ),
                        child: _isSendingFeedback
                            ? const SizedBox(
                                height: 16,
                                width: 16,
                                child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white))
                            : Text(l10n.send,
                                style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        // User's feedback messages
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: _feedbackService.streamUserFeedback(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                return Center(child: Text(l10n.noFeedback));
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
           return const Center(child: CircularProgressIndicator());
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
        return ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: dataList.length,
          separatorBuilder: (c, i) => const Divider(height: 1),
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
                      pDate.day != cDate.day)) showHeader = true;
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
                        currentUserId: currentUserId),
                  ),
                ]);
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

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: isDark
              ? Colors.white.withValues(alpha: 0.06)
              : Colors.orange.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isDark
                ? Colors.white.withValues(alpha: 0.08)
                : Colors.orange.withValues(alpha: 0.1),
          ),
        ),
        child: Text(text,
            style: GoogleFonts.outfit(
                fontWeight: FontWeight.w700,
                color: isDark ? Colors.white70 : Colors.black54,
                fontSize: 11,
                letterSpacing: 0.5)),
      ),
    );
  }

  Widget _buildEmptyState() {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.orange.withValues(alpha: 0.08),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.orange.withValues(alpha: 0.1),
              blurRadius: 20,
              spreadRadius: 5,
            ),
          ],
        ),
        child: Icon(Icons.notifications_none_rounded,
            size: 56, color: Colors.orange.withValues(alpha: 0.3)),
      ),
      const SizedBox(height: 16),
      Text(l10n.noNotifications,
          style: GoogleFonts.outfit(
              color: isDark ? Colors.white38 : Colors.grey.shade500,
              fontWeight: FontWeight.w600,
              fontSize: 15)),
    ]));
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
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: isDark
                ? const Color(0xFF0D0D1A).withValues(alpha: 0.85)
                : Colors.grey.shade50.withValues(alpha: 0.85),
            border: Border(
              bottom: BorderSide(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.06)
                    : Colors.black.withValues(alpha: 0.03),
              ),
            ),
          ),
          child: Container(
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.06)
                  : Colors.black.withValues(alpha: 0.03),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.08)
                    : Colors.black.withValues(alpha: 0.04),
              ),
            ),
            child: _tabBar,
          ),
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return isDark != oldDelegate.isDark;
  }
}
