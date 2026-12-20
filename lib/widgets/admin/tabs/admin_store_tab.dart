import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import '../../skeleton/skeleton_loaders.dart';

class AdminStoreTab extends StatefulWidget {
  final Future<void> Function(DocumentSnapshot?) onShowDialog;
  final Future<void> Function(String) onDelete;
  final int initialSubTab;

  const AdminStoreTab({
    super.key,
    required this.onShowDialog,
    required this.onDelete,
    this.initialSubTab = 0,
  });

  @override
  State<AdminStoreTab> createState() => _AdminStoreTabState();
}

class _AdminStoreTabState extends State<AdminStoreTab> {
  static const int _pageSize = 30;

  late int _subTab; // 0 = Coin Packages & Tools, 1 = Economy Config
  bool _busyTool = false;
  bool _loadingEconomy = false;
  bool _savingEconomy = false;

  final List<QueryDocumentSnapshot<Map<String, dynamic>>> _packages = [];
  DocumentSnapshot<Map<String, dynamic>>? _lastDoc;
  bool _loadingPackages = true;
  bool _loadingMore = false;
  bool _hasMore = true;

  final _coinRateTLCtrl = TextEditingController();
  final _coinRateUSDCtrl = TextEditingController();
  final _authorShareCtrl = TextEditingController();
  final _minWithdrawTLCtrl = TextEditingController();
  final _minWithdrawUSDCtrl = TextEditingController();
  final _minSubCoinsCtrl = TextEditingController();
  final _maxSubCoinsCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _subTab = widget.initialSubTab;
    _loadEconomy();
    _loadPackages(reset: true);
  }

  @override
  void didUpdateWidget(covariant AdminStoreTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialSubTab != widget.initialSubTab) {
      setState(() => _subTab = widget.initialSubTab);
    }
  }

  @override
  void dispose() {
    _coinRateTLCtrl.dispose();
    _coinRateUSDCtrl.dispose();
    _authorShareCtrl.dispose();
    _minWithdrawTLCtrl.dispose();
    _minWithdrawUSDCtrl.dispose();
    _minSubCoinsCtrl.dispose();
    _maxSubCoinsCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadPackages({bool reset = false}) async {
    if (!reset && (_loadingMore || !_hasMore)) return;
    if (mounted) {
      setState(() {
        if (reset) {
          _loadingPackages = true;
          _packages.clear();
          _lastDoc = null;
          _hasMore = true;
        } else {
          _loadingMore = true;
        }
      });
    }
    try {
      Query<Map<String, dynamic>> q = FirebaseFirestore.instance
          .collection('coin_packages')
          .orderBy('price', descending: false);
      if (!reset && _lastDoc != null) {
        q = q.startAfterDocument(_lastDoc!);
      }
      final snap = await q.limit(_pageSize).get();
      if (!mounted) return;
      setState(() {
        if (reset) _packages.clear();
        _packages.addAll(snap.docs);
        _lastDoc = snap.docs.isNotEmpty ? snap.docs.last : _lastDoc;
        _hasMore = snap.docs.length == _pageSize;
        _loadingPackages = false;
        _loadingMore = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loadingPackages = false;
        _loadingMore = false;
      });
    }
  }

  Future<void> _loadEconomy() async {
    setState(() => _loadingEconomy = true);
    try {
      final doc = await FirebaseFirestore.instance
          .collection('app_config')
          .doc('economy')
          .get();
      final d = doc.data() ?? {};
      final bool isV3 = ((d['version'] as num?)?.toInt() ?? 0) >= 3;
      _coinRateTLCtrl.text =
          (isV3 ? (d['coinPayoutTL'] ?? 1.225) : 1.225).toString();
      _coinRateUSDCtrl.text =
          (isV3 ? (d['coinPayoutUSD'] ?? 0.1015) : 0.1015).toString();
      final authorShare = (d['authorShare'] as num?)?.toDouble() ?? 0.70;
      _authorShareCtrl.text = (authorShare * 100).round().toString();
      _minWithdrawTLCtrl.text =
          (isV3 ? (d['minWithdrawTL'] ?? 250) : 250).toString();
      _minWithdrawUSDCtrl.text = (d['minWithdrawUSD'] ?? 25).toString();
      _minSubCoinsCtrl.text = (d['minWriterSubCoins'] ?? 5).toString();
      _maxSubCoinsCtrl.text = (d['maxWriterSubCoins'] ?? 75).toString();
    } catch (_) {
    } finally {
      if (mounted) setState(() => _loadingEconomy = false);
    }
  }

  Future<void> _saveEconomy() async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _savingEconomy = true);
    try {
      final payoutTL = double.tryParse(_coinRateTLCtrl.text.trim()) ?? 1.225;
      final payoutUSD = double.tryParse(_coinRateUSDCtrl.text.trim()) ?? 0.1015;
      final authorPct = (num.tryParse(_authorShareCtrl.text.trim()) ?? 70)
          .clamp(40, 95)
          .toDouble();
      final authorShare = double.parse((authorPct / 100.0).toStringAsFixed(2));
      final platformShare =
          double.parse(((100.0 - authorPct) / 100.0).toStringAsFixed(2));
      final minSub =
          (int.tryParse(_minSubCoinsCtrl.text.trim()) ?? 5).clamp(5, 75);
      final maxSub =
          (int.tryParse(_maxSubCoinsCtrl.text.trim()) ?? 75).clamp(minSub, 75);
      await FirebaseFirestore.instance
          .collection('app_config')
          .doc('economy')
          .set({
        'version': 3,
        'coinPayoutTL': payoutTL,
        'coinPayoutUSD': payoutUSD,
        'authorShare': authorShare,
        'platformShare': platformShare,
        'minWithdrawTL': num.tryParse(_minWithdrawTLCtrl.text.trim()) ?? 250,
        'minWithdrawUSD': num.tryParse(_minWithdrawUSDCtrl.text.trim()) ?? 25,
        'minWriterSubCoins': minSub,
        'maxWriterSubCoins': maxSub,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.adminEconSavedMsg),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.error(e.toString())),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) setState(() => _savingEconomy = false);
    }
  }

  Future<void> _runStoreCallable(String name) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busyTool = true);
    try {
      await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable(name)
          .call();
      messenger.showSnackBar(
        SnackBar(
          content: Text('${l10n.success} ($name)'),
          backgroundColor: Colors.green,
        ),
      );
      if (name == 'setupCoinPackages') {
        await _loadPackages(reset: true);
        await _loadEconomy();
      }
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.error(e.toString())),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) setState(() => _busyTool = false);
    }
  }

  Future<void> _confirmDeletePackage(
    BuildContext context,
    AppLocalizations l10n,
    String docId,
    Map<String, dynamic> data,
  ) async {
    final amount = data['amount'] ?? '';
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.adminStoreDeletePkgTitle),
        content: Text(l10n.adminStoreDeletePkgConfirm(amount.toString())),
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
            child: Text(l10n.deleteAction),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await widget.onDelete(docId);
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.adminStorePkgRemoved),
          backgroundColor: Colors.green,
        ),
      );
      await _loadPackages(reset: true);
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.error(e.toString())),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Row(
            children: [
              Expanded(
                child: ChoiceChip(
                  label: Center(child: Text(l10n.magaza)),
                  selected: _subTab == 0,
                  onSelected: (_) => setState(() => _subTab = 0),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ChoiceChip(
                  label: Center(child: Text(l10n.adminEconomySettingsTitle)),
                  selected: _subTab == 1,
                  onSelected: (_) => setState(() => _subTab = 1),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: _subTab == 1
              ? _buildEconomyEditor(l10n)
              : Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          OutlinedButton.icon(
                            onPressed: _busyTool
                                ? null
                                : () => _runStoreCallable('setupCoinPackages'),
                            icon: const Icon(Icons.auto_fix_high_rounded,
                                size: 16),
                            label: Text(l10n.adminSetupDefaultPackagesBtn),
                          ),
                          OutlinedButton.icon(
                            onPressed: _busyTool
                                ? null
                                : () => _runStoreCallable(
                                    'migratePaidChapterContent'),
                            icon: const Icon(Icons.sync_lock_rounded, size: 16),
                            label: Text(l10n.adminMigratePaidChaptersBtn),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: _loadingPackages
                          ? const SearchResultSkeleton()
                          : RefreshIndicator(
                              onRefresh: () => _loadPackages(reset: true),
                              child: _packages.isEmpty
                                  ? ListView(
                                      physics:
                                          const AlwaysScrollableScrollPhysics(),
                                      children: [
                                        const SizedBox(height: 80),
                                        Center(child: Text(l10n.noPackagesAdd)),
                                      ],
                                    )
                                  : ListView.builder(
                                      physics:
                                          const AlwaysScrollableScrollPhysics(),
                                      padding: const EdgeInsets.all(16),
                                      itemCount: _packages.length +
                                          (_hasMore ? 1 : 0),
                                      itemBuilder: (context, index) {
                                        if (index >= _packages.length) {
                                          return Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 12),
                                            child: Center(
                                              child: OutlinedButton.icon(
                                                onPressed: _loadingMore
                                                    ? null
                                                    : () => _loadPackages(),
                                                icon: _loadingMore
                                                    ? const SizedBox(
                                                        width: 14,
                                                        height: 14,
                                                        child:
                                                            CircularProgressIndicator(
                                                                strokeWidth: 2),
                                                      )
                                                    : const Icon(Icons
                                                        .expand_more_rounded),
                                                label: Text(l10n.loadMore),
                                              ),
                                            ),
                                          );
                                        }
                                        final doc = _packages[index];
                                        final data = doc.data();
                                        return Card(
                                          child: ListTile(
                                            leading: CircleAvatar(
                                              backgroundColor: Colors.orange
                                                  .withValues(alpha: 0.2),
                                              child: const Icon(Icons.diamond,
                                                  color: Colors.orange),
                                            ),
                                            title: Text(
                                              "${data['amount']} CODEX COIN",
                                              style: const TextStyle(
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            subtitle: Text(
                                              "ID: ${data['productId'] ?? '-'} | ${data['price']} ₺ / ${data['priceUSD'] ?? '-'} \$",
                                              style: const TextStyle(
                                                color: Colors.green,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            trailing: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                IconButton(
                                                  icon: const Icon(Icons.edit,
                                                      color: Colors.blue),
                                                  onPressed: () async {
                                                    await widget
                                                        .onShowDialog(doc);
                                                    await _loadPackages(
                                                        reset: true);
                                                  },
                                                ),
                                                IconButton(
                                                  icon: const Icon(Icons.delete,
                                                      color: Colors.red),
                                                  onPressed: () =>
                                                      _confirmDeletePackage(
                                                          context,
                                                          l10n,
                                                          doc.id,
                                                          data),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                            ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _buildEconomyEditor(AppLocalizations l10n) {
    if (_loadingEconomy) {
      return const Center(child: CircularProgressIndicator());
    }
    return RefreshIndicator(
      onRefresh: _loadEconomy,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _numField(_coinRateTLCtrl, l10n.adminEconOneEarnedCoinTL),
            const SizedBox(height: 10),
            _numField(_coinRateUSDCtrl, l10n.adminEconOneEarnedCoinUSD),
            const SizedBox(height: 10),
            _numField(_authorShareCtrl, l10n.adminEconAuthorSharePct),
            const SizedBox(height: 10),
            _numField(_minWithdrawTLCtrl, l10n.adminEconMinWithdrawTL),
            const SizedBox(height: 10),
            _numField(_minWithdrawUSDCtrl, l10n.adminEconMinWithdrawUSD),
            const SizedBox(height: 10),
            _numField(_minSubCoinsCtrl, l10n.adminEconMinWriterSubCoins),
            const SizedBox(height: 10),
            _numField(_maxSubCoinsCtrl, l10n.adminEconMaxWriterSubCoins),
            const SizedBox(height: 18),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE05A3A),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: _savingEconomy ? null : _saveEconomy,
              icon: _savingEconomy
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white),
                    )
                  : const Icon(Icons.save_rounded),
              label: Text(l10n.adminEconSaveBtn),
            ),
          ],
        ),
      ),
    );
  }

  Widget _numField(TextEditingController ctrl, String label) {
    return TextField(
      controller: ctrl,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        isDense: true,
      ),
    );
  }
}
