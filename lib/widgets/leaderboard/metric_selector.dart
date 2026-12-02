import 'package:flutter/material.dart';
import '../../theme/mobile_folio_theme.dart';

class MetricSelector extends StatelessWidget {
  final Map<String, String> metrics;
  final String selectedMetricKey;
  final Function(String) onMetricSelected;

  const MetricSelector({
    super.key,
    required this.metrics,
    required this.selectedMetricKey,
    required this.onMetricSelected,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    return SizedBox(
      height: 44,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        children: metrics.entries.map((entry) {
          final isSelected = selectedMetricKey == entry.key;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => onMetricSelected(entry.key),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? t.contrastBlock : t.surfaceCard,
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  border: Border.all(
                    color: isSelected ? t.contrastBlock : t.borderSubtle,
                    width: FolioMetrics.hairline,
                  ),
                ),
                child: Center(
                  child: Text(
                    entry.value,
                    style: FolioTypography.mono(
                      color: isSelected ? t.contrastInk : t.inkSecondary,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
