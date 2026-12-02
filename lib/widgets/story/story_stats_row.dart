import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';

class StoryStatsRow extends StatelessWidget {
  final int likes;
  final int views;
  final int chapters;
  final double? rating;
  final int? bookmarks;
  final VoidCallback? onChaptersTap;
  final Color? dominantColor;
  final Color? vibrantColor;

  const StoryStatsRow({
    super.key,
    required this.likes,
    required this.views,
    required this.chapters,
    this.rating,
    this.bookmarks,
    this.onChaptersTap,
    this.dominantColor,
    this.vibrantColor,
  });

  static const Color luxuryGold = Color(0xFFC5A059);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    final bool hasRating = rating != null && rating! > 0;
    final bool hasBookmarks = bookmarks != null && bookmarks! > 0;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
      child: Row(
        children: [
          _buildStat(
            t: t,
            icon: Icons.favorite_rounded,
            value: _formatCount(likes),
            label: l10n.likes,
            accent: t.signalCoral,
          ),
          const SizedBox(width: 8),
          _buildStat(
            t: t,
            icon: Icons.remove_red_eye_rounded,
            value: _formatCount(views),
            label: l10n.views,
            accent: dominantColor ?? t.petrolTeal,
          ),
          const SizedBox(width: 8),
          _buildStat(
            t: t,
            icon: Icons.menu_book_rounded,
            value: "$chapters",
            label: l10n.chapter,
            accent: t.petrolTeal,
            onTap: onChaptersTap == null
                ? null
                : () {
                    HapticFeedback.selectionClick();
                    onChaptersTap!();
                  },
          ),
          if (hasRating) ...[
            const SizedBox(width: 8),
            _buildStat(
              t: t,
              icon: Icons.star_rounded,
              value: rating!.toStringAsFixed(1),
              label: l10n.ratingUpper,
              accent: t.statusWarning,
            ),
          ] else if (hasBookmarks) ...[
            const SizedBox(width: 8),
            _buildStat(
              t: t,
              icon: Icons.bookmark_rounded,
              value: _formatCount(bookmarks!),
              label: l10n.savedUpper,
              accent: t.statusSuccess,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStat({
    required FolioTokens t,
    required IconData icon,
    required String value,
    required String label,
    required Color accent,
    VoidCallback? onTap,
  }) {
    return Expanded(
      child: FolioBentoCard(
        onTap: onTap,
        borderRadius: FolioMetrics.midRadius,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
        backgroundColor: t.surfaceCard,
        borderColor: t.borderSubtle,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
              ),
              child: Icon(icon, color: accent, size: 15),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: FolioTypography.mono(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: t.inkPrimary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              label.toUpperCase(),
              style: FolioTypography.mono(
                fontSize: 9,
                letterSpacing: 0.5,
                color: t.inkMuted,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return count.toString();
  }
}


