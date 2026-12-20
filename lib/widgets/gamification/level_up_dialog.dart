import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';

/// Nocturnal Literary celebratory dialog shown when a user reaches a new XP level.
class LevelUpDialog extends StatefulWidget {
  final int newLevel;
  final int bonusCoins;

  const LevelUpDialog({
    super.key,
    required this.newLevel,
    this.bonusCoins = 0,
  });

  static Future<void> show(
    BuildContext context, {
    required int newLevel,
    int bonusCoins = 0,
  }) {
    return showDialog<void>(
      context: context,
      builder: (_) => LevelUpDialog(
        newLevel: newLevel,
        bonusCoins: bonusCoins,
      ),
    );
  }

  @override
  State<LevelUpDialog> createState() => _LevelUpDialogState();
}

class _LevelUpDialogState extends State<LevelUpDialog> {
  late final ConfettiController _confetti;

  @override
  void initState() {
    super.initState();
    _confetti = ConfettiController(duration: const Duration(seconds: 2))
      ..play();
  }

  @override
  void dispose() {
    _confetti.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF0E1017),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: const Color(0xFFF97316).withValues(alpha: 0.55),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFF97316).withValues(alpha: 0.22),
                  blurRadius: 28,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 68,
                  height: 68,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFFF97316).withValues(alpha: 0.16),
                    border: Border.all(
                      color: const Color(0xFFF97316),
                      width: 2,
                    ),
                  ),
                  child: const Icon(
                    Icons.auto_awesome_rounded,
                    color: Color(0xFFF97316),
                    size: 32,
                  ),
                ),
                const SizedBox(height: 16),
                FolioMonoBadge(
                  label: '${l10n.webLevelUpper} ${widget.newLevel}',
                  backgroundColor:
                      const Color(0xFFF97316).withValues(alpha: 0.2),
                  textColor: const Color(0xFFF97316),
                  borderColor:
                      const Color(0xFFF97316).withValues(alpha: 0.45),
                ),
                const SizedBox(height: 12),
                Text(
                  'LVL ${widget.newLevel}',
                  style: FolioTypography.display(
                    fontSize: 34,
                    fontWeight: FontWeight.w900,
                    color: const Color(0xFFFAF7F2),
                  ),
                ),
                if (widget.bonusCoins > 0) ...[
                  const SizedBox(height: 10),
                  FolioMonoBadge(
                    label: '+${widget.bonusCoins} Codex Coin',
                    backgroundColor:
                        const Color(0xFFD4AF37).withValues(alpha: 0.2),
                    textColor: const Color(0xFFFBBF24),
                    borderColor:
                        const Color(0xFFD4AF37).withValues(alpha: 0.45),
                  ),
                ],
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF97316),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      l10n.continueBtn,
                      style: FolioTypography.display(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          ConfettiWidget(
            confettiController: _confetti,
            blastDirectionality: BlastDirectionality.explosive,
            colors: const [
              Color(0xFFF97316),
              Color(0xFFD4AF37),
              Color(0xFFFAF7F2),
            ],
          ),
        ],
      ),
    );
  }
}
