import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import '../../mobile/folio_bento.dart';
import '../../skeleton/skeleton_loaders.dart';

class AdminWithdrawalsTab extends StatefulWidget {
  final String currencySym;
  final Future<void> Function(
    String requestId,
    String userId,
    double amount, {
    String? transferRef,
    String? adminNote,
  }) onApprove;
  final Future<void> Function(String requestId, {String? reason}) onReject;

  const AdminWithdrawalsTab({
    super.key,
    required this.currencySym,
    required this.onApprove,
    required this.onReject,
  });

  @override
  State<AdminWithdrawalsTab> createState() => _AdminWithdrawalsTabState();
}

class _AdminWithdrawalsTabState extends State<AdminWithdrawalsTab> {
  static const int _pageSize = 30;

  final List<QueryDocumentSnapshot<Map<String, dynamic>>> _docs = [];
  DocumentSnapshot<Map<String, dynamic>>? _lastDoc;
  bool _loading = true;
  bool _loadingMore = false;
  bool _hasMore = true;
  String? _error;
  String _statusFilter = 'all'; // all | pending | paid | rejected

  @override
  void initState() {
    super.initState();
    _loadInitial();
  }

  Future<void> _loadInitial() async {
    if (mounted) {
      setState(() {
        _loading = true;
        _error = null;
        _docs.clear();
        _lastDoc = null;
        _hasMore = true;
      });
    }
    await _fetchPage(reset: true);
  }

  Future<void> _fetchPage({bool reset = false}) async {
    if (!reset && (_loadingMore || !_hasMore)) return;
    if (!reset && mounted) setState(() => _loadingMore = true);
    try {
      Query<Map<String, dynamic>> q = FirebaseFirestore.instance
          .collection('withdrawal_requests')
          .orderBy('requestedAt', descending: true);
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
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _loading = false;
        _loadingMore = false;
      });
    }
  }

  String _formatDate(dynamic timestamp) {
    if (timestamp is! Timestamp) return '-';
    final date = timestamp.toDate();
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  Future<void> _confirmAndProcess({
    required bool isApprove,
    required String docId,
    required String userId,
    required double amount,
    required String currency,
    required String fullName,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final inputCtrl = TextEditingController();
    bool? confirmed;
    try {
      confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(isApprove ? l10n.payAction : l10n.reject),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('$fullName · $amount $currency'),
              const SizedBox(height: 12),
              TextField(
                controller: inputCtrl,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  labelText: isApprove
                      ? l10n.adminReceiptRefOptional
                      : l10n.adminRejectionReasonOptional,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.cancel),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: isApprove ? Colors.green : Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(isApprove ? l10n.payAction : l10n.reject),
            ),
          ],
        ),
      );
      final note = inputCtrl.text.trim();
      if (confirmed != true) return;
      if (isApprove) {
        await widget.onApprove(
          docId,
          userId,
          amount,
          transferRef: note.isNotEmpty ? note : null,
        );
      } else {
        await widget.onReject(docId, reason: note.isNotEmpty ? note : null);
      }
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.success),
          backgroundColor: Colors.green,
        ),
      );
      await _loadInitial();
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        inputCtrl.dispose();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final filteredDocs = _docs.where((doc) {
      if (_statusFilter == 'all') return true;
      final st = (doc.data()['status'] ?? 'pending').toString().toLowerCase();
      if (_statusFilter == 'rejected') {
        return st == 'rejected' || st == 'cancelled';
      }
      return st == _statusFilter;
    }).toList();

    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
          child: Row(
            children: [
              _filterChip('all', l10n.all),
              const SizedBox(width: 6),
              _filterChip('pending', l10n.webStatusPending),
              const SizedBox(width: 6),
              _filterChip('paid', l10n.webStatusApproved),
              const SizedBox(width: 6),
              _filterChip('rejected', l10n.reject),
            ],
          ),
        ),
        Expanded(
          child: _loading
              ? const NotificationListSkeleton()
              : _error != null
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(_error!, textAlign: TextAlign.center),
                            const SizedBox(height: 12),
                            OutlinedButton.icon(
                              onPressed: _loadInitial,
                              icon: const Icon(Icons.refresh_rounded),
                              label: Text(l10n.webAdminRefreshDataBtn),
                            ),
                          ],
                        ),
                      ),
                    )
                  : RefreshIndicator(
                      onRefresh: _loadInitial,
                      child: filteredDocs.isEmpty
                          ? ListView(
                              physics: const AlwaysScrollableScrollPhysics(),
                              children: [
                                const SizedBox(height: 80),
                                Center(
                                  child: Text(
                                    _statusFilter == 'all'
                                        ? l10n.noRequests
                                        : l10n.webAdminNoWithdrawalsForFilter,
                                  ),
                                ),
                              ],
                            )
                          : ListView.builder(
                              physics: const AlwaysScrollableScrollPhysics(),
                              padding: const EdgeInsets.all(16),
                              itemCount:
                                  filteredDocs.length + (_hasMore ? 1 : 0),
                              itemBuilder: (context, index) {
                                if (index >= filteredDocs.length) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 12),
                                    child: Center(
                                      child: OutlinedButton.icon(
                                        onPressed: _loadingMore
                                            ? null
                                            : () => _fetchPage(),
                                        icon: _loadingMore
                                            ? const SizedBox(
                                                width: 14,
                                                height: 14,
                                                child:
                                                    CircularProgressIndicator(
                                                        strokeWidth: 2),
                                              )
                                            : const Icon(
                                                Icons.expand_more_rounded),
                                        label: Text(l10n.loadMore),
                                      ),
                                    ),
                                  );
                                }
                                final doc = filteredDocs[index];
                                final data = doc.data();
                                final status =
                                    (data['status'] ?? 'pending').toString();
                                final paymentInfo = (data['paymentInfo'] ??
                                        data['iban'] ??
                                        '')
                                    .toString()
                                    .trim();
                                final reqCurrency =
                                    (data['currency'] ?? widget.currencySym)
                                        .toString();
                                final transferRef =
                                    (data['transferRef'] ?? '').toString().trim();
                                final rejectReason = (data['rejectionReason'] ??
                                        data['adminNote'] ??
                                        '')
                                    .toString()
                                    .trim();
                                final verifiedIban = data['verifiedIban'] == true;
                                final Color color = (status == 'paid')
                                    ? Colors.green
                                    : (status == 'rejected' ||
                                            status == 'cancelled'
                                        ? Colors.red
                                        : Colors.orange);
                                return Card(
                                  child: ExpansionTile(
                                    leading: CircleAvatar(
                                      backgroundColor:
                                          color.withValues(alpha: 0.2),
                                      child: Icon(Icons.attach_money,
                                          color: color),
                                    ),
                                    title: Text(
                                      "${data['fullName']} - ${data['amount']} $reqCurrency",
                                    ),
                                    subtitle: Text(
                                      l10n.durumStatus(
                                          folioUpper(context, status)),
                                    ),
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "IBAN: ${paymentInfo.isEmpty ? '-' : paymentInfo}${verifiedIban ? ' ✓' : ''}",
                                              style: const TextStyle(
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            Text(
                                              l10n.tarihFormatted(_formatDate(
                                                  data['requestedAt'])),
                                            ),
                                            if (transferRef.isNotEmpty)
                                              Text(
                                                'Ref: $transferRef',
                                                style: const TextStyle(
                                                  color: Colors.green,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            if (rejectReason.isNotEmpty)
                                              Text(
                                                rejectReason,
                                                style: const TextStyle(
                                                    color: Colors.redAccent),
                                              ),
                                            if (status == 'pending') ...[
                                              const SizedBox(height: 12),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceEvenly,
                                                children: [
                                                  ElevatedButton(
                                                    onPressed: () =>
                                                        _confirmAndProcess(
                                                      isApprove: false,
                                                      docId: doc.id,
                                                      userId:
                                                          (data['userId'] ?? '')
                                                              .toString(),
                                                      amount: ((data['amount'] ??
                                                              0) as num)
                                                          .toDouble(),
                                                      currency: reqCurrency,
                                                      fullName:
                                                          (data['fullName'] ??
                                                                  '')
                                                              .toString(),
                                                    ),
                                                    style: ElevatedButton
                                                        .styleFrom(
                                                      backgroundColor:
                                                          Colors.red,
                                                    ),
                                                    child: Text(
                                                      l10n.reject,
                                                      style: const TextStyle(
                                                          color: Colors.white),
                                                    ),
                                                  ),
                                                  ElevatedButton(
                                                    onPressed: () =>
                                                        _confirmAndProcess(
                                                      isApprove: true,
                                                      docId: doc.id,
                                                      userId:
                                                          (data['userId'] ?? '')
                                                              .toString(),
                                                      amount: ((data['amount'] ??
                                                              0) as num)
                                                          .toDouble(),
                                                      currency: reqCurrency,
                                                      fullName:
                                                          (data['fullName'] ??
                                                                  '')
                                                              .toString(),
                                                    ),
                                                    style: ElevatedButton
                                                        .styleFrom(
                                                      backgroundColor:
                                                          Colors.green,
                                                    ),
                                                    child: Text(
                                                      l10n.payAction,
                                                      style: const TextStyle(
                                                          color: Colors.white),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                    ),
        ),
      ],
    );
  }

  Widget _filterChip(String id, String label) {
    final active = _statusFilter == id;
    return ChoiceChip(
      label: Text(label),
      selected: active,
      onSelected: (_) => setState(() => _statusFilter = id),
    );
  }
}
