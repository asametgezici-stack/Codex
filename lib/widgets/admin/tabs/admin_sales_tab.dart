import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../skeleton/skeleton_loaders.dart';

class AdminSalesTab extends StatefulWidget {
  final String currencySym;
  const AdminSalesTab({super.key, required this.currencySym});

  @override
  State<AdminSalesTab> createState() => _AdminSalesTabState();
}

class _AdminSalesTabState extends State<AdminSalesTab> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  String _searchQuery = "";

  String _formatDate(Timestamp? timestamp) {
    if (timestamp == null) return "-";
    DateTime date = timestamp.toDate();
    return "${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute}";
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            decoration: InputDecoration(labelText: l10n.searchNameOrEmail,
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder()),
            onChanged: (val) => setState(() => _searchQuery = val),
          ),
        ),
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('store_sales')
                .orderBy('timestamp', descending: true)
                .snapshots(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const NotificationListSkeleton();
              final filteredDocs = snapshot.data!.docs.where((doc) {
                final data = doc.data() as Map<String, dynamic>;
                final name = (data['userName'] ?? "").toString().toLowerCase();
                final email = (data['userEmail'] ?? "").toString().toLowerCase();
                return name.contains(_searchQuery.toLowerCase()) ||
                    email.contains(_searchQuery.toLowerCase());
              }).toList();
              if (filteredDocs.isEmpty) return Center(child: Text(l10n.noRecordFound));
              return ListView.separated(
                itemCount: filteredDocs.length,
                separatorBuilder: (c, i) => const Divider(),
                itemBuilder: (context, index) {
                  final data = filteredDocs[index].data() as Map<String, dynamic>;
                  return ListTile(
                    leading: const CircleAvatar(
                        backgroundColor: Colors.green,
                        child: Icon(Icons.shopping_cart, color: Colors.white)),
                    title: Text(data['userName'] ?? "BİLİNMİYOR"),
                    subtitle: Text("${data['userEmail']}\n${_formatDate(data['timestamp'])}"),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text("+${data['priceTL'] ?? 0} ${data['currencyCode'] ?? '₺'}",
                            style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                        Text("${data['coinAmount'] ?? 0} COIN",
                            style: const TextStyle(color: Colors.orange, fontSize: 12)),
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
