import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../admin_info_card.dart';
import '../admin_action_tile.dart';

class AdminDashboardTab extends StatelessWidget {
  final bool isFixingData;
  final VoidCallback onShowNotification;
  final VoidCallback onShowLanguageNotification;
  final VoidCallback onCreateIndexes;
  final VoidCallback onRepairSystem;
  final VoidCallback? onRepairUserProfiles;

  const AdminDashboardTab({
    super.key,
    required this.isFixingData,
    required this.onShowNotification,
    required this.onShowLanguageNotification,
    required this.onCreateIndexes,
    required this.onRepairSystem,
    this.onRepairUserProfiles,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.yonetimPaneli, style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white
                  : Colors.grey[800],
            ),
          ),
          const SizedBox(height: 24),
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('store_sales')
                .snapshots(),
            builder: (context, saleSnap) {
              double totalRevenue = 0;
              int totalTransactions = 0;
              if (saleSnap.hasData) {
                for (var doc in saleSnap.data!.docs) {
                  final data = doc.data() as Map<String, dynamic>;
                  totalRevenue += (data['priceTL'] as num?)?.toDouble() ?? 0;
                }
                totalTransactions = saleSnap.data!.docs.length;
              }
              return StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('withdrawal_requests')
                    .where('status', isEqualTo: 'paid')
                    .snapshots(),
                builder: (context, withdrawSnap) {
                  double totalExpenses = 0;
                  if (withdrawSnap.hasData) {
                    for (var doc in withdrawSnap.data!.docs) {
                      totalExpenses += (doc['amount'] as num).toDouble();
                    }
                  }
                  double netProfit = totalRevenue - totalExpenses;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GridView.count(
                        crossAxisCount: 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: 1.4,
                        children: [
                          AdminInfoCard(
                              title: "GELİR",
                              value: "${totalRevenue.toStringAsFixed(0)} ₺",
                              color: Colors.green,
                              icon: Icons.trending_up),
                          AdminInfoCard(
                              title: "GİDER",
                              value: "${totalExpenses.toStringAsFixed(0)} ₺",
                              color: Colors.red,
                              icon: Icons.trending_down),
                          AdminInfoCard(
                              title: "KÂR",
                              value: "${netProfit.toStringAsFixed(0)} ₺",
                              color: Colors.blue,
                              icon: Icons.account_balance_wallet),
                          AdminInfoCard(
                              title: l10n.satis,
                              value: "$totalTransactions",
                              color: Colors.amber,
                              icon: Icons.shopping_bag),
                        ],
                      ),
                      const SizedBox(height: 32),
                      Text(l10n.quickActions, style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 16),
                      AdminActionTile(
                        title: l10n.topluSistemMesaji,
                        subtitle: l10n.tumKullanicilaraBildirimGonderir,
                        icon: Icons.campaign,
                        color: Colors.orange,
                        onTap: onShowNotification,
                      ),
                      AdminActionTile(
                        title: l10n.dileOzelTopluBildirim,
                        subtitle: l10n.kullanicilarinCihazDilineGoreEmojiliCicekli,
                        icon: Icons.translate_rounded,
                        color: Colors.pinkAccent,
                        onTap: onShowLanguageNotification,
                      ),
                      AdminActionTile(
                        title: l10n.siralamayiGuncelle,
                        subtitle: l10n.kayitSirasiVerileriniOnarir,
                        icon: Icons.shield,
                        color: Colors.amber,
                        isLoading: isFixingData,
                        onTap: onCreateIndexes,
                      ),
                      AdminActionTile(
                        title: l10n.kapsamliSistemOnarimi,
                        subtitle:
                            "Tüm hayalet verileri siler ve sayaçları gerçek verilere göre eşitler.",
                        icon: Icons.health_and_safety,
                        color: Colors.green,
                        isLoading: isFixingData,
                        onTap: onRepairSystem,
                      ),
                      if (onRepairUserProfiles != null)
                        AdminActionTile(
                          title: "Profil Onarımı (Auth Senkronizasyonu)",
                          subtitle:
                              "User_xxx kalan tüm kullanıcıların isimlerini Firebase Auth bilgileriyle eşleştirir.",
                          icon: Icons.person_search,
                          color: Colors.deepPurple,
                          isLoading: isFixingData,
                          onTap: onRepairUserProfiles!,
                        ),
                    ],
                  );
                },
              );
            },
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}
