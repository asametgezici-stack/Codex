import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import '../theme/mobile_folio_theme.dart';
import 'common/codex_cached_image.dart';
import 'mobile/folio_bento.dart';

/// Modular Neo-Swiss Bento card for continuing text or audio stories.
class ContinueReadingCard extends StatelessWidget {
  final String title;
  final String chapterName;
  final String coverUrl;
  final double progress;
  final bool isAudio;
  final bool isInteractive;

  const ContinueReadingCard({
    super.key,
    required this.title,
    required this.chapterName,
    required this.coverUrl,
    this.progress = 0.0,
    this.isAudio = false,
    this.isInteractive = false,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final Color accentColor = isAudio ? t.petrolTeal : t.signalCoral;
    final int progressPercent =
        (progress > 0 ? (progress * 100).clamp(0, 100).toInt() : 0);

    return Container(
      width: 280,
      margin: const EdgeInsets.only(right: 12),
      child: FolioBentoCard(
        padding: const EdgeInsets.all(11),
        borderColor: t.borderSubtle,
        child: Row(
          children: [
            // Sharp 6dp inner book cover
            Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.innerRadius + 2),
                    border: Border.all(
                      color: t.borderSubtle,
                      width: FolioMetrics.hairline,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.innerRadius + 2),
                    child: CodexCachedImage(
                      imageUrl: coverUrl,
                      width: 68,
                      height: 96,
                      fit: BoxFit.cover,
                      memCacheWidth: 180,
                      memCacheHeight: 260,
                      placeholder: Container(
                        width: 68,
                        height: 96,
                        color: t.surfaceElevated,
                      ),
                      errorWidget: Container(
                        width: 68,
                        height: 96,
                        color: t.surfaceElevated,
                        child: Icon(
                          Icons.auto_stories_rounded,
                          size: 22,
                          color: t.inkMuted,
                        ),
                      ),
                    ),
                  ),
                ),
                if (isInteractive)
                  Positioned(
                    top: 4,
                    right: 4,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: t.contrastBlock,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Icon(
                        Icons.alt_route_rounded,
                        size: 10,
                        color: t.signalCoral,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      FolioMonoBadge(
                        label: '$progressPercent%',
                        backgroundColor: accentColor.withValues(alpha: 0.14),
                        textColor: accentColor,
                        borderColor: accentColor.withValues(alpha: 0.35),
                        fontSize: 9.5,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                      ),
                      const Spacer(),
                      Icon(
                        isAudio
                            ? Icons.headphones_rounded
                            : Icons.auto_stories_rounded,
                        size: 14,
                        color: accentColor,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.display(
                      color: t.inkPrimary,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.3,
                      height: 1.15,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    chapterName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.body(
                      color: t.inkSecondary,
                      fontSize: 11.5,
                    ),
                  ),
                  const SizedBox(height: 9),

                  // Flat technical block progress gauge
                  ClipRRect(
                    borderRadius: BorderRadius.circular(3),
                    child: Container(
                      height: 5,
                      width: double.infinity,
                      color: t.surfaceElevated,
                      alignment: Alignment.centerLeft,
                      child: FractionallySizedBox(
                        widthFactor:
                            (progress > 0 ? progress : 0.08).clamp(0.0, 1.0),
                        child: Container(color: accentColor),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    isAudio ? l10n.continueListening : l10n.continueReadingPrefix,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.mono(
                      color: accentColor,
                      fontSize: 9.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.25,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
