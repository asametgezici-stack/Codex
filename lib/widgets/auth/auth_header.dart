import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../theme/mobile_folio_theme.dart';

class AuthHeader extends StatelessWidget {
  final bool isLogin;
  final String loginTitle;
  final String signupTitle;
  final bool? isDark;

  const AuthHeader({
    super.key,
    required this.isLogin,
    required this.loginTitle,
    required this.signupTitle,
    this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb) {
      final t = context.folio;
      return Column(
        children: [
          Container(
            width: 84,
            height: 84,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: t.contrastBlock,
              borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
              border: Border.all(
                color: t.signalCoral.withValues(alpha: 0.35),
                width: FolioMetrics.hairline,
              ),
            ),
            child: Image.asset(
              'assets/images/logo.png',
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => Icon(
                Icons.auto_stories_rounded,
                size: 40,
                color: t.signalCoral,
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            isLogin ? loginTitle : signupTitle,
            style: FolioTypography.display(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: t.inkPrimary,
              letterSpacing: -0.6,
            ),
          ),
          const SizedBox(height: 8),
        ],
      );
    }

    final codex = CodexTokens.of(context);
    final Color titleColor = codex.textPrimary;
    return Column(
      children: [
        Image.asset(
          'assets/images/logo.png',
          height: 168,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) =>
              Icon(Icons.auto_stories_rounded, size: 84, color: codex.accentPrimary),
        ),
        const SizedBox(height: 16),
        Text(
          isLogin ? loginTitle : signupTitle,
          style: GoogleFonts.outfit(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: titleColor),
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}
