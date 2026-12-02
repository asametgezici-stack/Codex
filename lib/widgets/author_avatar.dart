import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import 'common/codex_cached_image.dart';

/// Stateless, 60/120 FPS-friendly author avatar powered by [CodexAvatar].
/// Preserves constructor compatibility across existing screens without infinite
/// spinning [AnimationController] tickers inside scroll lists.
class AuthorAvatar extends StatelessWidget {
  final String name;
  final String imageUrl;
  final double radius;
  final bool showName;
  final bool isOnline;
  final bool animateRing;

  const AuthorAvatar({
    super.key,
    required this.name,
    required this.imageUrl,
    this.radius = 25.0,
    this.showName = true,
    this.isOnline = false,
    this.animateRing = false,
  });

  @override
  Widget build(BuildContext context) {
    final t = CodexTokens.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CodexAvatar(
          imageUrl: imageUrl,
          name: name,
          radius: radius,
          isOnline: isOnline,
          showBorder: animateRing,
        ),
        if (showName) ...[
          const SizedBox(height: 5),
          SizedBox(
            width: radius * 2 + 20,
            child: Text(
              name,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.outfit(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: t.textPrimary,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
