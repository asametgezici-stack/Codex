import 'package:flutter/foundation.dart' show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/app_config_service.dart';
import '../../theme/app_theme.dart';
import '../../theme/mobile_folio_theme.dart';

class SocialAuthButtons extends StatelessWidget {
  final VoidCallback onGoogleTap;
  final VoidCallback? onAppleTap;
  final bool isDark;

  const SocialAuthButtons({
    super.key,
    required this.onGoogleTap,
    this.onAppleTap,
    this.isDark = true,
  });

  // App Store Guideline 4.8: iOS/macOS cihazlarında Sign in with Apple zorunlu;
  // Android için webAuthenticationOptions yapılandırılmadığından yalnızca Apple platformları veya Web'de gösterilir.
  bool get _showAppleButton {
    if (!kIsWeb) {
      return defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.macOS;
    }
    return AppConfig.isAppleAuthEnabled;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: Divider(
                color: !kIsWeb
                    ? context.folio.borderSubtle
                    : (isDark ? Colors.white12 : Colors.black12),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                l10n.or,
                style: TextStyle(
                  color: !kIsWeb
                      ? context.folio.inkMuted
                      : (isDark ? Colors.white38 : Colors.grey.shade600),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Expanded(
              child: Divider(
                color: !kIsWeb
                    ? context.folio.borderSubtle
                    : (isDark ? Colors.white12 : Colors.black12),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _socialButton(
              iconWidget: Image.network(
                'https://upload.wikimedia.org/wikipedia/commons/c/c1/Google_Logo.png',
                height: 22,
                width: 22,
                errorBuilder: (c, e, s) => Icon(
                  Icons.g_mobiledata_rounded,
                  color: !kIsWeb ? context.folio.inkPrimary : Colors.white,
                  size: 28,
                ),
              ),
              onTap: onGoogleTap,
            ),
            if (_showAppleButton && onAppleTap != null) ...[
              const SizedBox(width: 16),
              _socialButton(
                iconWidget: Icon(
                  Icons.apple_rounded,
                  size: 26,
                  color: !kIsWeb
                      ? context.folio.inkPrimary
                      : (isDark ? Colors.white : Colors.black87),
                ),
                onTap: onAppleTap!,
              ),
            ],
          ],
        ),
      ],
    );
  }

  Widget _socialButton({
    required Widget iconWidget,
    required VoidCallback onTap,
  }) {
    return Builder(
      builder: (context) {
        if (!kIsWeb) {
          final t = context.folio;
          return Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: t.surfaceCard,
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  border: Border.all(
                    color: t.borderSubtle,
                    width: FolioMetrics.hairline,
                  ),
                ),
                child: Center(child: iconWidget),
              ),
            ),
          );
        }
        final codex = CodexTokens.of(context);
        return InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: codex.surfaceCard,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: codex.borderSubtle,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.06),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Center(child: iconWidget),
          ),
        );
      },
    );
  }
}
