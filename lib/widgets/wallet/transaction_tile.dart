import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/wallet_service.dart';

class TransactionTile extends StatelessWidget {
  final Map<String, dynamic> tx;
  final bool isLocal;
  final String currencySym;
  final double usdRate;

  const TransactionTile({
    super.key,
    required this.tx,
    required this.isLocal,
    required this.currencySym,
    required this.usdRate,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    final isSub = tx['type'].toString().contains('subscription');
    final int? duration = tx['durationMonths'];
    double amt = (tx['amount'] as num).toDouble();

    double taxRate = isSub ? WalletService.subTax : WalletService.giftTax;
    double coinRate = isLocal ? WalletService.coinToTLRate : WalletService.coinToUSDRate;
    double grossAmt = isSub ? (isLocal ? amt : amt / usdRate) : amt * coinRate;
    double netAmt = grossAmt * (1 - taxRate);
    double deduction = grossAmt * taxRate;

    final timestamp = tx['timestamp'] as Timestamp?;
    final dateStr = timestamp != null
        ? "${timestamp.toDate().day} ${DateFormat.MMM(Localizations.localeOf(context).toString()).format(DateTime(2024, timestamp.toDate().month))} ${timestamp.toDate().hour}:${timestamp.toDate().minute.toString().padLeft(2, '0')}"
        : "";

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1F1F23) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? Colors.white10 : Colors.grey[100]!),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 48, height: 48,
          decoration: BoxDecoration(
            color: (isSub ? const Color(0xFF9146FF) : Colors.orange).withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(isSub ? Icons.stars : Icons.card_giftcard,
              color: isSub ? const Color(0xFF9146FF) : Colors.orange,
              size: 24),
        ),
        title: Text(
          isSub ? "${tx['readerName']} - ${duration ?? 1} ${l10n.months} ${l10n.subscriptionActive}" : "${tx['readerName']} ${l10n.tipSent}",
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: isDark ? Colors.white : Colors.black87),
        ),
        subtitle: Text(dateStr, style: const TextStyle(fontSize: 11, color: Color(0xFFADADB8))),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text("+${netAmt.toStringAsFixed(2)} $currencySym",
              style: TextStyle(fontWeight: FontWeight.w900, color: isSub ? const Color(0xFF9146FF) : const Color(0xFF00F593), fontSize: 15),
            ),
            const SizedBox(height: 2),
            Text("-${deduction.toStringAsFixed(2)} $currencySym",
              style: const TextStyle(fontSize: 9, color: Colors.redAccent, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
