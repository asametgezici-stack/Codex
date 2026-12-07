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
                .collection('purchases')
                .orderBy('createdAt', descending: true)
                .limit(150)
                .snapshots(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const NotificationListSkeleton();
              final q = _searchQuery.trim().toLowerCase();
              final filteredDocs = snapshot.data!.docs.where((doc) {
                if (q.isEmpty) return true;
                final data = doc.data() as Map<String, dynamic>;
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
              if (filteredDocs.isEmpty) return Center(child: Text(l10n.noRecordFound));
              return ListView.separated(
                itemCount: filteredDocs.length,
                separatorBuilder: (c, i) => const Divider(),
                itemBuilder: (context, index) {
                  final data = filteredDocs[index].data() as Map<String, dynamic>;
                  final type = (data['type'] ?? 'coins').toString();
                  final isStoryPurchase = type == 'full_purchase';
                  final title = (data['storyTitle'] ??
                          data['userName'] ??
                          data['productId'] ??
                          data['userId'] ??
                          l10n.bilinmiyor)
                      .toString();
                  final platform = (data['platform'] ?? '').toString();
                  final userLabel = (data['userEmail'] ?? data['userId'] ?? '').toString();
                  final ts = (data['createdAt'] ?? data['timestamp']) as Timestamp?;
                  final coins =
                      ((data['coinAmount'] ?? data['amount'] ?? data['price'] ?? 0) as num)
                          .toInt();
                  final priceTL = (data['priceTL'] as num?)?.toDouble();
                  return ListTile(
                    leading: CircleAvatar(
                        backgroundColor: isStoryPurchase ? Colors.indigo : Colors.green,
                        child: Icon(
                          isStoryPurchase ? Icons.menu_book_rounded : Icons.shopping_cart,
                          color: Colors.white,
                        )),
                    title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
                    subtitle: Text(
                      "${platform.isNotEmpty ? '${platform.toUpperCase()} · ' : ''}$userLabel\n${_formatDate(ts)}",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        if (priceTL != null && priceTL > 0)
                          Text("+${priceTL.toStringAsFixed(0)} ${data['currencyCode'] ?? '₺'}",
                              style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                        Text("$coins COIN",
                            style: TextStyle(
                              color: isStoryPurchase ? Colors.indigo : Colors.orange,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            )),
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
