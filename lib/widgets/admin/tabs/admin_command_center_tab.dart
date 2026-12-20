import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../providers/admin_auth_provider.dart';
import '../../mobile/folio_bento.dart';

/// Unified System Command Center for Mobile Admin:
/// 0: Stories Catalog (paginated `.get(limit: 30)` + Load More)
/// 1: Community Hub (discussions, story_teasers, book_clubs, channels + Marathon Creator + Book Club Migration)
/// 2: Registries (`usernames`, `hashtags`)
/// 3: Coin & Financial Ledger + Financial Reconciliation summary card + Mobile CSV Export
/// 4: Ops & Audit (super_admin: filterable `admin_logs` limit 50, `system_logs` limit 40,
///    `notification_retry_queue` limit 40, Soft-Deleted Users Recovery, PII Migration)
class AdminCommandCenterTab extends StatefulWidget {
  final StaffAccess? staffAccess;

  const AdminCommandCenterTab({
    super.key,
    this.staffAccess,
  });

  @override
  State<AdminCommandCenterTab> createState() => _AdminCommandCenterTabState();
}

class _AdminCommandCenterTabState extends State<AdminCommandCenterTab> {
  static const int _defaultPageSize = 30;

  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseFunctions _functions =
      FirebaseFunctions.instanceFor(region: 'us-central1');
  final TextEditingController _searchCtrl = TextEditingController();

  int _section = 0;
  String _communitySub = 'discussions';
  String _registrySub = 'usernames';
  String _ledgerSub = 'transactions';
  String _opsSub = 'admin_logs'; // admin_logs | system_logs | notification_retry_queue | deleted_users
  String _auditActionFilter = 'all';
  String _retryStatusFilter = 'all'; // all | pending | failed | dropped

  String _search = '';
  bool _loading = true;
  bool _loadingMore = false;
  bool _hasMore = true;
  bool _busy = false;
  bool _exportingCsv = false;

  final List<QueryDocumentSnapshot<Map<String, dynamic>>> _docs = [];
  DocumentSnapshot<Map<String, dynamic>>? _lastDoc;

  // Financial reconciliation summary (loaded on Ledger tab)
  bool _loadingReconcil = false;
  double _grossSalesTL = 0;
  double _paidWithdrawalsTL = 0;
  double _pendingWithdrawalsTL = 0;
  int _salesSampleCount = 0;
  int _pendingWdCount = 0;

  bool get _isSuperAdmin => widget.staffAccess?.isSuperAdmin ?? true;
  bool get _canCreateMarathon =>
      widget.staffAccess?.hasAnyRole(['super_admin', 'editorial_admin']) ?? true;
  bool get _canViewFinance =>
      widget.staffAccess?.hasAnyRole(['super_admin', 'finance_admin']) ?? true;

  @override
  void initState() {
    super.initState();
    if (!_isSuperAdmin &&
        (widget.staffAccess?.hasRole('community_admin') == true)) {
      _section = 1;
    }
    _loadCurrent(reset: true);
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  String _activeCollection() {
    switch (_section) {
      case 0:
        return 'stories';
      case 1:
        return _communitySub;
      case 2:
        return _registrySub;
      case 3:
        return _ledgerSub;
      default:
        return _opsSub;
    }
  }

  int _pageLimitForSection() {
    if (_section == 4) {
      if (_opsSub == 'admin_logs') return 50;
      if (_opsSub == 'system_logs' || _opsSub == 'notification_retry_queue') {
        return 40;
      }
    }
    return _defaultPageSize;
  }

  Future<void> _loadCurrent({bool reset = true}) async {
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
    if (reset && _section == 3 && _canViewFinance) {
      _loadReconciliationSummary();
    }

    final col = _activeCollection();
    final pageLimit = _pageLimitForSection();
    try {
      QuerySnapshot<Map<String, dynamic>> snap;
      if (_section == 4 && _opsSub == 'deleted_users') {
        Query<Map<String, dynamic>> q =
            _db.collection('users').where('isDeleted', isEqualTo: true);
        if (!reset && _lastDoc != null) {
          q = q.startAfterDocument(_lastDoc!);
        }
        snap = await q.limit(pageLimit).get();
      } else {
        final orderField = col == 'hashtags'
            ? 'count'
            : (col == 'usernames' ? 'updatedAt' : 'createdAt');
        try {
          Query<Map<String, dynamic>> q =
              _db.collection(col).orderBy(orderField, descending: true);
          if (!reset && _lastDoc != null) {
            q = q.startAfterDocument(_lastDoc!);
          }
          snap = await q.limit(pageLimit).get();
        } catch (_) {
          Query<Map<String, dynamic>> fallback = _db.collection(col);
          if (!reset && _lastDoc != null) {
            fallback = fallback.startAfterDocument(_lastDoc!);
          }
          snap = await fallback.limit(pageLimit).get();
        }
      }
      if (!mounted) return;
      setState(() {
        if (reset) _docs.clear();
        _docs.addAll(snap.docs);
        _lastDoc = snap.docs.isNotEmpty ? snap.docs.last : _lastDoc;
        _hasMore = snap.docs.length == pageLimit;
        _loading = false;
        _loadingMore = false;
      });
    } catch (e) {
      debugPrint('AdminCommandCenter load error ($col): $e');
      if (!mounted) return;
      setState(() {
        if (reset) _docs.clear();
        _hasMore = false;
        _loading = false;
        _loadingMore = false;
      });
    }
  }

  Future<void> _loadReconciliationSummary() async {
    if (mounted) setState(() => _loadingReconcil = true);
    try {
      final results = await Future.wait([
        _db
            .collection('purchases')
            .orderBy('createdAt', descending: true)
            .limit(100)
            .get(),
        _db
            .collection('withdrawal_requests')
            .orderBy('requestedAt', descending: true)
            .limit(100)
            .get(),
      ]);
      final salesSnap = results[0];
      final wdSnap = results[1];

      double gross = 0;
      for (final d in salesSnap.docs) {
        final m = d.data();
        final explicitTL = (m['priceTL'] as num?)?.toDouble();
        if (explicitTL != null && explicitTL > 0) {
          gross += explicitTL;
        } else if (m['type'] == 'coins') {
          final coins =
              ((m['coinAmount'] ?? m['amount'] ?? 0) as num).toDouble();
          gross += coins * 3.0;
        }
      }

      double paid = 0;
      double pending = 0;
      int pendingCnt = 0;
      for (final d in wdSnap.docs) {
        final m = d.data();
        final amt = (m['amount'] as num?)?.toDouble() ?? 0;
        final st = (m['status'] ?? 'pending').toString().toLowerCase();
        if (st == 'paid') {
          paid += amt;
        } else if (st == 'pending') {
          pending += amt;
          pendingCnt++;
        }
      }

      if (!mounted) return;
      setState(() {
        _grossSalesTL = gross;
        _paidWithdrawalsTL = paid;
        _pendingWithdrawalsTL = pending;
        _salesSampleCount = salesSnap.docs.length;
        _pendingWdCount = pendingCnt;
        _loadingReconcil = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loadingReconcil = false);
    }
  }

  void _snack(String msg, {bool error = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: error ? Colors.red : Colors.green,
      ),
    );
  }

  Future<void> _toggleField(
    String col,
    String id,
    String field,
    dynamic nextValue,
  ) async {
    final successText = AppLocalizations.of(context)!.success;
    setState(() => _busy = true);
    try {
      await _db.collection(col).doc(id).update({
        field: nextValue,
        'updatedAt': FieldValue.serverTimestamp(),
      });
      _snack(successText);
      await _loadCurrent(reset: true);
    } catch (e) {
      _snack(e.toString(), error: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _deleteDoc(String col, String id, String label) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.delete),
        content: Text('$col / $label'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (ok != true) return;
    setState(() => _busy = true);
    try {
      await _db.collection(col).doc(id).delete();
      _snack(l10n.success);
      await _loadCurrent(reset: true);
    } catch (e) {
      _snack(e.toString(), error: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _restoreDeletedUser(String uid) async {
    final successText = AppLocalizations.of(context)!.success;
    setState(() => _busy = true);
    try {
      await _functions
          .httpsCallable('adminManageUserGovernance')
          .call({'targetUid': uid, 'action': 'restore_deleted'});
      _snack(successText);
      await _loadCurrent(reset: true);
    } catch (e) {
      _snack(e.toString(), error: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _runPrivateMigration() async {
    final successText = AppLocalizations.of(context)!.success;
    setState(() => _busy = true);
    try {
      await _functions.httpsCallable('migratePrivateProfileData').call();
      _snack(successText);
    } catch (e) {
      _snack(e.toString(), error: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _openMarathonCreatorDialog() async {
    final l10n = AppLocalizations.of(context)!;
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final targetCtrl = TextEditingController(text: '10000');
    final daysCtrl = TextEditingController(text: '14');
    bool submitting = false;

    await showDialog<void>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Row(
            children: [
              const Icon(Icons.emoji_events_rounded, color: Color(0xFFE05A3A)),
              const SizedBox(width: 8),
              Expanded(child: Text(l10n.marathonTitle)),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.webFieldTitle,
                    border: const OutlineInputBorder(),
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: descCtrl,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: l10n.description,
                    border: const OutlineInputBorder(),
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: targetCtrl,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: l10n.marathonWords,
                          border: const OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: daysCtrl,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: l10n.popupActiveDays,
                          border: const OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: submitting ? null : () => Navigator.pop(dialogCtx),
              child: Text(l10n.cancel),
            ),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE05A3A),
                foregroundColor: Colors.white,
              ),
              onPressed: submitting
                  ? null
                  : () async {
                      final title = titleCtrl.text.trim();
                      if (title.isEmpty) return;
                      final targetWords =
                          (int.tryParse(targetCtrl.text.trim()) ?? 10000)
                              .clamp(500, 200000);
                      final durationDays =
                          (int.tryParse(daysCtrl.text.trim()) ?? 14)
                              .clamp(1, 60);
                      setDialogState(() => submitting = true);
                      try {
                        await _functions
                            .httpsCallable('createMarathonEvent')
                            .call({
                          'title': title,
                          'description': descCtrl.text.trim(),
                          'targetWords': targetWords,
                          'durationDays': durationDays,
                        });
                        if (dialogCtx.mounted) Navigator.pop(dialogCtx);
                        _snack(l10n.success);
                      } catch (e) {
                        setDialogState(() => submitting = false);
                        _snack(e.toString(), error: true);
                      }
                    },
              icon: submitting
                  ? const SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.add_rounded, size: 16),
              label: Text(l10n.createButton),
            ),
          ],
        ),
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        titleCtrl.dispose();
        descCtrl.dispose();
        targetCtrl.dispose();
        daysCtrl.dispose();
      });
    });
  }

  Future<void> _migrateBookClubsToChannels() async {
    if (!_isSuperAdmin || _busy) return;
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('${l10n.bookClubsTitle} → ${l10n.channels}'),
        content: Text(
          '${l10n.bookClubsTitle} → channels (migrateBookClubsToChannels)',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE05A3A),
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.approve),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    setState(() => _busy = true);
    try {
      final res =
          await _functions.httpsCallable('migrateBookClubsToChannels').call();
      final migrated = ((res.data as Map?)?['migrated'] as num?)?.toInt() ?? 0;
      _snack('${l10n.success} ($migrated)');
      await _loadCurrent(reset: true);
    } catch (e) {
      _snack(e.toString(), error: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String _csvCell(dynamic val) {
    final raw = (val ?? '').toString().replaceAll('\r', ' ').replaceAll('\n', ' ');
    if (raw.contains(',') || raw.contains('"')) {
      return '"${raw.replaceAll('"', '""')}"';
    }
    return raw;
  }

  Future<void> _exportAdminCsv() async {
    if (_exportingCsv) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() => _exportingCsv = true);
    try {
      final results = await Future.wait([
        _db.collection('app_config').doc('admin_stats').get(),
        _db
            .collection('purchases')
            .orderBy('createdAt', descending: true)
            .limit(100)
            .get(),
        _db
            .collection('withdrawal_requests')
            .orderBy('requestedAt', descending: true)
            .limit(100)
            .get(),
      ]);

      final statsDoc =
          results[0] as DocumentSnapshot<Map<String, dynamic>>;
      final salesSnap = results[1] as QuerySnapshot<Map<String, dynamic>>;
      final wdSnap = results[2] as QuerySnapshot<Map<String, dynamic>>;

      final counts = Map<String, dynamic>.from(
        (statsDoc.data()?['counts'] as Map?) ?? const {},
      );
      final buf = StringBuffer();
      buf.writeln('SECTION,ID,TITLE_OR_USER,TYPE_OR_STATUS,AMOUNT,CURRENCY,DATE');

      // 1. Platform Stats Summary
      counts.forEach((k, v) {
        buf.writeln(
          'STATS,${_csvCell(k)},platform_counter,count,${_csvCell(v)},COUNT,${DateTime.now().toIso8601String()}',
        );
      });

      // 2. Sales
      for (final d in salesSnap.docs) {
        final m = d.data();
        final ts = m['createdAt'] ?? m['timestamp'];
        final iso = ts is Timestamp ? ts.toDate().toIso8601String() : '';
        buf.writeln([
          'SALES',
          _csvCell(d.id),
          _csvCell(m['userName'] ?? m['userEmail'] ?? m['userId']),
          _csvCell(m['type'] ?? 'coins'),
          _csvCell(m['priceTL'] ?? m['coinAmount'] ?? m['amount'] ?? 0),
          _csvCell(m['currencyCode'] ?? 'TRY'),
          _csvCell(iso),
        ].join(','));
      }

      // 3. Withdrawals
      for (final d in wdSnap.docs) {
        final m = d.data();
        final ts = m['requestedAt'];
        final iso = ts is Timestamp ? ts.toDate().toIso8601String() : '';
        buf.writeln([
          'WITHDRAWAL',
          _csvCell(d.id),
          _csvCell(m['fullName'] ?? m['userId']),
          _csvCell(m['status'] ?? 'pending'),
          _csvCell(m['amount'] ?? 0),
          _csvCell(m['currency'] ?? 'TL'),
          _csvCell(iso),
        ].join(','));
      }

      final csvText = buf.toString();
      if (kIsWeb) {
        await SharePlus.instance.share(
          ShareParams(
            text: csvText,
            subject: 'Codex Admin Report CSV',
          ),
        );
      } else {
        final dir = await getTemporaryDirectory();
        final ts = DateTime.now().millisecondsSinceEpoch;
        final file = File('${dir.path}/codex_admin_export_$ts.csv');
        await file.writeAsString(csvText);
        await SharePlus.instance.share(
          ShareParams(
            files: [XFile(file.path, mimeType: 'text/csv')],
            subject: 'Codex Admin Report CSV',
          ),
        );
      }
      _snack(l10n.success);
    } catch (e) {
      _snack(e.toString(), error: true);
    } finally {
      if (mounted) setState(() => _exportingCsv = false);
    }
  }

  Future<void> _sendRetryDiagnosticTest(String targetUid) async {
    if (_busy || targetUid.isEmpty) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    try {
      await _functions
          .httpsCallable('sendTestPushNotification')
          .call({'targetUserId': targetUid});
      _snack(l10n.success);
    } catch (e) {
      _snack(e.toString(), error: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String _formatTs(dynamic raw) {
    if (raw is Timestamp) {
      return DateFormat('dd MMM HH:mm').format(raw.toDate());
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final filtered = _docs.where((d) {
      final data = d.data();
      if (_section == 4 && _opsSub == 'admin_logs' && _auditActionFilter != 'all') {
        final act = (data['action'] ?? '').toString().toLowerCase();
        if (!act.contains(_auditActionFilter)) return false;
      }
      if (_section == 4 &&
          _opsSub == 'notification_retry_queue' &&
          _retryStatusFilter != 'all') {
        final st = (data['status'] ?? 'pending').toString().toLowerCase();
        if (st != _retryStatusFilter) return false;
      }
      if (_search.isEmpty) return true;
      final s = data.toString().toLowerCase();
      return d.id.toLowerCase().contains(_search) || s.contains(_search);
    }).toList();

    return Column(
      children: [
        // Top Command Sections (RBAC-aware)
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
          child: Row(
            children: [
              _sectionChip(0, l10n.adminCmdStories, Icons.menu_book_rounded),
              const SizedBox(width: 6),
              _sectionChip(1, l10n.adminCmdCommunity, Icons.groups_rounded),
              const SizedBox(width: 6),
              _sectionChip(
                2,
                l10n.adminCmdRegistries,
                Icons.alternate_email_rounded,
              ),
              if (_canViewFinance) ...[
                const SizedBox(width: 6),
                _sectionChip(
                    3, l10n.adminCmdLedger, Icons.receipt_long_rounded),
              ],
              if (_isSuperAdmin) ...[
                const SizedBox(width: 6),
                _sectionChip(
                  4,
                  l10n.adminCmdAuditLogs,
                  Icons.history_edu_rounded,
                ),
              ],
            ],
          ),
        ),

        // Sub-selector strip per section
        if (_section == 1) ...[
          _subStrip(
            const [
              ('discussions', 'Discussions'),
              ('story_teasers', "Cody's"),
              ('book_clubs', 'Book Clubs'),
              ('channels', 'Channels'),
              ('events', 'Marathons'),
            ],
            _communitySub,
            (v) {
              setState(() => _communitySub = v);
              _loadCurrent(reset: true);
            },
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 4),
            child: Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                if (_canCreateMarathon)
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE05A3A),
                      foregroundColor: Colors.white,
                      visualDensity: VisualDensity.compact,
                    ),
                    onPressed: _busy ? null : _openMarathonCreatorDialog,
                    icon: const Icon(Icons.emoji_events_rounded, size: 15),
                    label: Text('${l10n.createButton} · ${l10n.marathonTitle}'),
                  ),
                if (_isSuperAdmin)
                  OutlinedButton.icon(
                    onPressed: _busy ? null : _migrateBookClubsToChannels,
                    icon: const Icon(Icons.swap_horiz_rounded, size: 15),
                    label: Text('${l10n.bookClubsTitle} → ${l10n.channels}'),
                  ),
              ],
            ),
          ),
        ],

        if (_section == 2)
          _subStrip(
            const [
              ('usernames', '@Usernames'),
              ('hashtags', '#Hashtags'),
            ],
            _registrySub,
            (v) {
              setState(() => _registrySub = v);
              _loadCurrent(reset: true);
            },
          ),

        if (_section == 3) ...[
          _subStrip(
            const [
              ('transactions', 'Transactions'),
              ('gift_transactions', 'Gifts'),
              ('tips', 'Tips'),
              ('subscriptions', 'Subscriptions'),
            ],
            _ledgerSub,
            (v) {
              setState(() => _ledgerSub = v);
              _loadCurrent(reset: true);
            },
          ),
          _buildReconciliationCard(l10n, isDark),
        ],

        if (_section == 4 && _isSuperAdmin) ...[
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Row(
              children: [
                ChoiceChip(
                  label: Text(l10n.adminCmdAuditLogs),
                  selected: _opsSub == 'admin_logs',
                  onSelected: (_) {
                    setState(() => _opsSub = 'admin_logs');
                    _loadCurrent(reset: true);
                  },
                ),
                const SizedBox(width: 6),
                ChoiceChip(
                  label: const Text('System Logs'),
                  selected: _opsSub == 'system_logs',
                  onSelected: (_) {
                    setState(() => _opsSub = 'system_logs');
                    _loadCurrent(reset: true);
                  },
                ),
                const SizedBox(width: 6),
                ChoiceChip(
                  label: Text(l10n.adminDashNotifQueue),
                  selected: _opsSub == 'notification_retry_queue',
                  onSelected: (_) {
                    setState(() => _opsSub = 'notification_retry_queue');
                    _loadCurrent(reset: true);
                  },
                ),
                const SizedBox(width: 6),
                ChoiceChip(
                  label: Text(l10n.adminDeletedUsersTab),
                  selected: _opsSub == 'deleted_users',
                  onSelected: (_) {
                    setState(() => _opsSub = 'deleted_users');
                    _loadCurrent(reset: true);
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
            child: Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                OutlinedButton.icon(
                  onPressed: _exportingCsv ? null : _exportAdminCsv,
                  icon: _exportingCsv
                      ? const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.download_rounded, size: 15),
                  label: Text(l10n.adminV2ExportCsvBtn),
                ),
                OutlinedButton.icon(
                  onPressed: _busy ? null : _runPrivateMigration,
                  icon: const Icon(Icons.security_update_good_rounded, size: 15),
                  label: const Text('Migrate PII'),
                ),
              ],
            ),
          ),
          if (_opsSub == 'admin_logs')
            _subStrip(
              const [
                ('all', 'All'),
                ('ban', 'Bans'),
                ('coin', 'Coins'),
                ('role', 'Roles'),
                ('report', 'Reports'),
                ('content', 'Moderation'),
                ('support', 'Support'),
                ('marathon', 'Marathons'),
              ],
              _auditActionFilter,
              (v) => setState(() => _auditActionFilter = v),
            ),
          if (_opsSub == 'notification_retry_queue')
            _subStrip(
              const [
                ('all', 'All'),
                ('pending', 'Pending'),
                ('failed', 'Failed'),
                ('dropped', 'Dropped'),
              ],
              _retryStatusFilter,
              (v) => setState(() => _retryStatusFilter = v),
            ),
        ],

        // Search & Refresh bar
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _searchCtrl,
                  onChanged: (v) =>
                      setState(() => _search = v.trim().toLowerCase()),
                  decoration: InputDecoration(
                    hintText: '${l10n.search}...',
                    prefixIcon: const Icon(Icons.search_rounded, size: 18),
                    suffixIcon: _search.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear_rounded, size: 18),
                            onPressed: () {
                              _searchCtrl.clear();
                              setState(() => _search = '');
                            },
                          )
                        : null,
                    isDense: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              if (_canViewFinance && _section != 4)
                IconButton(
                  tooltip: l10n.adminV2ExportCsvBtn,
                  icon: _exportingCsv
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.download_rounded),
                  onPressed: _exportingCsv ? null : _exportAdminCsv,
                ),
              IconButton(
                icon: const Icon(Icons.refresh_rounded),
                onPressed: () => _loadCurrent(reset: true),
              ),
            ],
          ),
        ),

        Expanded(
          child: _loading
              ? const Center(child: CircularProgressIndicator())
              : RefreshIndicator(
                  onRefresh: () => _loadCurrent(reset: true),
                  child: filtered.isEmpty
                      ? ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          children: [
                            const SizedBox(height: 80),
                            Center(child: Text(l10n.noRecordFound)),
                          ],
                        )
                      : ListView.separated(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.fromLTRB(12, 0, 12, 24),
                          itemCount: filtered.length + (_hasMore ? 1 : 0),
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 8),
                          itemBuilder: (context, idx) {
                            if (idx >= filtered.length) {
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8),
                                child: Center(
                                  child: OutlinedButton.icon(
                                    onPressed: _loadingMore
                                        ? null
                                        : () => _loadCurrent(reset: false),
                                    icon: _loadingMore
                                        ? const SizedBox(
                                            width: 14,
                                            height: 14,
                                            child: CircularProgressIndicator(
                                                strokeWidth: 2),
                                          )
                                        : const Icon(
                                            Icons.expand_more_rounded),
                                    label: Text(l10n.loadMore),
                                  ),
                                ),
                              );
                            }
                            return _buildItemCard(filtered[idx], l10n, isDark);
                          },
                        ),
                ),
        ),
      ],
    );
  }

  Widget _buildReconciliationCard(AppLocalizations l10n, bool isDark) {
    final net = _grossSalesTL - _paidWithdrawalsTL;
    final availableAfterPending = net - _pendingWithdrawalsTL;
    final balanced = availableAfterPending >= 0;

    return Container(
      margin: const EdgeInsets.fromLTRB(12, 6, 12, 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF171824) : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: (balanced ? Colors.green : Colors.orange)
              .withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                balanced
                    ? Icons.verified_rounded
                    : Icons.warning_amber_rounded,
                size: 16,
                color: balanced ? Colors.green : Colors.orange,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  '${l10n.adminV2ModFinance} · ${l10n.netProfit}',
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w800,
                    fontSize: 13,
                  ),
                ),
              ),
              if (_loadingReconcil)
                const SizedBox(
                  width: 14,
                  height: 14,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              else
                OutlinedButton.icon(
                  onPressed: _exportingCsv ? null : _exportAdminCsv,
                  icon: const Icon(Icons.download_rounded, size: 14),
                  label: Text(l10n.adminV2ExportCsvBtn),
                  style: OutlinedButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 12,
            runSpacing: 6,
            children: [
              _reconPill(
                l10n.gelir,
                '${_grossSalesTL.toStringAsFixed(0)} ₺ ($_salesSampleCount)',
                Colors.green,
              ),
              _reconPill(
                l10n.expenseHeader,
                '${_paidWithdrawalsTL.toStringAsFixed(0)} ₺',
                Colors.redAccent,
              ),
              _reconPill(
                l10n.webStatusPending,
                '${_pendingWithdrawalsTL.toStringAsFixed(0)} ₺ ($_pendingWdCount)',
                Colors.amber.shade700,
              ),
              _reconPill(
                l10n.netProfit,
                '${net.toStringAsFixed(0)} ₺',
                Colors.blue,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _reconPill(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          Text(
            value,
            style: GoogleFonts.outfit(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionChip(int idx, String label, IconData icon) {
    final active = _section == idx;
    return ChoiceChip(
      avatar:
          Icon(icon, size: 15, color: active ? const Color(0xFFE05A3A) : null),
      label: Text(
        label,
        style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.w700),
      ),
      selected: active,
      selectedColor: const Color(0xFFE05A3A).withValues(alpha: 0.16),
      onSelected: (_) {
        setState(() => _section = idx);
        _loadCurrent(reset: true);
      },
    );
  }

  Widget _subStrip(
    List<(String, String)> items,
    String selected,
    ValueChanged<String> onPick,
  ) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: Row(
        children: items
            .map(
              (pair) => Padding(
                padding: const EdgeInsets.only(right: 6),
                child: FilterChip(
                  label: Text(pair.$2, style: const TextStyle(fontSize: 11.5)),
                  selected: selected == pair.$1,
                  onSelected: (_) => onPick(pair.$1),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildItemCard(
    QueryDocumentSnapshot<Map<String, dynamic>> doc,
    AppLocalizations l10n,
    bool isDark,
  ) {
    final d = doc.data();
    final bg = isDark ? const Color(0xFF171822) : Colors.white;
    final col = _activeCollection();

    // 0: Stories Catalog
    if (_section == 0) {
      final title = (d['title'] ?? doc.id).toString();
      final author = (d['authorName'] ?? d['authorId'] ?? '').toString();
      final isPub = d['isPublished'] == true;
      final isMature = d['isMature'] == true;
      final isHidden = d['moderationHidden'] == true;
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style:
                  GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 14),
            ),
            Text(
              '$author · ${doc.id}',
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                OutlinedButton(
                  onPressed: _busy
                      ? null
                      : () => _toggleField(
                          'stories', doc.id, 'isPublished', !isPub),
                  child: Text(isPub ? l10n.webAdminDeactivateBtn : l10n.publish),
                ),
                OutlinedButton(
                  onPressed: _busy
                      ? null
                      : () => _toggleField(
                          'stories', doc.id, 'isMature', !isMature),
                  child: Text(isMature ? '+18 ON' : '+18 OFF'),
                ),
                OutlinedButton(
                  onPressed: _busy
                      ? null
                      : () => _toggleField(
                          'stories', doc.id, 'moderationHidden', !isHidden),
                  child: Text(
                      isHidden ? l10n.adminModerationRestore : l10n.hideItem),
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline,
                      color: Colors.redAccent, size: 18),
                  onPressed:
                      _busy ? null : () => _deleteDoc('stories', doc.id, title),
                ),
              ],
            ),
          ],
        ),
      );
    }

    // 1: Community Hub (discussions, story_teasers, book_clubs, channels, events)
    if (_section == 1) {
      final title =
          (d['title'] ?? d['name'] ?? d['content'] ?? d['quote'] ?? doc.id)
              .toString();
      final isHidden = d['moderationHidden'] == true;
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.outfit(
                  fontWeight: FontWeight.w700, fontSize: 13.5),
            ),
            Text(
              '$col · ${doc.id} · ${_formatTs(d['createdAt'])}',
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
            if (col == 'events')
              Text(
                '${l10n.marathonTargetWords(((d['targetWords'] ?? d['target'] ?? 0) as num).toInt())} · ${d['status'] ?? 'active'}',
                style: const TextStyle(
                  fontSize: 11.5,
                  color: Color(0xFFE05A3A),
                  fontWeight: FontWeight.w600,
                ),
              ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              children: [
                if (col == 'discussions' || col == 'story_teasers')
                  OutlinedButton(
                    onPressed: _busy
                        ? null
                        : () => _toggleField(
                            col, doc.id, 'moderationHidden', !isHidden),
                    child: Text(isHidden
                        ? l10n.adminModerationRestore
                        : l10n.hideItem),
                  ),
                IconButton(
                  icon: const Icon(Icons.delete_outline,
                      color: Colors.redAccent, size: 18),
                  onPressed: _busy ? null : () => _deleteDoc(col, doc.id, title),
                ),
              ],
            ),
          ],
        ),
      );
    }

    // 2: Registries (usernames & hashtags)
    if (_section == 2) {
      final isUsernames = col == 'usernames';
      final label = isUsernames
          ? '@${doc.id} → ${d['uid'] ?? ''}'
          : '#${d['tag'] ?? doc.id} (${d['count'] ?? 0})';
      return ListTile(
        tileColor: bg,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text(
          label,
          style: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 13.5),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
          onPressed: _busy ? null : () => _deleteDoc(col, doc.id, label),
        ),
      );
    }

    // 3: Financial Ledger
    if (_section == 3) {
      final amount = d['amount'] ?? d['coins'] ?? d['price'] ?? 0;
      final from = d['senderId'] ?? d['buyerId'] ?? d['userId'] ?? '';
      final to = d['receiverId'] ?? d['authorId'] ?? d['writerId'] ?? '';
      final type = d['type'] ?? col;
      return ListTile(
        tileColor: bg,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text(
          '$type · $amount COIN',
          style: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 13.5),
        ),
        subtitle: Text(
          '$from → $to · ${_formatTs(d['createdAt'] ?? d['timestamp'])}',
          style: const TextStyle(fontSize: 11),
        ),
      );
    }

    // 4: Super Admin Ops & Audit
    if (_opsSub == 'deleted_users') {
      final name = (d['name'] ?? d['username'] ?? doc.id).toString();
      return ListTile(
        tileColor: bg,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text(
          name,
          style: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 13.5),
        ),
        subtitle: Text(doc.id, style: const TextStyle(fontSize: 11)),
        trailing: OutlinedButton(
          onPressed: _busy ? null : () => _restoreDeletedUser(doc.id),
          child: Text(l10n.adminRestoreQuarantineBtn),
        ),
      );
    }

    if (_opsSub == 'system_logs') {
      final level = (d['level'] ?? d['severity'] ?? 'info').toString();
      final msg =
          (d['message'] ?? d['error'] ?? d['event'] ?? doc.id).toString();
      final source = (d['source'] ?? d['function'] ?? '').toString();
      final isErr = level.toLowerCase().contains('err') ||
          level.toLowerCase().contains('crit');
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: (isErr ? Colors.redAccent : Colors.blueGrey)
                .withValues(alpha: 0.3),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(
                    color: (isErr ? Colors.redAccent : Colors.blue)
                        .withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    folioUpper(context, level),
                    style: TextStyle(
                      fontSize: 9.5,
                      fontWeight: FontWeight.w800,
                      color: isErr ? Colors.redAccent : Colors.blue,
                    ),
                  ),
                ),
                if (source.isNotEmpty) ...[
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      source,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ),
                ] else
                  const Spacer(),
                Text(
                  _formatTs(d['createdAt'] ?? d['timestamp']),
                  style: const TextStyle(fontSize: 10.5, color: Colors.grey),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              msg,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.outfit(fontSize: 12.5),
            ),
          ],
        ),
      );
    }

    if (_opsSub == 'notification_retry_queue') {
      final status = (d['status'] ?? 'pending').toString();
      final attempts = (d['attempts'] as num?)?.toInt() ?? 1;
      final userId = (d['userId'] ?? '').toString();
      final title = (d['title'] ?? doc.id).toString();
      final body = (d['body'] ?? '').toString();
      final tokenCount = (d['tokens'] is List) ? (d['tokens'] as List).length : 0;
      final statusColor = status == 'pending'
          ? Colors.orange
          : (status == 'failed' ? Colors.redAccent : Colors.grey);

      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: statusColor.withValues(alpha: 0.35)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '${folioUpper(context, status)} · #$attempts',
                    style: TextStyle(
                      fontSize: 9.5,
                      fontWeight: FontWeight.w800,
                      color: statusColor,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'UID: $userId · $tokenCount tokens',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 11, color: Colors.grey),
                  ),
                ),
                Text(
                  _formatTs(d['createdAt']),
                  style: const TextStyle(fontSize: 10.5, color: Colors.grey),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              title,
              style: GoogleFonts.outfit(
                  fontWeight: FontWeight.w700, fontSize: 13),
            ),
            if (body.isNotEmpty)
              Text(
                body,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11.5, color: Colors.grey),
              ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                if (userId.isNotEmpty)
                  OutlinedButton.icon(
                    onPressed:
                        _busy ? null : () => _sendRetryDiagnosticTest(userId),
                    icon: const Icon(Icons.notifications_active_rounded,
                        size: 14),
                    label: Text(l10n.adminSmartTestPushBtn),
                  ),
                TextButton.icon(
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: d.toString()));
                    _snack(l10n.copy);
                  },
                  icon: const Icon(Icons.copy_rounded, size: 14),
                  label: Text(l10n.copy),
                ),
              ],
            ),
          ],
        ),
      );
    }

    // Default: immutable `admin_logs`
    final action = (d['action'] ?? 'action').toString();
    final target = '${d['targetType'] ?? ''}/${d['targetId'] ?? ''}';
    final adminUid = (d['adminUid'] ?? '').toString();
    final details = d['details']?.toString() ?? '';
    return ListTile(
      tileColor: bg,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      leading: const Icon(Icons.history_edu_rounded, color: Color(0xFFE05A3A)),
      title: Text(
        action,
        style: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 13),
      ),
      subtitle: Text(
        '$target · Admin: $adminUid · ${_formatTs(d['createdAt'])}${details.isNotEmpty && details != '{}' ? '\n$details' : ''}',
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 11),
      ),
    );
  }
}
