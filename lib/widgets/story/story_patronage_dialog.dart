import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import '../../services/patronage_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../mobile/folio_buttons.dart';

class StoryPatronageDialog extends StatefulWidget {
  final String storyId;
  final String storyTitle;

  const StoryPatronageDialog({
    super.key,
    required this.storyId,
    required this.storyTitle,
  });

  static void show(BuildContext context, String storyId, String storyTitle) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => StoryPatronageDialog(
        storyId: storyId,
        storyTitle: storyTitle,
      ),
    );
  }

  @override
  State<StoryPatronageDialog> createState() => _StoryPatronageDialogState();
}

class _StoryPatronageDialogState extends State<StoryPatronageDialog> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  PatronTier _selectedTier = PatronTier.gold;
  bool _isLoading = false;

  int _getTierCoins(PatronTier tier) {
    switch (tier) {
      case PatronTier.diamond:
        return 500;
      case PatronTier.gold:
        return 250;
      case PatronTier.silver:
        return 100;
    }
  }

  Future<void> _handlePledge() async {
    setState(() => _isLoading = true);
    final coins = _getTierCoins(_selectedTier);

    final success = await PatronageService.instance.becomePatron(
      storyId: widget.storyId,
      storyTitle: widget.storyTitle,
      tier: _selectedTier,
      coinAmount: coins,
    );

    if (mounted) {
      final l10n = AppLocalizations.of(context)!;
      setState(() => _isLoading = false);
      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            success
                ? l10n.angelInvestorSuccess(widget.storyTitle)
                : l10n.angelInvestorFailed,
          ),
          backgroundColor: success ? Colors.amber.shade800 : Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(FolioMetrics.outerRadius),
        ),
        border: Border(
          top: BorderSide(color: t.borderSubtle),
          left: BorderSide(color: t.borderSubtle),
          right: BorderSide(color: t.borderSubtle),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 38,
              height: 4,
              decoration: BoxDecoration(
                color: t.borderSubtle,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Header
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: t.contrastBlock,
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                ),
                child: Icon(
                  Icons.workspace_premium_rounded,
                  color: t.signalCoral,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FolioMonoBadge(
                      label: folioUpper(context, l10n.supportAuthor),
                      backgroundColor: t.signalCoral.withValues(alpha: 0.14),
                      textColor: t.signalCoral,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.yazarinMelekYatirimcisiOl,
                      style: FolioTypography.display(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: t.inkPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.hikayeyiErkenAsamadaDestekle,
                      style: FolioTypography.body(
                        fontSize: 12.5,
                        color: t.inkSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // 3 Tier Cards
          Row(
            children: [
              Expanded(
                child: _buildTierOption(
                  t: t,
                  tier: PatronTier.silver,
                  title: l10n.gumus,
                  coins: 100,
                  accentColor: t.inkSecondary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildTierOption(
                  t: t,
                  tier: PatronTier.gold,
                  title: l10n.tierGold,
                  coins: 250,
                  accentColor: t.signalCoral,
                  popularLabel: l10n.populer,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildTierOption(
                  t: t,
                  tier: PatronTier.diamond,
                  title: l10n.tierDiamond,
                  coins: 500,
                  accentColor: t.petrolTeal,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Perks list
          FolioBentoCard(
            padding: const EdgeInsets.all(14),
            borderRadius: FolioMetrics.midRadius,
            backgroundColor: t.surfaceElevated,
            borderColor: t.borderSubtle,
            enableHaptics: false,
            child: Column(
              children: [
                _buildPerkRow(t, l10n.perkPatronWall),
                const SizedBox(height: 8),
                _buildPerkRow(t, l10n.perkSecretEpilogue),
                const SizedBox(height: 8),
                _buildPerkRow(t, l10n.perkPatronBadge),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Action Button
          FolioTactileButton(
            label: l10n.becomePatronWithCoins(_getTierCoins(_selectedTier)),
            leadingIcon: Icons.stars_rounded,
            variant: FolioButtonVariant.primaryCoral,
            phase: _isLoading ? FolioButtonPhase.loading : FolioButtonPhase.idle,
            expanded: true,
            height: 52,
            onPressed: _isLoading ? null : _handlePledge,
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildTierOption({
    required FolioTokens t,
    required PatronTier tier,
    required String title,
    required int coins,
    required Color accentColor,
    String? popularLabel,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final isSelected = _selectedTier == tier;
    final cardBg = isSelected ? t.contrastBlock : t.surfaceElevated;
    final titleColor = isSelected ? t.contrastInk : t.inkPrimary;
    final coinColor = isSelected ? t.signalCoral : accentColor;

    return FolioBentoCard(
      onTap: () => setState(() => _selectedTier = tier),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      borderRadius: FolioMetrics.midRadius,
      backgroundColor: cardBg,
      borderColor: isSelected ? t.signalCoral : t.borderSubtle,
      child: Column(
        children: [
          if (popularLabel != null) ...[
            FolioMonoBadge(
              label: popularLabel.toUpperCase(),
              backgroundColor: t.signalCoral,
              textColor: Colors.white,
              fontSize: 8.5,
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            ),
            const SizedBox(height: 6),
          ],
          Icon(
            Icons.military_tech_rounded,
            color: coinColor,
            size: 26,
          ),
          const SizedBox(height: 6),
          Text(
            title,
            style: FolioTypography.display(
              fontWeight: FontWeight.w700,
              fontSize: 13.5,
              color: titleColor,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            "$coins ${folioUpper(context, l10n.coin)}",
            style: FolioTypography.mono(
              fontSize: 11,
              color: coinColor,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPerkRow(FolioTokens t, String text) {
    return Row(
      children: [
        Icon(Icons.check_circle_rounded, size: 16, color: t.statusSuccess),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: FolioTypography.body(
              fontSize: 12.5,
              color: t.inkPrimary,
            ),
          ),
        ),
      ],
    );
  }
}
