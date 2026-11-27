import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class EarningsDetailCard extends StatelessWidget {
  final String title;
  final double gross;
  final String tax;
  final double taxAmount;
  final double net;
  final IconData icon;
  final Color color;
  final String currencySym;

  const EarningsDetailCard({
    super.key,
    required this.title,
    required this.gross,
    required this.tax,
    required this.taxAmount,
    required this.net,
    required this.icon,
    required this.color,
    required this.currencySym,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1F1F23) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isDark ? Colors.white10 : Colors.grey[100]!)),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8)),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 8),
              Text(title,
                  style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: isDark ? Colors.white : Colors.black87)),
            ],
          ),
          const SizedBox(height: 16),
          _buildRow(l10n.grossEarnings, "${gross.toStringAsFixed(2)} $currencySym"),
          _buildRow("${l10n.systemDeduction} ($tax):",
              "-${taxAmount.toStringAsFixed(2)} $currencySym",
              color: Colors.redAccent),
          const Padding(
              padding: EdgeInsets.symmetric(vertical: 4),
              child: Divider(color: Colors.white10)),
          _buildRow(l10n.netEarnings, "${net.toStringAsFixed(2)} $currencySym",
              isBold: true, color: const Color(0xFF00F593)),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isBold = false, Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFFADADB8),
                  fontWeight: FontWeight.w500)),
          Text(value,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: isBold ? FontWeight.w900 : FontWeight.w600,
                  color: color)),
        ],
      ),
    );
  }
}
