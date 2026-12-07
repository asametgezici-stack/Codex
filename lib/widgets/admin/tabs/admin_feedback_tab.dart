import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../../../services/feedback_service.dart';
import '../../../services/admin_service.dart';
import '../../../services/notification_service.dart';
import '../../common/codex_cached_image.dart';
import '../../skeleton/skeleton_loaders.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class AdminFeedbackTab extends StatefulWidget {
  const AdminFeedbackTab({super.key});

  @override
  State<AdminFeedbackTab> createState() => _AdminFeedbackTabState();
}

class _AdminFeedbackTabState extends State<AdminFeedbackTab> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  final FeedbackService _feedbackService = FeedbackService();
  final AdminService _adminService = AdminService();
  bool _smartActionBusy = false;

  Future<void> _runTestPush() async {
    if (_smartActionBusy) return;
    setState(() => _smartActionBusy = true);
    try {
      // Ensure this device's latest FCM token is persisted right before testing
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
    return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collection('app_config')
          .doc('smart_notifications')
          .snapshots(),
      builder: (context, snap) {
        final cfg = snap.data?.data() ?? <String, dynamic>{};
        final enabled = cfg['enabled'] != false;
        final intervalHours = (cfg['intervalHours'] as num?)?.toInt() ?? 36;
        final lastSent = (cfg['lastSentCount'] as num?)?.toInt() ?? 0;
        final totalSent = (cfg['totalSentAllTime'] as num?)?.toInt() ?? 0;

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
                    const Icon(Icons.auto_awesome_rounded, color: Colors.deepOrange),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.adminSmartPushTitle,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5),
                      ),
                    ),
                    Switch(
                      value: enabled,
                      activeTrackColor: Colors.deepOrange,
                      onChanged: (v) => _adminService.updateSmartNotificationConfig(enabled: v),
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
                      onSelected: (_) =>
                          _adminService.updateSmartNotificationConfig(intervalHours: hrs),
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
                      icon: const Icon(Icons.notifications_active_rounded, size: 16),
                      label: Text(l10n.adminSmartTestPushBtn),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: _smartActionBusy ? null : () => _runSmartCampaign(selfOnly: true),
                      icon: const Icon(Icons.auto_stories_rounded, size: 16),
                      label: Text(l10n.adminSmartStoryTestBtn),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: _smartActionBusy ? null : () => _runSmartCampaign(selfOnly: false),
                      icon: const Icon(Icons.campaign_rounded, size: 16),
                      label: Text(l10n.adminSmartLaunchWaveBtn),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showGlobalNotificationDialog() {
      final l10n = AppLocalizations.of(context)!;
    final titleController = TextEditingController(text: l10n.sistemDuyurusu);
    final messageController = TextEditingController();
    final adminService = AdminService();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.tumKullanicilaraBildirimGonder),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.buMesajPlatformdakiIstisnasiz, style: TextStyle(fontSize: 12, color: Colors.red, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: titleController,
              decoration: InputDecoration(labelText: l10n.bildirimBasligi,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: messageController,
              maxLines: 5,
              decoration: InputDecoration(labelText: l10n.mesajIcerigi,
                border: OutlineInputBorder(),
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
            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white),
            onPressed: () async {
              if (messageController.text.trim().isEmpty) return;
              String msg = messageController.text.trim();
              String title = titleController.text.trim();
              Navigator.pop(ctx);
              
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(l10n.bildirimlerGonderiliyor), duration: Duration(seconds: 2)),
              );

              await adminService.sendSystemNotification(
                title: title,
                message: msg,
              );
              
              if (mounted) {
                  final l10n = AppLocalizations.of(context)!;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.tumKullanicilaraBasariylaIletildi), backgroundColor: Colors.green),
                );
              }
            },
            icon: const Icon(Icons.send),
            label: Text(l10n.herkeseGonder),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return StreamBuilder<QuerySnapshot>(
      stream: _feedbackService.streamAllFeedback(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const NotificationListSkeleton();
        }
        
        final docs = snapshot.data!.docs;
        if (docs.isEmpty) {
          final l10n = AppLocalizations.of(context)!;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildSmartPushControlCard(),
              _buildGlobalNotificationButton(),
              const SizedBox(height: 48),
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.inbox_outlined, size: 80, color: Colors.grey[300]),
                    const SizedBox(height: 16),
                    Text(l10n.noFeedback, style: const TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ],
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: docs.length + 1, // Add 1 for the header controls
          separatorBuilder: (_, index) => index == 0 ? const SizedBox(height: 16) : const SizedBox(height: 12),
          itemBuilder: (context, index) {
            if (index == 0) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildSmartPushControlCard(),
                  _buildGlobalNotificationButton(),
                ],
              );
            }
            final data = docs[index - 1].data() as Map<String, dynamic>;
            final docId = docs[index - 1].id;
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
              onTap: () {
                  if (!isRead) _feedbackService.markAsRead(docId);
                  _showReplyDialog(docId, data['userId'], data['userName'] ?? l10n.userColumn, data['message'] ?? '');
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
                            name: (data['userName'] ?? l10n.userColumn).toString(),
                            radius: 20,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  data['userName'] ?? l10n.userColumn,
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
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.orange,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                l10n.newLabel,
                                style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                              ),
                            ),
                          if (hasReply)
                            const Padding(
                              padding: EdgeInsets.only(left: 8),
                              child: Icon(Icons.check_circle, color: Colors.green, size: 20),
                            ),
                          PopupMenuButton(
                            itemBuilder: (ctx) => [
                              PopupMenuItem(
                                value: 'delete',
                                child: Row(
                                  children: [
                                    const Icon(Icons.delete, color: Colors.red, size: 20),
                                    const SizedBox(width: 8),
                                    Text(l10n.delete, style: const TextStyle(color: Colors.red)),
                                  ],
                                ),
                              ),
                            ],
                            onSelected: (val) {
                              if (val == 'delete') _feedbackService.deleteFeedback(docId);
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        data['message'] ?? '',
                        style: const TextStyle(fontSize: 14, height: 1.4),
                      ),
                      if (hasReply) ...[
                        const Divider(height: 24),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.reply, size: 16, color: Colors.green),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                data['reply'],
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
        );
      },
    );
  }

  void _showReplyDialog(String feedbackId, String targetUserId, String userName, String originalMessage) {
    final replyController = TextEditingController();
    final l10n = AppLocalizations.of(context)!;
    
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
              if (replyController.text.trim().isEmpty) return;
              await _feedbackService.replyToFeedback(
                feedbackId: feedbackId,
                targetUserId: targetUserId,
                reply: replyController.text.trim(),
                originalMessage: originalMessage,
                notificationTitle: l10n.destekYaniti,
              );
              if (mounted) {
                  final l10n = AppLocalizations.of(context)!;
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.replySent), backgroundColor: Colors.green),
                );
              }
            },
            icon: const Icon(Icons.send),
            label: Text(l10n.send),
          ),
        ],
      ),
    );
  }

  Widget _buildGlobalNotificationButton() {
      final l10n = AppLocalizations.of(context)!;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Colors.orange, Colors.deepOrange]),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.orange.withValues(alpha: 0.3), blurRadius: 10, offset: const Offset(0, 4))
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
                Icon(Icons.campaign, color: Colors.white, size: 28),
                SizedBox(width: 12),
                Text(l10n.topluBildirimGonder, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: 1.1),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
