import 'package:flutter/material.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_buttons.dart';

class TagAndCharacterInput extends StatelessWidget {
  final TextEditingController controller;
  final List<String> items;
  final String hintText;
  final IconData icon;
  final VoidCallback onAdd;
  final Function(String) onDelete;
  final bool isTag;

  const TagAndCharacterInput({
    super.key,
    required this.controller,
    required this.items,
    required this.hintText,
    required this.icon,
    required this.onAdd,
    required this.onDelete,
    this.isTag = false,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final Color chipColor = isTag ? t.petrolTeal : t.signalCoral;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                style: FolioTypography.body(color: t.inkPrimary),
                decoration: InputDecoration(
                  hintText: hintText,
                  hintStyle:
                      FolioTypography.body(fontSize: 13, color: t.inkMuted),
                  filled: true,
                  fillColor: t.surfaceCard,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    borderSide: BorderSide(
                        color: t.borderSubtle, width: FolioMetrics.hairline),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    borderSide: BorderSide(
                        color: t.borderSubtle, width: FolioMetrics.hairline),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    borderSide: BorderSide(color: t.signalCoral, width: 1.4),
                  ),
                  prefixIcon: Icon(icon, color: t.inkSecondary),
                ),
                onSubmitted: (_) => onAdd(),
              ),
            ),
            const SizedBox(width: 8),
            FolioIconButton(
              icon: Icons.add_rounded,
              onPressed: onAdd,
              size: 50,
              backgroundColor: t.signalCoral,
              iconColor: Colors.white,
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: items
              .map(
                (item) => Chip(
                  label: Text(isTag ? "#$item" : item),
                  onDeleted: () => onDelete(item),
                  deleteIconColor: chipColor,
                  backgroundColor: chipColor.withValues(alpha: 0.12),
                  side: BorderSide(
                    color: chipColor.withValues(alpha: 0.35),
                    width: FolioMetrics.hairline,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.innerRadius),
                  ),
                  labelStyle: FolioTypography.mono(
                    color: chipColor,
                    fontSize: 11,
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
