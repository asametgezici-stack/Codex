import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../../utils/category_helper.dart';
import 'dart:ui' as ui;

class AboutTab extends StatelessWidget {
  final Map<String, dynamic> userData;

  const AboutTab({super.key, required this.userData});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    List<dynamic> rawGenres = userData['genres'] ?? [];
    List<String> favoriteGenres = rawGenres.cast<String>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Genre color palette
    final genreColors = [
      const Color(0xFFFF6B6B),
      const Color(0xFF4ECDC4),
      const Color(0xFFFFE66D),
      const Color(0xFF95E1D3),
      const Color(0xFFF38181),
      const Color(0xFFAA96DA),
      const Color(0xFFFF8E53),
      const Color(0xFF74B9FF),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // Favorite Genres Card
          if (favoriteGenres.isNotEmpty)
            _buildGlassCard(
              context,
              isDark,
              icon: Icons.category_rounded,
              iconColor: const Color(0xFFFF6B6B),
              title: l10n.favGenres,
              child: Wrap(
                spacing: 8,
                runSpacing: 10,
                children: favoriteGenres.asMap().entries.map((entry) {
                  final index = entry.key;
                  final genre = entry.value;
                  final color = genreColors[index % genreColors.length];
                  final translatedGenre =
                      CategoryHelper.getTranslatedCategory(context, genre);
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [color, color.withOpacity(0.7)],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: color.withOpacity(0.3),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Text(
                      translatedGenre,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

          // Details Card
          _buildGlassCard(
            context,
            isDark,
            icon: Icons.person_rounded,
            iconColor: const Color(0xFF74B9FF),
            title: l10n.details,
            child: Column(
              children: [
                _buildModernInfoRow(
                  Icons.location_on_rounded,
                  l10n.location,
                  userData['location'] ?? l10n.notSpecified,
                  const Color(0xFFFF8E53),
                  isDark,
                ),
                _buildModernInfoRow(
                  Icons.cake_rounded,
                  l10n.birthDateLabel,
                  userData['birthDate']?.toString() ?? l10n.notSpecified,
                  const Color(0xFFA29BFE),
                  isDark,
                ),
                _buildModernInfoRow(
                  Icons.history_edu_rounded,
                  l10n.writingStyle,
                  userData['writingStyle'] ?? l10n.notSpecified,
                  const Color(0xFF00B894),
                  isDark,
                ),
                if (userData['tiktok']?.toString().isNotEmpty ?? false)
                  _buildModernInfoRow(
                    Icons.alternate_email_rounded,
                    "TikTok",
                    "@${userData['tiktok']}",
                    Colors.black,
                    isDark,
                  ),
                if (userData['customUrl']?.toString().isNotEmpty ?? false)
                  _buildModernInfoRow(
                    Icons.link_rounded,
                    userData['customUrlTitle']?.toString().isNotEmpty == true
                        ? userData['customUrlTitle']
                        : "Link",
                    userData['customUrl'],
                    Colors.blue,
                    isDark,
                    isLink: true,
                  ),
                _buildModernInfoRow(
                  Icons.calendar_today_rounded,
                  l10n.joinedAt,
                  userData['joinedAt'] != null && userData['joinedAt'] is Timestamp
                      ? "${(userData['joinedAt'] as Timestamp).toDate().day}/${(userData['joinedAt'] as Timestamp).toDate().month}/${(userData['joinedAt'] as Timestamp).toDate().year}"
                      : l10n.notSpecified,
                  const Color(0xFF00CEC9),
                  isDark,
                  isLast: true,
                ),
              ],
            ),
          ),

          // Social Media Card
          if ((userData['instagram']?.toString().isNotEmpty ?? false) ||
              (userData['twitter']?.toString().isNotEmpty ?? false))
            _buildGlassCard(
              context,
              isDark,
              icon: Icons.share_rounded,
              iconColor: const Color(0xFFE056FD),
              title: l10n.socialMedia,
              child: Column(
                children: [
                  if (userData['instagram']?.toString().isNotEmpty ?? false)
                    _buildSocialRow(
                      'instagram',
                      "@${userData['instagram']}",
                      const Color(0xFFE1306C),
                      isDark,
                    ),
                  if (userData['twitter']?.toString().isNotEmpty ?? false)
                    _buildSocialRow(
                      'twitter',
                      "@${userData['twitter']}",
                      const Color(0xFF1DA1F2),
                      isDark,
                      isLast: true,
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildGlassCard(
    BuildContext context,
    bool isDark, {
    required IconData icon,
    required Color iconColor,
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withOpacity(0.08)
                  : Colors.grey.withOpacity(0.08),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isDark
                    ? Colors.white.withOpacity(0.1)
                    : Colors.grey.withOpacity(0.2),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: iconColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(icon, color: iconColor, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      title.toUpperCase(),
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black87,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                child,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildModernInfoRow(
    IconData icon,
    String label,
    String value,
    Color color,
    bool isDark, {
    bool isLink = false,
    bool isLast = false,
  }) {
    return Container(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 16),
      margin: EdgeInsets.only(bottom: isLast ? 0 : 16),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(
                bottom: BorderSide(
                  color: isDark
                      ? Colors.white.withOpacity(0.05)
                      : Colors.grey.withOpacity(0.1),
                ),
              ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color.withOpacity(0.2), color.withOpacity(0.1)],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.poppins(
                    color: Colors.grey[500],
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isLink
                        ? const Color(0xFF74B9FF)
                        : (isDark ? Colors.white : Colors.black87),
                  ),
                ),
              ],
            ),
          ),
          if (isLink && value.isNotEmpty && value != 'Belirtilmedi')
            Icon(
              Icons.open_in_new_rounded,
              color: Colors.grey[400],
              size: 18,
            ),
        ],
      ),
    );
  }

  Widget _buildSocialRow(
    String platform,
    String handle,
    Color color,
    bool isDark, {
    bool isLast = false,
  }) {
    IconData icon;
    switch (platform) {
      case 'instagram':
        icon = Icons.camera_alt_rounded;
        break;
      case 'twitter':
        icon = Icons.alternate_email_rounded;
        break;
      default:
        icon = Icons.link_rounded;
    }

    return Container(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 14),
      margin: EdgeInsets.only(bottom: isLast ? 0 : 14),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(
                bottom: BorderSide(
                  color: isDark
                      ? Colors.white.withOpacity(0.05)
                      : Colors.grey.withOpacity(0.1),
                ),
              ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color.withOpacity(0.3), color.withOpacity(0.1)],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  platform == 'instagram' ? 'Instagram' : 'Twitter / X',
                  style: GoogleFonts.poppins(
                    color: Colors.grey[500],
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  handle,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.open_in_new_rounded,
            color: Colors.grey[400],
            size: 18,
          ),
        ],
      ),
    );
  }
}
