import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import '../../mobile/folio_bento.dart';
import '../../skeleton/skeleton_loaders.dart';

class AdminSalesTab extends StatefulWidget {
  final String currencySym;
  const AdminSalesTab({super.key, required this.currencySym});

  @override
  State<AdminSalesTab> createState() => _AdminSalesTabState();
}

class _AdminSalesTabState extends State<AdminSalesTab> {
  static const int _pageSize = 30;

  final TextEditingController _searchCtrl = TextEditingController();
  final List<QueryDocumentSnapshot<Map<String, dynamic>>> _docs = [];
  DocumentSnapshot<Map<String, dynamic>>? _lastDoc;
  bool _loading = true;
  bool _loadingMore = false;
  bool _hasMore = true;
  String? _error;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadInitial();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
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
          .collection('purchases')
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final q = _searchQuery.trim().toLowerCase();
    final filteredDocs = _docs.where((doc) {
      if (q.isEmpty) return true;
      final data = doc.data();
      final fields = [
        data['userName'],
        data['userEmail'],
        data['userId'],
        data['productId'],
        data['storyTitle'],
        data['platform'],
        data['type'],
      ].map((v) => (v ?? '').toString().toLowerCase());
      return fields.any((f) => f.contains(q));
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            controller: _searchCtrl,
            decoration: InputDecoration(
              labelText: l10n.searchNameOrEmail,
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear_rounded),
                      onPressed: () {
                        _searchCtrl.clear();
                        setState(() => _searchQuery = '');
                      },
                    )
                  : null,
              border: const OutlineInputBorder(),
            ),
            onChanged: (val) => setState(() => _searchQuery = val),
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
                                Center(child: Text(l10n.noRecordFound)),
                              ],
                            )
                          : ListView.separated(
                              physics: const AlwaysScrollableScrollPhysics(),
                              itemCount:
                                  filteredDocs.length + (_hasMore ? 1 : 0),
                              separatorBuilder: (_, __) => const Divider(),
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
                                final data = filteredDocs[index].data();
                                final type =
                                    (data['type'] ?? 'coins').toString();
                                final isStoryPurchase = type == 'full_purchase';
                                final title = (data['storyTitle'] ??
                                        data['userName'] ??
                                        data['productId'] ??
                                        data['userId'] ??
                                        l10n.bilinmiyor)
                                    .toString();
                                final platform =
                                    (data['platform'] ?? '').toString();
                                final userLabel =
                                    (data['userEmail'] ?? data['userId'] ?? '')
                                        .toString();
                                final ts =
                                    data['createdAt'] ?? data['timestamp'];
                                final coins = ((data['coinAmount'] ??
                                            data['amount'] ??
                                            data['price'] ??
                                            0) as num)
                                        .toInt();
                                final priceTL =
                                    (data['priceTL'] as num?)?.toDouble();
                                return ListTile(
                                  leading: CircleAvatar(
                                    backgroundColor: isStoryPurchase
                                        ? Colors.indigo
                                        : Colors.green,
                                    child: Icon(
                                      isStoryPurchase
                                          ? Icons.menu_book_rounded
                                          : Icons.shopping_cart,
                                      color: Colors.white,
                                    ),
                                  ),
                                  title: Text(
                                    title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  subtitle: Text(
                                    "${platform.isNotEmpty ? '${folioUpper(context, platform)} · ' : ''}$userLabel\n${_formatDate(ts)}",
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  trailing: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      if (priceTL != null && priceTL > 0)
                                        Text(
                                          '+${priceTL.toStringAsFixed(0)} ${data['currencyCode'] ?? widget.currencySym}',
                                          style: const TextStyle(
                                            color: Colors.green,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      Text(
                                        '$coins COIN',
                                        style: TextStyle(
                                          color: isStoryPurchase
                                              ? Colors.indigo
                                              : Colors.orange,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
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
}
