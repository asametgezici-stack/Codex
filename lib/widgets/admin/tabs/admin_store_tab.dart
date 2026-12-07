import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../skeleton/skeleton_loaders.dart';

class AdminStoreTab extends StatelessWidget {
  final Function(DocumentSnapshot?) onShowDialog;
  final Function(String) onDelete;

  const AdminStoreTab({
    super.key,
    required this.onShowDialog,
    required this.onDelete,
  });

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
        content: Text(
          l10n.adminStoreDeletePkgConfirm(amount.toString()),
        ),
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
      await onDelete(docId);
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.adminStorePkgRemoved),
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
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('coin_packages')
          .orderBy('price', descending: false)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const SearchResultSkeleton();
        if (snapshot.data!.docs.isEmpty) return Center(child: Text(l10n.noPackagesAdd));
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: snapshot.data!.docs.length,
          itemBuilder: (context, index) {
            final doc = snapshot.data!.docs[index];
            final data = doc.data() as Map<String, dynamic>;
            return Card(
              child: ListTile(
                leading: CircleAvatar(
                    backgroundColor: Colors.orange.withValues(alpha: 0.2),
                    child: const Icon(Icons.diamond, color: Colors.orange)),
                title: Text("${data['amount']} CODEX COIN", style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(
                    "ID: ${data['productId'] ?? '-'} | ${data['price']} ₺ / ${data['priceUSD'] ?? '-'} \$",
                    style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(icon: const Icon(Icons.edit, color: Colors.blue), onPressed: () => onShowDialog(doc)),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _confirmDeletePackage(context, l10n, doc.id, data),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
