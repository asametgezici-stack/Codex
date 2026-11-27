import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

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
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    
    final Color valueColor = isDark ? Colors.white : const Color(0xFF111116);
    final Color labelColor = isDark ? Colors.white.withValues(alpha: 0.45) : const Color(0xFF6E6A75);
    final Color accent = dominantColor ?? luxuryGold;

    final bool hasRating = rating != null && rating! > 0;
    final bool hasBookmarks = bookmarks != null && bookmarks! > 0;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildStat(
            icon: Icons.favorite_rounded,
            value: _formatCount(likes),
            label: l10n.likes,
            accent: Colors.pinkAccent,
            valueColor: valueColor,
            labelColor: labelColor,
            isDark: isDark,
          ),
          _buildStat(
            icon: Icons.remove_red_eye_rounded,
            value: _formatCount(views),
            label: l10n.views,
            accent: accent,
            valueColor: valueColor,
            labelColor: labelColor,
            isDark: isDark,
          ),
          _buildStat(
            icon: Icons.menu_book_rounded,
            value: "$chapters",
            label: l10n.chapter,
            accent: Colors.blueAccent,
            valueColor: valueColor,
            labelColor: labelColor,
            isDark: isDark,
            onTap: onChaptersTap,
          ),
          if (hasRating)
            _buildStat(
              icon: Icons.star_rounded,
              value: rating!.toStringAsFixed(1),
              label: l10n.ratingUpper,
              accent: Colors.amber,
              valueColor: valueColor,
              labelColor: labelColor,
              isDark: isDark,
            )
          else if (hasBookmarks)
            _buildStat(
              icon: Icons.bookmark_rounded,
              value: _formatCount(bookmarks!),
              label: l10n.savedUpper,
              accent: Colors.tealAccent,
              valueColor: valueColor,
              labelColor: labelColor,
              isDark: isDark,
            ),
        ],
      ),
    );
  }

  Widget _buildStat({
    required IconData icon,
    required String value,
    required String label,
    required Color accent,
    required Color valueColor,
    required Color labelColor,
    required bool isDark,
    VoidCallback? onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withValues(alpha: 0.035) : Colors.black.withValues(alpha: 0.02),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: accent.withValues(alpha: isDark ? 0.22 : 0.35),
              width: 0.8,
            ),
            boxShadow: [
              BoxShadow(
                color: accent.withValues(alpha: isDark ? 0.05 : 0.02),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ShaderMask(
                shaderCallback: (bounds) => LinearGradient(
                  colors: [accent, accent.withValues(alpha: 0.75)],
                ).createShader(bounds),
                child: Icon(icon, color: Colors.white, size: 17),
              ),
              const SizedBox(height: 7),
              Text(
                value,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: valueColor,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                label.toUpperCase(),
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 8.5,
                  fontWeight: FontWeight.bold,
                  color: labelColor,
                  letterSpacing: 0.4,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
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


