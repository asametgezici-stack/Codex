import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class UserBadgeWidget extends StatelessWidget {
  final Map<String, dynamic> userData;
  final double iconSize;

  const UserBadgeWidget({
    super.key,
    required this.userData,
    this.iconSize = 18,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bool isPremium = userData['isPremium'] ?? false;
    final bool isVerified = userData['isVerified'] ?? false;
    final dynamic rawJoinIndex = userData['joinIndex'];
    int? joinIndex;
    if (rawJoinIndex is int) {
      joinIndex = rawJoinIndex;
    } else if (rawJoinIndex is num) {
      joinIndex = rawJoinIndex.toInt();
    } else if (rawJoinIndex is String) {
      joinIndex = int.tryParse(rawJoinIndex);
    }
    // Yalnızca 1 ile 1000 arasındaki gerçek kayıt sıraları Öncü (Pioneer) rozeti alır
    final bool isPioneer = joinIndex != null && joinIndex > 0 && joinIndex <= 1000;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // ─── Premium Badge (always first) ───
        if (isPremium)
          Padding(
            padding: const EdgeInsets.only(left: 4.0),
            child: Tooltip(
              triggerMode: TooltipTriggerMode.longPress,
              padding: const EdgeInsets.all(12),
              message: l10n.codexPremium1,
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade900.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(8),
              ),
              textStyle: const TextStyle(color: Colors.white, fontSize: 12),
              child: ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [Color(0xFF8B5CF6), Color(0xFFFFD700)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ).createShader(bounds),
                child: Icon(
                  Icons.workspace_premium_rounded,
                  color: Colors.white,
                  size: iconSize,
                ),
              ),
            ),
          ),
        // ─── Pioneer Badge (İlk 1000 Kullanıcı) ───
        if (isPioneer)
          Padding(
            padding: const EdgeInsets.only(left: 4.0),
            child: Tooltip(
              triggerMode: TooltipTriggerMode.longPress,
              padding: const EdgeInsets.all(12),
              message:
                  "${l10n.pioneerBadge} #$joinIndex\n${l10n.pioneerBadgeDesc}\n${l10n.registrationRank(joinIndex)}",
              decoration: BoxDecoration(
                color: Colors.amber.shade900.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(8),
              ),
              textStyle: const TextStyle(color: Colors.white, fontSize: 12),
              child: Icon(
                Icons.stars_rounded,
                color: Colors.amber,
                size: iconSize,
              ),
            ),
          ),
        // ─── Verified Badge ───
        if (isVerified)
          Padding(
            padding: const EdgeInsets.only(left: 4.0),
            child: Tooltip(
              triggerMode: TooltipTriggerMode.longPress,
              padding: const EdgeInsets.all(12),
              message: "${l10n.verifiedBadge}\n${l10n.verifiedBadgeDesc}",
              decoration: BoxDecoration(
                color: const Color(0xFFE84A27).withValues(alpha: 0.92),
                borderRadius: BorderRadius.circular(8),
              ),
              textStyle: const TextStyle(color: Colors.white, fontSize: 12),
              child: Icon(
                Icons.verified,
                color: const Color(0xFFE84A27),
                size: iconSize,
              ),
            ),
          ),
      ],
    );
  }
}
