import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';

class TipDialog extends StatelessWidget {
  final Function(int amount) onTipSelected;

  const TipDialog({
    super.key,
    required this.onTipSelected,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return Container(
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(FolioMetrics.outerRadius + 4),
        ),
        border: Border(
          top: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
      ),
      padding: EdgeInsets.fromLTRB(
        20,
        14,
        20,
        MediaQuery.of(context).padding.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 38,
            height: 4,
            margin: const EdgeInsets.only(bottom: 18),
            decoration: BoxDecoration(
              color: t.borderSubtle,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          FolioMonoBadge(
            label: folioUpper(context, l10n.supportAuthor),
            backgroundColor: t.signalCoral.withValues(alpha: 0.12),
            textColor: t.signalCoral,
            borderColor: t.signalCoral.withValues(alpha: 0.25),
            fontSize: 13,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5.5),
          ),
          const SizedBox(height: 10),
          Text(
            l10n.supportAuthorBody,
            textAlign: TextAlign.center,
            style: FolioTypography.body(
              fontSize: 13.5,
              color: t.inkSecondary,
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Expanded(child: _buildTipOption(context, 10, "☕")),
              const SizedBox(width: 8),
              Expanded(child: _buildTipOption(context, 50, "🍰")),
              const SizedBox(width: 8),
              Expanded(child: _buildTipOption(context, 100, "💎")),
              const SizedBox(width: 8),
              Expanded(child: _buildTipOption(context, 500, "👑")),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTipOption(BuildContext context, int amount, String emoji) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    return FolioBentoCard(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
      borderRadius: FolioMetrics.midRadius,
      onTap: () {
        Navigator.pop(context);
        onTipSelected(amount);
      },
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: t.signalCoral.withValues(alpha: 0.1),
              shape: BoxShape.circle,
              border: Border.all(
                color: t.signalCoral.withValues(alpha: 0.3),
                width: FolioMetrics.hairline,
              ),
            ),
            child: Center(
              child: Text(emoji, style: const TextStyle(fontSize: 24)),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "$amount",
            style: FolioTypography.display(
              fontWeight: FontWeight.w800,
              color: t.inkPrimary,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            folioUpper(context, l10n.coin),
            style: FolioTypography.mono(
              fontWeight: FontWeight.w600,
              color: t.inkMuted,
              fontSize: 9.5,
            ),
          ),
        ],
      ),
    );
  }
}
