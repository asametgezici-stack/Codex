import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../theme/mobile_folio_theme.dart';
import '../common/codex_cached_image.dart';

/// Stateless 60/120 FPS Kinetic Folio story cover card powered by [FolioTokens].
class CinematicPosterCard extends StatelessWidget {
  final String title;
  final String imageUrl;
  final int viewCount;
  final int commentCount;
  final int voteCount;
  final bool isCompleted;
  final int chapterCount;
  final bool isOriginal;
  final bool hasAudio;
  final bool isInteractive;
  final bool isDuet;
  final List<String>? coAuthorNames;
  final String authorName;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool isCodexLibrary;
  final bool isDarkSurface;

  const CinematicPosterCard({
    super.key,
    required this.title,
    required this.authorName,
    required this.imageUrl,
    required this.viewCount,
    required this.commentCount,
    required this.voteCount,
    required this.isCompleted,
    required this.chapterCount,
    this.isOriginal = false,
    this.hasAudio = false,
    this.isInteractive = false,
    this.isDuet = false,
    this.coAuthorNames,
    this.isCodexLibrary = false,
    this.isDarkSurface = false,
    this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.folio;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        if (onTap != null) {
          HapticFeedback.selectionClick();
          onTap!();
        }
      },
      onLongPress: onLongPress,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: t.surfaceCard,
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                border: Border.all(
                  color: t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CodexCachedImage(
                      imageUrl: imageUrl,
                      fit: BoxFit.cover,
                      memCacheWidth: 360,
                      memCacheHeight: 540,
                      placeholder: Container(color: t.surfaceElevated),
                      errorWidget: Container(
                        color: t.surfaceElevated,
                        child: Center(
                          child: Icon(
                            Icons.menu_book_rounded,
                            color: t.inkMuted,
                          ),
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withValues(alpha: 0.72),
                            ],
                            stops: const [0.58, 1.0],
                          ),
                        ),
                      ),
                    ),
                    // Crisp monospace bottom stats row
                    Positioned(
                      bottom: 7,
                      left: 7,
                      right: 7,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Row(
                          children: [
                            if (chapterCount > 0) ...[
                              _buildStatBadge(
                                Icons.menu_book_rounded,
                                AppLocalizations.of(context)!
                                    .homeChaptersShort(chapterCount),
                                color: const Color(0xFF3FA7B8),
                              ),
                              const SizedBox(width: 4),
                            ],
                            _buildStatBadge(
                              Icons.visibility_rounded,
                              _formatNumber(viewCount),
                            ),
                            const SizedBox(width: 4),
                            _buildStatBadge(
                              Icons.star_rounded,
                              _formatNumber(voteCount),
                              color: t.signalCoral,
                            ),
                            if (chapterCount <= 0) ...[
                              const SizedBox(width: 4),
                              _buildStatBadge(
                                Icons.mode_comment_rounded,
                                _formatNumber(commentCount),
                                color: t.petrolTeal,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                    // Completion indicator in crisp inner 6dp badge
                    if (isCompleted)
                      Positioned(
                        top: 7,
                        right: 7,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: t.contrastBlock.withValues(alpha: 0.88),
                            borderRadius: BorderRadius.circular(
                              FolioMetrics.innerRadius,
                            ),
                            border: Border.all(
                              color: t.statusSuccess,
                              width: 1.0,
                            ),
                          ),
                          child: Icon(
                            Icons.check_rounded,
                            size: 12,
                            color: t.statusSuccess,
                          ),
                        ),
                      ),
                    // Top left format badges
                    Positioned(
                      top: 7,
                      left: 7,
                      child: Row(
                        children: [
                          if (isOriginal)
                            Container(
                              margin: const EdgeInsets.only(right: 4),
                              padding: const EdgeInsets.all(3.5),
                              decoration: BoxDecoration(
                                color: t.contrastBlock.withValues(alpha: 0.88),
                                borderRadius: BorderRadius.circular(
                                  FolioMetrics.innerRadius,
                                ),
                                border: Border.all(
                                  color: isCodexLibrary
                                      ? t.petrolTeal
                                      : t.signalCoral,
                                  width: 1.0,
                                ),
                              ),
                              child: Image.asset(
                                'assets/images/logo1.png',
                                height: 12,
                                width: 12,
                                fit: BoxFit.contain,
                              ),
                            ),
                          if (hasAudio)
                            _topIconBadge(
                              Icons.headphones_rounded,
                              t.petrolTeal,
                              t,
                            ),
                          if (isInteractive)
                            _topIconBadge(
                              Icons.alt_route_rounded,
                              t.signalCoral,
                              t,
                            ),
                          if (isDuet)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 3),
                              decoration: BoxDecoration(
                                color: const Color(0xFF2563EB),
                                borderRadius: BorderRadius.circular(
                                  FolioMetrics.innerRadius,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.people_alt_rounded,
                                      color: Colors.white, size: 11),
                                  const SizedBox(width: 3),
                                  Text(
                                    AppLocalizations.of(context)!.coAuthorShortBadge,
                                    style: FolioTypography.mono(
                                      fontSize: 8.5,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, left: 2.0, right: 2.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: FolioTypography.display(
                    color: isDarkSurface ? Colors.white : t.inkPrimary,
                    fontSize: 13,
                    letterSpacing: -0.25,
                    height: 1.18,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  authorName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FolioTypography.body(
                    color: isDarkSurface
                        ? Colors.white.withValues(alpha: 0.7)
                        : t.inkSecondary,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (coAuthorNames != null && coAuthorNames!.isNotEmpty)
                  ...coAuthorNames!.take(1).map(
                        (name) => Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: FolioTypography.body(
                            color: t.inkMuted,
                            fontSize: 10,
                          ),
                        ),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _topIconBadge(IconData icon, Color accent, FolioTokens t) {
    return Container(
      margin: const EdgeInsets.only(right: 4),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
        border: Border.all(color: accent, width: 1.0),
      ),
      child: Icon(icon, color: Colors.white, size: 12),
    );
  }

  Widget _buildStatBadge(
    IconData icon,
    String text, {
    Color color = Colors.white70,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.74),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 10),
          const SizedBox(width: 3),
          Text(
            text,
            style: FolioTypography.mono(
              color: Colors.white,
              fontSize: 9.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 0,
            ),
          ),
        ],
      ),
    );
  }

  String _formatNumber(int number) {
    if (number >= 1000000) return '${(number / 1000000).toStringAsFixed(1)}M';
    if (number >= 1000) return '${(number / 1000).toStringAsFixed(1)}K';
    return number.toString();
  }
}
