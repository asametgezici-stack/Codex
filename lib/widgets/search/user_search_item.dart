import 'package:cached_network_image/cached_network_image.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../user_badge_widget.dart';

class UserSearchItem extends StatelessWidget {
  final Map<String, dynamic> data;
  final String userId;
  final VoidCallback onTap;

  const UserSearchItem({
    super.key,
    required this.data,
    required this.userId,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context);
    final String name =
        (data['name'] ?? l10n?.anonymousUser ?? 'Anonymous').toString();
    final String username = (data['username'] ?? '').toString();
    final String pic = (data['profilePic'] ?? '').toString();
    final bool isOfficial = userId == 'codex_library_official';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      child: FolioBentoCard(
        onTap: onTap,
        borderRadius: FolioMetrics.midRadius,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isOfficial ? t.petrolTeal : t.signalCoral,
                  width: 1.8,
                ),
              ),
              child: isOfficial
                  ? CircleAvatar(
                      radius: 24,
                      backgroundColor: t.surfaceElevated,
                      child: Padding(
                        padding: const EdgeInsets.all(6),
                        child: Image.asset(
                          'assets/images/logo1.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    )
                  : CircleAvatar(
                      radius: 24,
                      backgroundColor: t.surfaceElevated,
                      child: ClipOval(
                        child: CachedNetworkImage(
                          imageUrl: pic,
                          width: 48,
                          height: 48,
                          fit: BoxFit.cover,
                          placeholder: (_, __) => Center(
                            child: SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: t.signalCoral,
                              ),
                            ),
                          ),
                          errorWidget: (_, __, ___) => Icon(
                            Icons.person_outline_rounded,
                            color: t.inkMuted,
                            size: 24,
                          ),
                        ),
                      ),
                    ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: FolioTypography.display(
                            color: t.inkPrimary,
                            fontSize: 15,
                            letterSpacing: -0.25,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      UserBadgeWidget(userData: data, iconSize: 15),
                    ],
                  ),
                  if (username.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      username.startsWith('@') ? username : '@$username',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FolioTypography.mono(
                        color: t.inkMuted,
                        fontSize: 10.5,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Icon(Icons.arrow_forward_rounded, color: t.inkMuted, size: 17),
          ],
        ),
      ),
    );
  }
}
