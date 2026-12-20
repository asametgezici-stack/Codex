import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../../../services/admin_service.dart';
import '../../../services/feedback_service.dart';
import '../../../services/notification_service.dart';
import '../../common/codex_cached_image.dart';
import '../../skeleton/skeleton_loaders.dart';

class AdminFeedbackTab extends StatefulWidget {
  final bool canSendBulkPush;

  const AdminFeedbackTab({
    super.key,
    this.canSendBulkPush = false,
  });

  @override
  State<AdminFeedbackTab> createState() => _AdminFeedbackTabState();
}

class _AdminFeedbackTabState extends State<AdminFeedbackTab> {
  static const int _pageSize = 30;

  AppLocalizations get l10n => AppLocalizations.of(context)!;

  final FeedbackService _feedbackService = FeedbackService();
  final AdminService _adminService = AdminService();

  final List<QueryDocumentSnapshot<Map<String, dynamic>>> _docs = [];
  DocumentSnapshot<Map<String, dynamic>>? _lastDoc;
  Map<String, dynamic> _smartCfg = const {};
  bool _loading = true;
  bool _loadingMore = false;
  bool _hasMore = true;
  bool _smartActionBusy = false;

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  Future<void> _loadAll() async {
    if (mounted) {
      setState(() {
        _loading = true;
        _docs.clear();
        _lastDoc = null;
        _hasMore = true;
      });
    }
    if (widget.canSendBulkPush) {
      await _loadSmartConfig();
    }
    await _loadPage(reset: true);
  }

  Future<void> _loadSmartConfig() async {
    try {
      final snap = await FirebaseFirestore.instance
          .collection('app_config')
          .doc('smart_notifications')
          .get();
      if (mounted) {
        setState(() => _smartCfg = snap.data() ?? const {});
      }
    } catch (_) {}
  }

  Future<void> _loadPage({bool reset = false}) async {
    if (!reset && (_loadingMore || !_hasMore)) return;
    if (!reset && mounted) setState(() => _loadingMore = true);
    try {
      Query<Map<String, dynamic>> q = FirebaseFirestore.instance
          .collection('user_feedback')
          .orderBy('createdAt', descending: true);
      if (!reset && _lastDoc != null) {
        q = q.startAfterDocument(_lastDoc!);
      }
      final snap = await q.limit(_pageSize).get();
      if (!mounted) return;
      setState(() {
        if (reset) _docs.clear();
        _docs.addAll(snap.docs);
        _lastDoc = snap.docs.isNotEmpty ? snap.docs.last : _lastDoc;
        _hasMore = snap.docs.length == _pageSize;
        _loading = false;
        _loadingMore = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _loadingMore = false;
      });
    }
  }

  Future<void> _runTestPush() async {
    if (_smartActionBusy) return;
    setState(() => _smartActionBusy = true);
    try {
      await NotificationService.saveTokenToDatabase(force: true);
      final res = await _adminService.sendTestPushNotification();
      final sent = (res['sent'] as num?)?.toInt() ?? 0;
      final tokenCount = (res['tokenCount'] as num?)?.toInt() ?? 0;
      final errors = res['errors'];
      if (!mounted) return;
      final ok = res['success'] == true && sent > 0;
      final errDetail =
          errors is List && errors.isNotEmpty ? errors.first.toString() : '';
      final msg = ok
          ? l10n.adminSmartTestPushSent(sent, tokenCount)
          : l10n.adminSmartTestPushFailed(errDetail, tokenCount);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(msg),
          backgroundColor: ok ? Colors.green : Colors.redAccent,
          duration: const Duration(seconds: 5),
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.adminSmartTestPushError(e.toString())),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _smartActionBusy = false);
    }
  }

  Future<void> _runSmartCampaign({required bool selfOnly}) async {
    if (_smartActionBusy) return;
    setState(() => _smartActionBusy = true);
    try {
      if (selfOnly) {
        await NotificationService.saveTokenToDatabase(force: true);
      }
      final res = await _adminService.triggerSmartCuriosityCampaign(
        targetSelfOnly: selfOnly,
        force: selfOnly,
      );
      final sent = (res['sent'] as num?)?.toInt() ?? 0;
      final noToken = (res['skippedNoToken'] as num?)?.toInt() ?? 0;
      final quiet = (res['skippedQuietHours'] as num?)?.toInt() ?? 0;
      await _loadSmartConfig();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            selfOnly
                ? (sent > 0
                    ? l10n.adminSmartSelfStorySent
                    : l10n.adminSmartNoFcmToken(noToken))
                : l10n.adminSmartWaveCompleted(noToken, quiet, sent),
          ),
          backgroundColor: sent > 0 ? Colors.green : Colors.orange,
          duration: const Duration(seconds: 5),
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.adminSmartError(e.toString())),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _smartActionBusy = false);
    }
  }

  Widget _buildSmartPushControlCard() {
    final enabled = _smartCfg['enabled'] != false;
    final intervalHours = (_smartCfg['intervalHours'] as num?)?.toInt() ?? 36;
    final lastSent = (_smartCfg['lastSentCount'] as num?)?.toInt() ?? 0;
    final totalSent = (_smartCfg['totalSentAllTime'] as num?)?.toInt() ?? 0;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.auto_awesome_rounded,
                    color: Colors.deepOrange),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.adminSmartPushTitle,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14.5),
                  ),
                ),
                Switch(
                  value: enabled,
                  activeTrackColor: Colors.deepOrange,
                  onChanged: (v) async {
                    setState(() => _smartCfg = {..._smartCfg, 'enabled': v});
                    await _adminService.updateSmartNotificationConfig(
                        enabled: v);
                  },
                ),
              ],
            ),
            Text(
              l10n.adminSmartPushDesc(lastSent, totalSent),
              style: TextStyle(fontSize: 11.5, color: Colors.grey[600]),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [24, 36, 48, 72].map((hrs) {
                final selected = intervalHours == hrs;
                return ChoiceChip(
                  label: Text(l10n.adminSmartIntervalChip(hrs)),
                  selected: selected,
                  onSelected: (_) async {
                    setState(
                        () => _smartCfg = {..._smartCfg, 'intervalHours': hrs});
                    await _adminService.updateSmartNotificationConfig(
                        intervalHours: hrs);
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ElevatedButton.icon(
                  onPressed: _smartActionBusy ? null : _runTestPush,
                  icon:
                      const Icon(Icons.notifications_active_rounded, size: 16),
                  label: Text(l10n.adminSmartTestPushBtn),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: _smartActionBusy
                      ? null
                      : () => _runSmartCampaign(selfOnly: true),
                  icon: const Icon(Icons.auto_stories_rounded, size: 16),
                  label: Text(l10n.adminSmartStoryTestBtn),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: _smartActionBusy
                      ? null
                      : () => _runSmartCampaign(selfOnly: false),
                  icon: const Icon(Icons.campaign_rounded, size: 16),
                  label: Text(l10n.adminSmartLaunchWaveBtn),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showGlobalNotificationDialog() {
    final l10n = AppLocalizations.of(context)!;
    final titleController = TextEditingController(text: l10n.sistemDuyurusu);
    final messageController = TextEditingController();
    final messenger = ScaffoldMessenger.of(context);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.tumKullanicilaraBildirimGonder),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.buMesajPlatformdakiIstisnasiz,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: l10n.bildirimBasligi,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: messageController,
              maxLines: 5,
              decoration: InputDecoration(
                labelText: l10n.mesajIcerigi,
                border: const OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.editorPicksCancel),
          ),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
            ),
            onPressed: () async {
              final msg = messageController.text.trim();
              final title = titleController.text.trim();
              if (msg.isEmpty) return;
              Navigator.pop(ctx);

              messenger.showSnackBar(
                SnackBar(
                  content: Text(l10n.bildirimlerGonderiliyor),
                  duration: const Duration(seconds: 2),
                ),
              );

              try {
                await _adminService.sendSystemNotification(
                  title: title,
                  message: msg,
                );
                messenger.showSnackBar(
                  SnackBar(
                    content: Text(l10n.tumKullanicilaraBasariylaIletildi),
                    backgroundColor: Colors.green,
                  ),
                );
              } catch (e) {
                messenger.showSnackBar(
                  SnackBar(
                    content: Text(l10n.adminNotifError(e.toString())),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            icon: const Icon(Icons.send),
            label: Text(l10n.herkeseGonder),
          ),
        ],
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        titleController.dispose();
        messageController.dispose();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (_loading) return const NotificationListSkeleton();

    final hasHeader = widget.canSendBulkPush;
    final headerOffset = hasHeader ? 1 : 0;

    return RefreshIndicator(
      onRefresh: _loadAll,
      child: _docs.isEmpty
          ? ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              children: [
                if (widget.canSendBulkPush) ...[
                  _buildSmartPushControlCard(),
                  _buildGlobalNotificationButton(),
                  const SizedBox(height: 48),
                ] else
                  const SizedBox(height: 80),
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.inbox_outlined,
                          size: 80, color: Colors.grey[300]),
                      const SizedBox(height: 16),
                      Text(l10n.noFeedback,
                          style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
              ],
            )
          : ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              itemCount: _docs.length + headerOffset + (_hasMore ? 1 : 0),
              separatorBuilder: (_, index) => (hasHeader && index == 0)
                  ? const SizedBox(height: 16)
                  : const SizedBox(height: 12),
              itemBuilder: (context, index) {
                if (hasHeader && index == 0) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildSmartPushControlCard(),
                      _buildGlobalNotificationButton(),
                    ],
                  );
                }
                final docIndex = index - headerOffset;
                if (docIndex >= _docs.length) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Center(
                      child: OutlinedButton.icon(
                        onPressed: _loadingMore ? null : () => _loadPage(),
                        icon: _loadingMore
                            ? const SizedBox(
                                width: 14,
                                height: 14,
                                child:
                                    CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.expand_more_rounded),
                        label: Text(l10n.loadMore),
                      ),
                    ),
                  );
                }
                final doc = _docs[docIndex];
                final data = doc.data();
                final docId = doc.id;
                final isRead = data['isRead'] ?? false;
                final hasReply = data['reply'] != null;
                final createdAt = data['createdAt'] as Timestamp?;

                return Card(
                  elevation: isRead ? 1 : 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: isRead ? Colors.transparent : Colors.orange,
                      width: isRead ? 0 : 2,
                    ),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () async {
                      if (!isRead) {
                        await _feedbackService.markAsRead(docId);
                      }
                      if (!mounted) return;
                      _showReplyDialog(
                        docId,
                        (data['userId'] ?? '').toString(),
                        (data['userName'] ?? l10n.userColumn).toString(),
                        (data['message'] ?? '').toString(),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CodexAvatar(
                                imageUrl: data['userProfilePic']?.toString(),
                                name: (data['userName'] ?? l10n.userColumn)
                                    .toString(),
                                radius: 20,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      (data['userName'] ?? l10n.userColumn)
                                          .toString(),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                    if (createdAt != null)
                                      Text(
                                        timeago.format(createdAt.toDate()),
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              if (!isRead)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.orange,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    l10n.newLabel,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              if (hasReply)
                                const Padding(
                                  padding: EdgeInsets.only(left: 8),
                                  child: Icon(Icons.check_circle,
                                      color: Colors.green, size: 20),
                                ),
                              PopupMenuButton<String>(
                                itemBuilder: (ctx) => [
                                  PopupMenuItem(
                                    value: 'delete',
                                    child: Row(
                                      children: [
                                        const Icon(Icons.delete,
                                            color: Colors.red, size: 20),
                                        const SizedBox(width: 8),
                                        Text(
                                          l10n.delete,
                                          style: const TextStyle(
                                              color: Colors.red),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                                onSelected: (val) async {
                                  if (val == 'delete') {
                                    await _feedbackService
                                        .deleteFeedback(docId);
                                    if (mounted) {
                                      setState(() => _docs
                                          .removeWhere((d) => d.id == docId));
                                    }
                                  }
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            (data['message'] ?? '').toString(),
                            style: const TextStyle(fontSize: 14, height: 1.4),
                          ),
                          if (hasReply) ...[
                            const Divider(height: 24),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(Icons.reply,
                                    size: 16, color: Colors.green),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    (data['reply'] ?? '').toString(),
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.grey[700],
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }

  void _showReplyDialog(
    String feedbackId,
    String targetUserId,
    String userName,
    String originalMessage,
  ) {
    final replyController = TextEditingController();
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('$userName - ${l10n.reply}'),
        content: TextField(
          controller: replyController,
          maxLines: 4,
          decoration: InputDecoration(
            hintText: l10n.writeReply,
            border: const OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          ElevatedButton.icon(
            onPressed: () async {
              final text = replyController.text.trim();
              if (text.isEmpty) return;
              await _feedbackService.replyToFeedback(
                feedbackId: feedbackId,
                targetUserId: targetUserId,
                reply: text,
                originalMessage: originalMessage,
                notificationTitle: l10n.destekYaniti,
              );
              if (ctx.mounted) Navigator.pop(ctx);
              await _loadPage(reset: true);
              messenger.showSnackBar(
                SnackBar(
                  content: Text(l10n.replySent),
                  backgroundColor: Colors.green,
                ),
              );
            },
            icon: const Icon(Icons.send),
            label: Text(l10n.send),
          ),
        ],
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        replyController.dispose();
      });
    });
  }

  Widget _buildGlobalNotificationButton() {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient:
            const LinearGradient(colors: [Colors.orange, Colors.deepOrange]),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: _showGlobalNotificationDialog,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.campaign, color: Colors.white, size: 28),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(
                    l10n.topluBildirimGonder,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      letterSpacing: 1.1,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
