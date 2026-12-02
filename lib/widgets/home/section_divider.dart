import 'package:flutter/material.dart';
import '../../theme/mobile_folio_theme.dart';

enum SectionDividerStyle {
  gradientLine,
  dottedLine,
  gradientFade,
}

/// Swiss technical hairline section divider replacing legacy purple gradients.
class SectionDivider extends StatelessWidget {
  final SectionDividerStyle style;
  final double verticalPadding;

  const SectionDivider({
    super.key,
    this.style = SectionDividerStyle.gradientLine,
    this.verticalPadding = 14,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.folio;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: verticalPadding),
      child: switch (style) {
        SectionDividerStyle.dottedLine => Row(
            children: [
              Expanded(child: Divider(color: t.borderSubtle, height: 1)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  '//',
                  style: FolioTypography.mono(
                    color: t.signalCoral,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Expanded(child: Divider(color: t.borderSubtle, height: 1)),
            ],
          ),
        _ => Row(
            children: [
              Container(
                width: 18,
                height: 2,
                color: t.signalCoral,
              ),
              const SizedBox(width: 8),
              Expanded(child: Divider(color: t.borderSubtle, height: 1)),
            ],
          ),
      },
    );
  }
}
