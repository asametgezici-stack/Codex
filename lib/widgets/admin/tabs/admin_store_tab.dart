import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminStoreTab extends StatelessWidget {
  final Function(DocumentSnapshot?) onShowDialog;
  final Function(String) onDelete;

  const AdminStoreTab({
    super.key,
    required this.onShowDialog,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('coin_packages')
          .orderBy('price', descending: false)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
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
                    backgroundColor: Colors.orange.withOpacity(0.2),
                    child: const Icon(Icons.diamond, color: Colors.orange)),
                title: Text("${data['amount']} CODEX COIN", style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(
                    "ID: ${data['productId'] ?? '-'} | ${data['price']} ₺ / ${data['priceUSD'] ?? '-'} \$",
                    style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(icon: const Icon(Icons.edit, color: Colors.blue), onPressed: () => onShowDialog(doc)),
                    IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => onDelete(doc.id)),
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
