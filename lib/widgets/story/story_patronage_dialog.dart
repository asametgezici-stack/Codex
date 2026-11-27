import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../services/patronage_service.dart';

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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF181828) : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        border: Border.all(
          color: Colors.amber.withValues(alpha: 0.3),
          width: 1.5,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 44,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFFD700), Color(0xFFFFA000)],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.amber.withValues(alpha: 0.4),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: const Icon(Icons.workspace_premium_rounded, color: Colors.black, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.yazarinMelekYatirimcisiOl, style: GoogleFonts.outfit(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    Text(l10n.hikayeyiErkenAsamadaDestekle, style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // 3 Tier Cards
          Row(
            children: [
              Expanded(
                child: _buildTierOption(
                  tier: PatronTier.silver,
                  title: l10n.gumus,
                  coins: 100,
                  color: const Color(0xFFC0C0C0),
                  isDark: isDark,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildTierOption(
                  tier: PatronTier.gold,
                  title: l10n.tierGold,
                  coins: 250,
                  color: const Color(0xFFFFD700),
                  isDark: isDark,
                  isPopular: true,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildTierOption(
                  tier: PatronTier.diamond,
                  title: "Elmas",
                  coins: 500,
                  color: const Color(0xFF00E5FF),
                  isDark: isDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Perks list
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.amber.shade50,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Colors.amber.withValues(alpha: 0.2),
              ),
            ),
            child: Column(
              children: [
                _buildPerkRow(l10n.perkPatronWall, isDark),
                const SizedBox(height: 6),
                _buildPerkRow(l10n.perkSecretEpilogue, isDark),
                const SizedBox(height: 6),
                _buildPerkRow(l10n.perkPatronBadge, isDark),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Action Button
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: _isLoading ? null : _handlePledge,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFB300),
                foregroundColor: Colors.black,
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: _isLoading
                  ? const CircularProgressIndicator(color: Colors.black)
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.stars_rounded, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          l10n.becomePatronWithCoins(_getTierCoins(_selectedTier)),
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildTierOption({
    required PatronTier tier,
    required String title,
    required int coins,
    required Color color,
    required bool isDark,
    bool isPopular = false,
  }) {
    final isSelected = _selectedTier == tier;

    return GestureDetector(
      onTap: () => setState(() => _selectedTier = tier),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? color.withValues(alpha: 0.18)
              : (isDark ? Colors.white.withValues(alpha: 0.03) : Colors.grey.shade100),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected ? color : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          children: [
            if (isPopular)
              Container(
                margin: const EdgeInsets.only(bottom: 6),
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(l10n.populer, style: GoogleFonts.outfit(
                    fontSize: 8,
                    fontWeight: FontWeight.w900,
                    color: Colors.black,
                  ),
                ),
              ),
            Icon(Icons.military_tech_rounded, color: color, size: 28),
            const SizedBox(height: 4),
            Text(
              title,
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              "$coins Coin",
              style: GoogleFonts.outfit(
                fontSize: 12,
                color: color,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPerkRow(String text, bool isDark) {
    return Row(
      children: [
        const Icon(Icons.check_circle_rounded, size: 15, color: Colors.green),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.outfit(
              fontSize: 12,
              color: isDark ? Colors.white70 : Colors.black87,
            ),
          ),
        ),
      ],
    );
  }
}
