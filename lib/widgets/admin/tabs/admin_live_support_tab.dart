import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../../providers/admin_auth_provider.dart';
import '../../../screens/live_support_chat_screen.dart';
import '../../../services/support_service.dart';
import '../../../theme/mobile_folio_theme.dart';

/// Live Support Queue Desk:
/// - Real-time `.snapshots()` ONLY for active open queues (`waiting`, `mine`) capped at `limit(30)`.
/// - Paginated `.get(limit: 30)` + Load More + Pull-to-Refresh for `closed` tickets (zero idle billing).
class AdminLiveSupportTab extends StatefulWidget {
  final StaffAccess staffAccess;
  const AdminLiveSupportTab({super.key, required this.staffAccess});

  @override
  State<AdminLiveSupportTab> createState() => _AdminLiveSupportTabState();
}

class _AdminLiveSupportTabState extends State<AdminLiveSupportTab> {
  static const int _pageSize = 30;

  String _queueFilter = 'waiting'; // waiting | mine | closed
  String _catFilter = 'all';
  bool _loading = true;
  bool _loadingMore = false;
  bool _hasMoreClosed = false;
  String? _error;
  List<Map<String, dynamic>> _tickets = [];
  DocumentSnapshot<Map<String, dynamic>>? _lastClosedDoc;
  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? _activeSub;

  @override
  void initState() {
    super.initState();
    _syncQueue();
  }

  @override
  void dispose() {
    _activeSub?.cancel();
    super.dispose();
  }

  Query<Map<String, dynamic>>? _buildQuery() {
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
    final col = FirebaseFirestore.instance.collection('support_tickets');

    if (widget.staffAccess.isSuperAdmin) {
      if (_queueFilter == 'waiting') {
        return col
            .where('status', whereIn: kActiveTicketStatuses)
            .orderBy('updatedAt', descending: true);
      }
      if (_queueFilter == 'mine') {
        return col
            .where('assignedAdminId', isEqualTo: uid)
            .where('status', whereIn: const ['in_progress', 'waiting_user'])
            .orderBy('updatedAt', descending: true);
      }
      return col
          .where('status', whereIn: const ['resolved', 'closed'])
          .orderBy('updatedAt', descending: true);
    }

    final allowed = widget.staffAccess.effectiveSupportCategories;
    if (allowed.isEmpty) return null;
    final cats = _catFilter != 'all' && allowed.contains(_catFilter)
        ? [_catFilter]
        : allowed.take(10).toList();
    return col
        .where('category', whereIn: cats)
        .orderBy('updatedAt', descending: true);
  }

  List<Map<String, dynamic>> _filterDocs(
    List<QueryDocumentSnapshot<Map<String, dynamic>>> docs,
  ) {
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
    return docs
        .map((d) => <String, dynamic>{'id': d.id, ...d.data()})
        .where((tk) {
      final st = (tk['status'] ?? 'waiting').toString();
      final cat = (tk['category'] ?? 'general').toString();
      if (_catFilter != 'all' && cat != _catFilter) return false;
      if (_queueFilter == 'waiting') {
        return kActiveTicketStatuses.contains(st);
      }
      if (_queueFilter == 'mine') {
        return tk['assignedAdminId'] == uid &&
            kActiveTicketStatuses.contains(st);
      }
      return st == 'resolved' || st == 'closed';
    }).toList();
  }

  Future<void> _syncQueue() async {
    await _activeSub?.cancel();
    _activeSub = null;

    if (mounted) {
      setState(() {
        _loading = true;
        _error = null;
        _lastClosedDoc = null;
        _hasMoreClosed = false;
      });
    }

    final baseQuery = _buildQuery();
    if (baseQuery == null) {
      if (mounted) {
        setState(() {
          _tickets = [];
          _loading = false;
        });
      }
      return;
    }

    // Closed archive: one-shot paginated `.get(limit: 30)` (NO live listener).
    if (_queueFilter == 'closed') {
      await _loadClosedPage(reset: true);
      return;
    }

    // Active open queue (`waiting` / `mine`): live `.snapshots()` strictly capped at 30.
    _activeSub = baseQuery.limit(_pageSize).snapshots().listen(
      (snap) {
        if (!mounted) return;
        setState(() {
          _tickets = _filterDocs(snap.docs);
          _loading = false;
          _error = null;
        });
      },
      onError: (Object err) {
        if (!mounted) return;
        setState(() {
          _error = err.toString();
          _loading = false;
        });
      },
    );
  }

  Future<void> _loadClosedPage({bool reset = false}) async {
    if (!reset && (_loadingMore || !_hasMoreClosed)) return;
    final baseQuery = _buildQuery();
    if (baseQuery == null) return;
    if (!reset && mounted) setState(() => _loadingMore = true);
    try {
      Query<Map<String, dynamic>> q = baseQuery;
      if (!reset && _lastClosedDoc != null) {
        q = q.startAfterDocument(_lastClosedDoc!);
      }
      final snap = await q.limit(_pageSize).get();
      if (!mounted) return;
      final batch = _filterDocs(snap.docs);
      setState(() {
        if (reset) {
          _tickets = batch;
        } else {
          _tickets = [..._tickets, ...batch];
        }
        _lastClosedDoc =
            snap.docs.isNotEmpty ? snap.docs.last : _lastClosedDoc;
        _hasMoreClosed = snap.docs.length == _pageSize;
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final allowedCats = widget.staffAccess.effectiveSupportCategories;

    return RefreshIndicator(
      color: t.signalCoral,
      onRefresh: _syncQueue,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 40),
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _pill('waiting', l10n.adminV2WaitingQueue),
                const SizedBox(width: 8),
                _pill('mine', l10n.adminV2MyActiveTickets),
                const SizedBox(width: 8),
                _pill('closed', l10n.adminV2ClosedTickets),
              ],
            ),
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _catChip('all', l10n.helpV2CatAll),
                for (final c in allowedCats) ...[
                  const SizedBox(width: 6),
                  _catChip(c, supportCategoryLabel(c, l10n)),
                ],
              ],
            ),
          ),
          const SizedBox(height: 14),
          if (_loading)
            Padding(
              padding: const EdgeInsets.all(32),
              child: Center(
                child: CircularProgressIndicator(color: t.signalCoral),
              ),
            )
          else if (_error != null)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: t.surfaceCard,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: t.statusDanger),
              ),
              child: Text(_error!, style: TextStyle(color: t.statusDanger)),
            )
          else if (_tickets.isEmpty)
            Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: t.surfaceCard,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: t.borderSubtle),
              ),
              child: Column(
                children: [
                  Icon(Icons.headset_mic_rounded, size: 40, color: t.inkMuted),
                  const SizedBox(height: 10),
                  Text(
                    l10n.liveSupportEmptyTickets,
                    style: FolioTypography.body(color: t.inkSecondary),
                  ),
                ],
              ),
            )
          else ...[
            for (final tk in _tickets)
              Container(
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: t.surfaceCard,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: tk['status'] == 'waiting'
                        ? t.signalCoral.withValues(alpha: 0.45)
                        : t.borderSubtle,
                  ),
                ),
                child: ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => LiveSupportChatScreen(
                        ticketId: tk['id'].toString(),
                        isStaffMode: true,
                      ),
                    ),
                  ).then((_) {
                    if (_queueFilter == 'closed') _loadClosedPage(reset: true);
                  }),
                  leading: CircleAvatar(
                    backgroundColor: t.signalCoral.withValues(alpha: 0.14),
                    child: Icon(
                      Icons.support_agent_rounded,
                      color: t.signalCoral,
                      size: 19,
                    ),
                  ),
                  title: Text(
                    '${tk['userName'] ?? l10n.user} · ${tk['subject'] ?? ''}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.display(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: t.inkPrimary,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${supportCategoryLabel((tk['category'] ?? 'general').toString(), l10n)} · ${supportStatusLabel((tk['status'] ?? 'waiting').toString(), l10n)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.mono(
                          fontSize: 10.5,
                          color: t.signalCoral,
                        ),
                      ),
                      if ((tk['lastMessageText'] ?? '').toString().isNotEmpty)
                        Text(
                          tk['lastMessageText'].toString(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: FolioTypography.body(
                            fontSize: 11.5,
                            color: t.inkMuted,
                          ),
                        ),
                    ],
                  ),
                  trailing:
                      const Icon(Icons.arrow_forward_ios_rounded, size: 14),
                ),
              ),
            if (_queueFilter == 'closed' && _hasMoreClosed)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Center(
                  child: OutlinedButton.icon(
                    onPressed: _loadingMore ? null : () => _loadClosedPage(),
                    icon: _loadingMore
                        ? const SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.expand_more_rounded),
                    label: Text(l10n.loadMore),
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }

  Widget _pill(String id, String label) {
    final t = context.folio;
    final active = _queueFilter == id;
    return GestureDetector(
      onTap: () {
        if (_queueFilter == id) return;
        setState(() => _queueFilter = id);
        _syncQueue();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
        decoration: BoxDecoration(
          color: active ? t.signalCoral : t.surfaceCard,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: active ? t.signalCoral : t.borderSubtle),
        ),
        child: Text(
          label,
          style: FolioTypography.body(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: active ? Colors.white : t.inkPrimary,
          ),
        ),
      ),
    );
  }

  Widget _catChip(String id, String label) {
    final t = context.folio;
    final active = _catFilter == id;
    return GestureDetector(
      onTap: () {
        if (_catFilter == id) return;
        setState(() => _catFilter = id);
        _syncQueue();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: active
              ? t.signalCoral.withValues(alpha: 0.14)
              : t.surfaceElevated,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: active ? t.signalCoral : t.borderSubtle),
        ),
        child: Text(
          label,
          style: FolioTypography.body(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: active ? t.signalCoral : t.inkSecondary,
          ),
        ),
      ),
    );
  }
}
