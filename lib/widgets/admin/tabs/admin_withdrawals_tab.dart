import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import '../../skeleton/skeleton_loaders.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminWithdrawalsTab extends StatelessWidget {
  final String currencySym;
  final Future<void> Function(
    String requestId,
    String userId,
    double amount, {
    String? transferRef,
    String? adminNote,
  }) onApprove;
  final Future<void> Function(String requestId, {String? reason}) onReject;

  const AdminWithdrawalsTab({
    super.key,
    required this.currencySym,
    required this.onApprove,
    required this.onReject,
  });

  String _formatDate(Timestamp? timestamp) {
    if (timestamp == null) return "-";
    DateTime date = timestamp.toDate();
    return "${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}";
  }

  Future<void> _confirmAndProcess({
    required BuildContext context,
    required bool isApprove,
    required String docId,
    required String userId,
    required double amount,
    required String currency,
    required String fullName,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final inputCtrl = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(isApprove ? l10n.payAction : l10n.reject),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("$fullName · $amount $currency"),
            const SizedBox(height: 12),
            TextField(
              controller: inputCtrl,
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                labelText: isApprove
                    ? l10n.adminReceiptRefOptional
                    : l10n.adminRejectionReasonOptional,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: isApprove ? Colors.green : Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(isApprove ? l10n.payAction : l10n.reject),
          ),
        ],
      ),
    );
    final note = inputCtrl.text.trim();
    inputCtrl.dispose();
    if (confirmed != true) return;
    try {
      if (isApprove) {
        await onApprove(
          docId,
          userId,
          amount,
          transferRef: note.isNotEmpty ? note : null,
        );
      } else {
        await onReject(docId, reason: note.isNotEmpty ? note : null);
      }
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.success),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(e.toString()),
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
            final status = (data['status'] ?? 'pending').toString();
            final paymentInfo =
                (data['paymentInfo'] ?? data['iban'] ?? '').toString().trim();
            final reqCurrency = (data['currency'] ?? currencySym).toString();
            final transferRef = (data['transferRef'] ?? '').toString().trim();
            final rejectReason =
                (data['rejectionReason'] ?? data['adminNote'] ?? '').toString().trim();
            final verifiedIban = data['verifiedIban'] == true;
            Color color = (status == 'paid')
                ? Colors.green
                : (status == 'rejected' || status == 'cancelled'
                    ? Colors.red
                    : Colors.orange);
            return Card(
              child: ExpansionTile(
                leading: CircleAvatar(
                    backgroundColor: color.withValues(alpha: 0.2),
                    child: Icon(Icons.attach_money, color: color)),
                title: Text("${data['fullName']} - ${data['amount']} $reqCurrency"),
                subtitle: Text(l10n.durumStatus(status.toUpperCase())),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                            "IBAN: ${paymentInfo.isEmpty ? '-' : paymentInfo}${verifiedIban ? ' ✓' : ''}",
                            style: const TextStyle(fontWeight: FontWeight.bold)),
                        Text(l10n.tarihFormatted(_formatDate(data['requestedAt']))),
                        if (transferRef.isNotEmpty)
                          Text("Ref: $transferRef",
                              style: const TextStyle(
                                  color: Colors.green, fontWeight: FontWeight.w600)),
                        if (rejectReason.isNotEmpty)
                          Text(rejectReason,
                              style: const TextStyle(color: Colors.redAccent)),
                        if (status == 'pending') ...[
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              ElevatedButton(
                                  onPressed: () => _confirmAndProcess(
                                        context: context,
                                        isApprove: false,
                                        docId: doc.id,
                                        userId: (data['userId'] ?? '').toString(),
                                        amount: ((data['amount'] ?? 0) as num).toDouble(),
                                        currency: reqCurrency,
                                        fullName: (data['fullName'] ?? '').toString(),
                                      ),
                                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                                  child: Text(l10n.reject,
                                      style: const TextStyle(color: Colors.white))),
                              ElevatedButton(
                                  onPressed: () => _confirmAndProcess(
                                        context: context,
                                        isApprove: true,
                                        docId: doc.id,
                                        userId: (data['userId'] ?? '').toString(),
                                        amount: ((data['amount'] ?? 0) as num).toDouble(),
                                        currency: reqCurrency,
                                        fullName: (data['fullName'] ?? '').toString(),
                                      ),
                                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                                  child: Text(l10n.payAction,
                                      style: const TextStyle(color: Colors.white))),
                            ],
                          ),
                        ],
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
