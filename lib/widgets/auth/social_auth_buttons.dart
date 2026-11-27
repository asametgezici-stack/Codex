import 'package:flutter/foundation.dart' show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/app_config_service.dart';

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

  // App Store Guideline 4.8: Üçüncü taraf giriş sunulan Apple cihazlarında Sign in with Apple zorunludur
  bool get _showAppleButton =>
      (!kIsWeb &&
          (defaultTargetPlatform == TargetPlatform.iOS ||
              defaultTargetPlatform == TargetPlatform.macOS)) ||
      AppConfig.isAppleAuthEnabled;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(child: Divider(color: isDark ? Colors.white12 : Colors.black12)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                l10n.or,
                style: TextStyle(
                  color: isDark ? Colors.white38 : Colors.grey.shade600,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Expanded(child: Divider(color: isDark ? Colors.white12 : Colors.black12)),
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
                errorBuilder: (c, e, s) => const Icon(Icons.g_mobiledata_rounded, color: Colors.white, size: 28),
              ),
              onTap: onGoogleTap,
            ),
            if (_showAppleButton && onAppleTap != null) ...[
              const SizedBox(width: 16),
              _socialButton(
                iconWidget: Icon(
                  Icons.apple_rounded,
                  size: 26,
                  color: isDark ? Colors.white : Colors.black87,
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
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1B202E) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? Colors.white.withValues(alpha: 0.12) : Colors.grey.shade300,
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
  }
}
