import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import '../../skeleton/skeleton_loaders.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminWithdrawalsTab extends StatelessWidget {
  final String currencySym;
  final Function(String, String, double) onApprove;
  final Function(String) onReject;

  const AdminWithdrawalsTab({
    super.key,
    required this.currencySym,
    required this.onApprove,
    required this.onReject,
  });

  String _formatDate(Timestamp? timestamp) {
    if (timestamp == null) return "-";
    DateTime date = timestamp.toDate();
    return "${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute}";
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('withdrawal_requests')
          .orderBy('requestedAt', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const NotificationListSkeleton();
        if (snapshot.data!.docs.isEmpty) return Center(child: Text(l10n.noRequests));
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: snapshot.data!.docs.length,
          itemBuilder: (context, index) {
            final doc = snapshot.data!.docs[index];
            final data = doc.data() as Map<String, dynamic>;
            final status = data['status'];
            final paymentInfo =
                (data['paymentInfo'] ?? data['iban'] ?? '').toString().trim();
            final reqCurrency = (data['currency'] ?? currencySym).toString();
            Color color = (status == 'paid')
                ? Colors.green
                : (status == 'rejected' ? Colors.red : Colors.orange);
            return Card(
              child: ExpansionTile(
                leading: CircleAvatar(
                    backgroundColor: color.withValues(alpha: 0.2),
                    child: Icon(Icons.attach_money, color: color)),
                title: Text("${data['fullName']} - ${data['amount']} $reqCurrency"),
                subtitle: Text(l10n.durumStatus(status.toString().toUpperCase())),
                children: [
                   Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                            "IBAN: ${paymentInfo.isEmpty ? '-' : paymentInfo}",
                            style: const TextStyle(fontWeight: FontWeight.bold)),
                        Text(l10n.tarihFormatted(_formatDate(data['requestedAt']))),
                        if (status == 'pending')
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              ElevatedButton(
                                  onPressed: () => onReject(doc.id),
                                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                                  child: Text(l10n.reject, style: TextStyle(color: Colors.white))),
                              ElevatedButton(
                                  onPressed: () async {
                                    final messenger =
                                        ScaffoldMessenger.of(context);
                                    try {
                                      await onApprove(
                                          doc.id,
                                          (data['userId'] ?? '').toString(),
                                          ((data['amount'] ?? 0) as num)
                                              .toDouble());
                                    } catch (e) {
                                      if (context.mounted) {
                                        messenger.showSnackBar(
                                          SnackBar(
                                            content: Text(e.toString()),
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                      }
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                                  child: Text(l10n.payAction, style: TextStyle(color: Colors.white))),
                            ],
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
