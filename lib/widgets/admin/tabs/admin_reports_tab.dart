import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import '../../skeleton/skeleton_loaders.dart';

class AdminReportsTab extends StatefulWidget {
  const AdminReportsTab({super.key});

  @override
  State<AdminReportsTab> createState() => _AdminReportsTabState();
}

class _AdminReportsTabState extends State<AdminReportsTab> {
  String _filter = 'pending'; // 'pending' | 'all'

  String _formatDate(dynamic raw) {
    if (raw is Timestamp) {
      final d = raw.toDate();
      final mm = d.minute.toString().padLeft(2, '0');
      return '${d.day}/${d.month}/${d.year} ${d.hour}:$mm';
    }
    return '-';
  }

  Future<void> _updateStatus(String docId, String status) async {
    await FirebaseFirestore.instance.collection('reports').doc(docId).update({
      'status': status,
      'reviewedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> _deleteReport(String docId) async {
    await FirebaseFirestore.instance.collection('reports').doc(docId).delete();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
          child: Row(
            children: [
              ChoiceChip(
                label: Text(l10n.webStatusPending),
                selected: _filter == 'pending',
                onSelected: (_) => setState(() => _filter = 'pending'),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: Text(l10n.all),
                selected: _filter == 'all',
                onSelected: (_) => setState(() => _filter = 'all'),
              ),
            ],
          ),
        ),
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('reports')
                .orderBy('createdAt', descending: true)
                .limit(120)
                .snapshots(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const NotificationListSkeleton();
              final allDocs = snapshot.data!.docs;
              final docs = _filter == 'pending'
                  ? allDocs.where((d) {
                      final st = ((d.data() as Map<String, dynamic>)['status'] ?? 'pending')
                          .toString()
                          .toLowerCase();
                      return st == 'pending' || st.isEmpty;
                    }).toList()
                  : allDocs;

              if (docs.isEmpty) {
                return Center(child: Text(l10n.noRecordFound));
              }

              return ListView.separated(
                padding: const EdgeInsets.all(12),
                itemCount: docs.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final doc = docs[index];
                  final data = doc.data() as Map<String, dynamic>;
                  final status = (data['status'] ?? 'pending').toString();
                  final isPending = status.toLowerCase() == 'pending' || status.isEmpty;
                  final targetType =
                      (data['targetType'] ?? data['type'] ?? 'content').toString();
                  final targetId = (data['targetId'] ??
                          data['postId'] ??
                          data['reportedUserId'] ??
                          data['storyId'] ??
                          '')
                      .toString();
                  final reporterId =
                      (data['reporterId'] ?? data['userId'] ?? l10n.statusUnknown)
                          .toString();
                  final reason = (data['reason'] ?? data['details'] ?? '').toString();
                  final ts = data['createdAt'] ?? data['timestamp'];

                  return Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF1A1A24) : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: isPending
                            ? Colors.redAccent.withValues(alpha: 0.4)
                            : Colors.grey.withValues(alpha: 0.25),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: isPending
                                    ? Colors.redAccent.withValues(alpha: 0.14)
                                    : Colors.green.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                '${targetType.toUpperCase()} · ${isPending ? l10n.webStatusPending.toUpperCase() : status.toUpperCase()}',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                  color: isPending ? Colors.redAccent : Colors.green,
                                ),
                              ),
                            ),
                            const Spacer(),
                            Text(
                              _formatDate(ts),
                              style: const TextStyle(
                                  fontSize: 11, color: Colors.grey),
                            ),
                          ],
                        ),
                        if (reason.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Text(
                            reason,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                        const SizedBox(height: 6),
                        Text(
                          '${l10n.webAdminTargetLabel}: $targetId  ·  ${l10n.user}: $reporterId',
                          style: const TextStyle(fontSize: 11, color: Colors.grey),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: [
                            if (isPending) ...[
                              OutlinedButton.icon(
                                onPressed: () => _updateStatus(doc.id, 'resolved'),
                                icon: const Icon(Icons.check_circle_outline, size: 16),
                                label: Text(l10n.webStatusApproved),
                              ),
                              OutlinedButton.icon(
                                onPressed: () => _updateStatus(doc.id, 'dismissed'),
                                icon: const Icon(Icons.close_rounded, size: 16),
                                label: Text(l10n.dismiss),
                              ),
                            ],
                            TextButton.icon(
                              onPressed: () => _deleteReport(doc.id),
                              icon: const Icon(Icons.delete_outline,
                                  size: 16, color: Colors.redAccent),
                              label: Text(
                                l10n.delete,
                                style: const TextStyle(color: Colors.redAccent),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
