import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import '../../common/codex_cached_image.dart';
import '../../skeleton/skeleton_loaders.dart';
import '../../user_badge_widget.dart';

class AdminVerificationTab extends StatefulWidget {
  final Future<void> Function(String) onApprove;
  final Future<void> Function(String)? onReject;
  final Function(String, String) onShowNotification;

  const AdminVerificationTab({
    super.key,
    required this.onApprove,
    this.onReject,
    required this.onShowNotification,
  });

  @override
  State<AdminVerificationTab> createState() => _AdminVerificationTabState();
}

class _AdminVerificationTabState extends State<AdminVerificationTab> {
  static const int _pageSize = 30;

  final List<QueryDocumentSnapshot<Map<String, dynamic>>> _docs = [];
  DocumentSnapshot<Map<String, dynamic>>? _lastDoc;
  bool _loading = true;
  bool _loadingMore = false;
  bool _hasMore = true;
  String? _busyUid;

  @override
  void initState() {
    super.initState();
    _loadPage(reset: true);
  }

  Future<void> _loadPage({bool reset = false}) async {
    if (!reset && (_loadingMore || !_hasMore)) return;
    if (mounted) {
      setState(() {
        if (reset) {
          _loading = true;
          _docs.clear();
          _lastDoc = null;
          _hasMore = true;
        } else {
          _loadingMore = true;
        }
      });
    }
    try {
      Query<Map<String, dynamic>> q = FirebaseFirestore.instance
          .collection('users')
          .where('verificationRequested', isEqualTo: true);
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

  Future<void> _handleDecision(String uid, bool approve) async {
    if (_busyUid != null) return;
    setState(() => _busyUid = uid);
    try {
      if (approve) {
        await widget.onApprove(uid);
      } else if (widget.onReject != null) {
        await widget.onReject!(uid);
      }
      if (mounted) {
        setState(() => _docs.removeWhere((d) => d.id == uid));
      }
    } finally {
      if (mounted) setState(() => _busyUid = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (_loading) return const NotificationListSkeleton();

    return RefreshIndicator(
      onRefresh: () => _loadPage(reset: true),
      child: _docs.isEmpty
          ? ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                const SizedBox(height: 80),
                Center(child: Text(l10n.noPendingRequests)),
              ],
            )
          : ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              itemCount: _docs.length + (_hasMore ? 1 : 0),
              itemBuilder: (context, index) {
                if (index >= _docs.length) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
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
                final userDoc = _docs[index];
                final data = userDoc.data();
                final busy = _busyUid == userDoc.id;
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Column(
                    children: [
                      ListTile(
                        leading: CodexAvatar(
                          imageUrl: data['profilePic']?.toString(),
                          name: (data['name'] ?? l10n.adminUnnamedUpper)
                              .toString(),
                          radius: 20,
                        ),
                        title: Row(
                          children: [
                            Flexible(
                              child: Text(
                                (data['name'] ?? l10n.adminUnnamedUpper)
                                    .toString(),
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 4),
                            UserBadgeWidget(userData: data),
                          ],
                        ),
                        subtitle: Text(
                          "${data['username'] ?? ''}",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.message,
                                  color: Colors.blue),
                              onPressed: () => widget.onShowNotification(
                                userDoc.id,
                                (data['name'] ?? '').toString(),
                              ),
                            ),
                            if (widget.onReject != null) ...[
                              const SizedBox(width: 6),
                              OutlinedButton(
                                onPressed: busy
                                    ? null
                                    : () => _handleDecision(userDoc.id, false),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.red,
                                ),
                                child: Text(l10n.reject),
                              ),
                            ],
                            const SizedBox(width: 8),
                            ElevatedButton.icon(
                              onPressed: busy
                                  ? null
                                  : () => _handleDecision(userDoc.id, true),
                              icon: const Icon(Icons.verified, size: 16),
                              label: Text(l10n.approve),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                foregroundColor: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
