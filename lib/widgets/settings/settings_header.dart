import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../providers/admin_auth_provider.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../widgets/common/codex_cached_image.dart';
import '../../widgets/mobile/folio_bento.dart';

class SettingsHeader extends StatelessWidget {
  final Map<String, dynamic>? userData;
  final VoidCallback? onEditProfile;
  final bool showEmailVerifyBanner;
  final bool sendingVerification;
  final VoidCallback? onSendEmailVerification;

  const SettingsHeader({
    super.key,
    this.userData,
    this.onEditProfile,
    this.showEmailVerifyBanner = false,
    this.sendingVerification = false,
    this.onSendEmailVerification,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final String name =
        (userData?['name'] ?? '').toString().trim().isNotEmpty
            ? userData!['name'].toString().trim()
            : l10n.unknown;
    final String rawUsername = (userData?['username'] ?? '').toString().trim();
    final String displayUsername = rawUsername.isEmpty
        ? ''
        : (rawUsername.startsWith('@') ? rawUsername : '@$rawUsername');
    final String profilePic = (userData?['profilePic'] ?? '').toString().trim();
    final bool isVerified = userData?['isVerified'] == true;
    final bool isPremium = userData?['isPremium'] == true;
    final String rawRole = (userData?['role'] ?? '').toString().trim();
    final staffAccess = StaffAccess.fromUserData(userData);
    final List<String> roleLabels = staffAccess.isStaff
        ? staffAccess.adminRoles
            .map((r) => adminRoleDisplayLabel(r, l10n))
            .toList()
        : (rawRole.isNotEmpty && rawRole.toLowerCase() != 'user'
            ? [rawRole]
            : <String>[]);

    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: t.contrastBlock,
        borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
        border: Border.all(
          color: t.signalCoral.withValues(alpha: 0.28),
          width: 1,
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            t.contrastBlock,
            Color.lerp(t.contrastBlock, t.signalCoral, 0.08) ?? t.contrastBlock,
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(2.5),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: t.signalCoral, width: 2),
                ),
                child: CodexAvatar(
                  imageUrl: profilePic,
                  name: name,
                  radius: 30,
                ),
              ),
              const SizedBox(width: 14),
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
                              fontSize: 18.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.3,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (isVerified) ...[
                          const SizedBox(width: 6),
                          Icon(
                            Icons.verified_rounded,
                            color: t.signalCoral,
                            size: 18,
                          ),
                        ],
                      ],
                    ),
                    if (displayUsername.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        displayUsername,
                        style: FolioTypography.mono(
                          color: t.contrastInk.withValues(alpha: 0.72),
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    if (roleLabels.isNotEmpty || isPremium) ...[
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          ...roleLabels.map(
                            (rLabel) => FolioMonoBadge(
                              label: folioUpper(context, rLabel),
                              backgroundColor:
                                  t.signalCoral.withValues(alpha: 0.18),
                              textColor: t.signalCoral,
                              borderColor:
                                  t.signalCoral.withValues(alpha: 0.35),
                            ),
                          ),
                          if (isPremium)
                            FolioMonoBadge(
                              label: 'PRO',
                              backgroundColor:
                                  const Color(0xFFF59E0B).withValues(alpha: 0.18),
                              textColor: const Color(0xFFFBBF24),
                              borderColor:
                                  const Color(0xFFF59E0B).withValues(alpha: 0.38),
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              if (onEditProfile != null) ...[
                const SizedBox(width: 8),
                Material(
                  color: t.contrastInk.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  child: InkWell(
                    onTap: onEditProfile,
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                        border: Border.all(
                          color: t.contrastInk.withValues(alpha: 0.16),
                          width: FolioMetrics.hairline,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.edit_outlined,
                            size: 14,
                            color: t.contrastInk,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            l10n.editProfileTitle,
                            style: FolioTypography.body(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: t.contrastInk,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
          if (showEmailVerifyBanner) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFF59E0B).withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                border: Border.all(
                  color: const Color(0xFFF59E0B).withValues(alpha: 0.35),
                  width: FolioMetrics.hairline,
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.mark_email_unread_rounded,
                    color: Color(0xFFFBBF24),
                    size: 18,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      l10n.webEmailVerificationRequired,
                      style: FolioTypography.body(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: t.contrastInk.withValues(alpha: 0.92),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  TextButton(
                    onPressed:
                        sendingVerification ? null : onSendEmailVerification,
                    style: TextButton.styleFrom(
                      backgroundColor: t.signalCoral,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: sendingVerification
                        ? const SizedBox(
                            width: 12,
                            height: 12,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            l10n.webSendVerificationShort,
                            style: FolioTypography.body(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
