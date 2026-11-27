import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class ChapterListItem extends StatelessWidget {
  final int index;
  final Map<String, dynamic> chapter;
  final VoidCallback onTap;

  const ChapterListItem({
    super.key,
    required this.index,
    required this.chapter,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    int wc = chapter['wordCount'] ?? 0;
    Timestamp? pubDate = chapter['publishedDate'];
    bool isFuture = pubDate != null && pubDate.toDate().isAfter(DateTime.now());
    int likes = chapter['likes'] ?? 0;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
        border: Border.all(color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey.shade200),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Scene Number / Index
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: isFuture ? Colors.blue.withOpacity(0.1) : Colors.purple.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: isFuture ? Colors.blue.withOpacity(0.3) : Colors.purple.withOpacity(0.3)),
                  ),
                  child: Center(
                    child: Text(
                      "${index + 1}",
                      style: GoogleFonts.merriweather(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: isFuture ? Colors.blue : Colors.purple,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                
                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        chapter["title"] ?? l10n.untitled,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.merriweather(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          _buildStat(Icons.format_align_left, "$wc ${l10n.words}", isDark),
                          const SizedBox(width: 12),
                          _buildStat(Icons.thumb_up_alt_outlined, "$likes", isDark),
                          if (isFuture) ...[
                            const SizedBox(width: 12),
                            _buildStat(Icons.schedule, l10n.scheduled, isDark, color: Colors.blue),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),

                // Edit Icon
                Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.grey.withOpacity(0.5)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStat(IconData icon, String text, bool isDark, {Color? color}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color ?? (isDark ? Colors.grey[400] : Colors.grey[600])),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            fontSize: 12, 
            color: color ?? (isDark ? Colors.grey[400] : Colors.grey[600]),
            fontWeight: FontWeight.w500
          ),
        ),
      ],
    );
  }
}
