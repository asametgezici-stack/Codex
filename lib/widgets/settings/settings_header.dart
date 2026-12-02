import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../widgets/mobile/folio_bento.dart';

class SettingsHeader extends StatelessWidget {
  final Map<String, dynamic>? userData;

  const SettingsHeader({super.key, this.userData});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final String name = userData?['name'] ?? l10n.unknown;
    final String username = userData?['username'] ?? "";
    final String profilePic = userData?['profilePic'] ?? "";
    final bool hasProfilePic = profilePic.isNotEmpty &&
        profilePic.startsWith('http') &&
        !profilePic.contains('picsum.photos');
    final bool isVerified = userData?['isVerified'] == true;
    final String? role = userData?['role'];

    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(bottom: 22),
      decoration: BoxDecoration(
        color: t.contrastBlock,
        borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
        border: Border.all(
          color: t.contrastInk.withValues(alpha: 0.12),
          width: FolioMetrics.hairline,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(2.5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: t.signalCoral, width: 2),
            ),
            child: CircleAvatar(
              radius: 31,
              backgroundColor: t.contrastInk.withValues(alpha: 0.14),
              backgroundImage: hasProfilePic ? NetworkImage(profilePic) : null,
              child: !hasProfilePic
                  ? Icon(Icons.person_rounded, color: t.contrastInk, size: 28)
                  : null,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        name,
                        style: FolioTypography.display(
                          color: t.contrastInk,
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.3,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (isVerified) ...[
                      const SizedBox(width: 6),
                      Icon(Icons.verified_rounded, color: t.signalCoral, size: 18),
                    ],
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  username.startsWith('@') ? username : "@$username",
                  style: FolioTypography.mono(
                    color: t.contrastInk.withValues(alpha: 0.72),
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (role != null && role.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  FolioMonoBadge(
                    label: folioUpper(context, role),
                    backgroundColor: t.signalCoral.withValues(alpha: 0.18),
                    textColor: t.signalCoral,
                    borderColor: t.signalCoral.withValues(alpha: 0.35),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
