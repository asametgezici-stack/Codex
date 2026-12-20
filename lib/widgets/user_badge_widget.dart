import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../providers/premium_provider.dart' show parsePremiumExpiryDate;
import '../services/my_subscribers_service.dart';

class UserBadgeWidget extends StatelessWidget {
  final Map<String, dynamic> userData;
  final double iconSize;

  /// Optional target user UID. When provided (or present in `userData['uid']` / `userData['id']`),
  /// renders a compact writer-only "Abonen" badge EXCLUSIVELY if the currently signed-in user
  /// is the writer to whom this user holds an active, unexpired subscription.
  final String? userId;

  const UserBadgeWidget({
    super.key,
    required this.userData,
    this.iconSize = 18,
    this.userId,
  });

  /// Returns true only when `isPremium == true` and `premiumExpiryDate` (if present)
  /// has not passed. Matches backend `hasActivePremium` and web `isActivePremiumUser`.
  static bool isActivePremium(Map<String, dynamic>? data) {
    if (data == null || data['isPremium'] != true) return false;
    final expiry = parsePremiumExpiryDate(data['premiumExpiryDate']);
    if (expiry == null) return true;
    return expiry.isAfter(DateTime.now());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bool isPremium = isActivePremium(userData);
    final bool isVerified = userData['isVerified'] ?? false;
    // Verified Founding Author (First 100 Verified Authors — strictly separate from legacy `isFounder`!)
    final bool isFoundingAuthor = userData['isFoundingAuthor'] == true;
    final dynamic rawFoundingNum = userData['foundingAuthorNumber'];
    int? foundingAuthorNumber;
    if (rawFoundingNum is int) {
      foundingAuthorNumber = rawFoundingNum;
    } else if (rawFoundingNum is num) {
      foundingAuthorNumber = rawFoundingNum.toInt();
    } else if (rawFoundingNum is String) {
      foundingAuthorNumber = int.tryParse(rawFoundingNum);
    }
    final dynamic rawJoinIndex = userData['joinIndex'];
    int? joinIndex;
    if (rawJoinIndex is int) {
      joinIndex = rawJoinIndex;
    } else if (rawJoinIndex is num) {
      joinIndex = rawJoinIndex.toInt();
    } else if (rawJoinIndex is String) {
      joinIndex = int.tryParse(rawJoinIndex);
    }
    // Kurucu bayrağı veya 1..1000 gerçek kayıt sırası Öncü (Pioneer) rozeti alır
    final bool isPioneer = userData['isFounder'] == true ||
        (joinIndex != null && joinIndex > 0 && joinIndex <= 1000);
    final String? resolvedUid = (userId ??
            userData['uid'] ??
            userData['userId'] ??
            userData['id'])
        ?.toString()
        .trim();

    Widget buildWriterSubscriberChip() {
      if (resolvedUid == null || resolvedUid.isEmpty) {
        return const SizedBox.shrink();
      }
      MySubscribersService.instance.ensureStarted();
      return ValueListenableBuilder<int>(
        valueListenable: MySubscribersService.instance.version,
        builder: (context, _, __) {
          if (!MySubscribersService.instance.isMyActiveSubscriber(resolvedUid)) {
            return const SizedBox.shrink();
          }
          final l10n = AppLocalizations.of(context)!;
          final String chipLabel = l10n.subYourSubscriberLabel;
          final String tooltipMsg = l10n.subYourSubscriberTooltip;
          return Padding(
            padding: const EdgeInsets.only(left: 5.0),
            child: Tooltip(
              triggerMode: TooltipTriggerMode.longPress,
              padding: const EdgeInsets.all(10),
              message: tooltipMsg,
              decoration: BoxDecoration(
                color: const Color(0xFF065F46).withValues(alpha: 0.94),
                borderRadius: BorderRadius.circular(8),
              ),
              textStyle: const TextStyle(color: Colors.white, fontSize: 12),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: iconSize <= 15 ? 5 : 7,
                  vertical: iconSize <= 15 ? 1.5 : 2,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(99),
                  border: Border.all(
                    color: const Color(0xFF10B981).withValues(alpha: 0.45),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.volunteer_activism_rounded,
                      color: const Color(0xFF059669),
                      size: (iconSize * 0.72).clamp(10.0, 14.0),
                    ),
                    const SizedBox(width: 3),
                    Text(
                      chipLabel,
                      style: TextStyle(
                        color: const Color(0xFF059669),
                        fontSize: (iconSize * 0.62).clamp(9.5, 11.5),
                        fontWeight: FontWeight.w800,
                        height: 1.1,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    }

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
        // ─── Verified Founding Author Seal (First 100 Verified Authors) ───
        if (isFoundingAuthor)
          Padding(
            padding: const EdgeInsets.only(left: 4.0),
            child: Tooltip(
              triggerMode: TooltipTriggerMode.longPress,
              padding: const EdgeInsets.all(12),
              message: foundingAuthorNumber != null && foundingAuthorNumber > 0
                  ? "${l10n.foundingAuthorBadgeNum('$foundingAuthorNumber')}\n${l10n.foundingAuthorBenefitZeroFee}"
                  : "${l10n.foundingAuthorBadge}\n${l10n.foundingAuthorBenefitZeroFee}",
              decoration: BoxDecoration(
                color: const Color(0xFF0E1017).withValues(alpha: 0.96),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: const Color(0xFFF59E0B).withValues(alpha: 0.65),
                ),
              ),
              textStyle: const TextStyle(color: Color(0xFFFAF7F2), fontSize: 12),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: iconSize <= 15 ? 4.5 : 6,
                  vertical: iconSize <= 15 ? 1.5 : 2,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF0E1017),
                  borderRadius: BorderRadius.circular(99),
                  border: Border.all(
                    color: const Color(0xFFF59E0B).withValues(alpha: 0.85),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.workspace_premium_rounded,
                      color: const Color(0xFFF59E0B),
                      size: (iconSize * 0.72).clamp(11.0, 15.0),
                    ),
                    if (foundingAuthorNumber != null &&
                        foundingAuthorNumber > 0) ...[
                      const SizedBox(width: 2.5),
                      Text(
                        '#$foundingAuthorNumber',
                        style: TextStyle(
                          color: const Color(0xFFFDE68A),
                          fontSize: (iconSize * 0.56).clamp(9.0, 11.0),
                          fontWeight: FontWeight.w800,
                          height: 1.05,
                        ),
                      ),
                    ],
                  ],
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
              message: joinIndex != null && joinIndex > 0
                  ? "${l10n.pioneerBadge} #$joinIndex\n${l10n.pioneerBadgeDesc}\n${l10n.registrationRank(joinIndex)}"
                  : "${l10n.pioneerBadge}\n${l10n.pioneerBadgeDesc}",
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
        // ─── Private Writer-Only Subscriber Badge ("Abonen") ───
        buildWriterSubscriberChip(),
      ],
    );
  }
}
