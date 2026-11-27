import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/utils/category_helper.dart';
import '../../screens/story_editor_screen.dart';
import '../../screens/story_detail_screen.dart';

class AuthorStoryCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final Color textColor;
  final bool isPublished;
  final VoidCallback onTap;
  final VoidCallback? onAddChapter;
  final VoidCallback? onPreview;

  const AuthorStoryCard({
    super.key,
    required this.data,
    required this.textColor,
    required this.isPublished,
    required this.onTap,
    this.onAddChapter,
    this.onPreview,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    
    final String rawCategory = (data["categories"] as List?)?.isNotEmpty == true
        ? data["categories"].first
        : (data["category"] ?? "Genel");

    final stats = data['stats'] as Map<String, dynamic>? ?? {};
    final bool isDuet = data['coAuthorIds'] != null &&
        data['coAuthorIds'] is List &&
        (data['coAuthorIds'] as List).isNotEmpty;
    final bool isInteractive = data['storyFormat'] == 'interactive';
    final bool isCompleted = data['isCompleted'] == true;
    final String storyId = data['id'] ?? '';
    final String title = data['title'] ?? l10n.untitled;
    final String coverUrl = data["coverUrl"] ?? "";

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF161722) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.35 : 0.05),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.06),
          width: 1.1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Cover Image with Status Overlay
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: coverUrl.isNotEmpty
                          ? CachedNetworkImage(
                              imageUrl: coverUrl,
                              width: 96,
                              height: 140,
                              fit: BoxFit.cover,
                              placeholder: (c, url) => Container(
                                width: 96,
                                height: 140,
                                color: isDark ? const Color(0xFF222338) : Colors.grey[200],
                                child: const Center(
                                  child: SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(strokeWidth: 2),
                                  ),
                                ),
                              ),
                              errorWidget: (c, url, error) => Container(
                                width: 96,
                                height: 140,
                                color: isDark ? const Color(0xFF222338) : Colors.grey[200],
                                child: const Icon(Icons.book_rounded, color: Colors.grey),
                              ),
                            )
                          : Container(
                              width: 96,
                              height: 140,
                              color: isDark ? const Color(0xFF222338) : Colors.grey[200],
                              child: const Icon(Icons.book_rounded, color: Colors.grey),
                            ),
                    ),

                    // Status Badge (Top-left)
                    Positioned(
                      top: 6,
                      left: 6,
                      child: _buildStatusBadge(
                        isPublished: isPublished,
                        isCompleted: isCompleted,
                        l10n: l10n,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 14),

                // 2. Content & Actions
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Category & Format Badges
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFF9800).withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              CategoryHelper.getTranslatedCategory(context, rawCategory).toUpperCase(),
                              style: GoogleFonts.outfit(
                                fontSize: 9.5,
                                fontWeight: FontWeight.w800,
                                color: const Color(0xFFFF9800),
                                letterSpacing: 0.8,
                              ),
                            ),
                          ),
                          if (isDuet) ...[
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.purple.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.group_rounded, color: Colors.purpleAccent, size: 10),
                                  const SizedBox(width: 3),
                                  Text(
                                    'DÜET',
                                    style: GoogleFonts.outfit(
                                      fontSize: 9,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.purpleAccent,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                          if (isInteractive) ...[
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.cyan.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.account_tree_rounded, color: Colors.cyan, size: 10),
                                  const SizedBox(width: 3),
                                  Text(
                                    'İNTERAKTİF',
                                    style: GoogleFonts.outfit(
                                      fontSize: 9,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.cyan,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 6),

                      // Title
                      Text(
                        title,
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                          height: 1.25,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),

                      // Metrics
                      Row(
                        children: [
                          _buildSmallStat(
                            Icons.layers_rounded,
                            "${stats['chapters'] ?? 0} ${l10n.chapter}",
                            isDark,
                          ),
                          const SizedBox(width: 10),
                          _buildSmallStat(
                            Icons.visibility_rounded,
                            _formatCompact(stats['views'] ?? 0),
                            isDark,
                          ),
                          const SizedBox(width: 10),
                          _buildSmallStat(
                            Icons.favorite_rounded,
                            _formatCompact(stats['likes'] ?? 0),
                            isDark,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Quick Actions
                      Row(
                        children: [
                          // 1. Quick + Add Chapter
                          _buildQuickActionButton(
                            context: context,
                            icon: Icons.add_circle_outline_rounded,
                            label: "+ ${l10n.chapter}",
                            color: const Color(0xFFFF9800),
                            isDark: isDark,
                            onPressed: () {
                              if (onAddChapter != null) {
                                onAddChapter!();
                              } else {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => StoryEditorScreen(
                                      storyData: data,
                                      chapterData: const {},
                                      isEditing: false,
                                      storyId: storyId,
                                    ),
                                  ),
                                );
                              }
                            },
                          ),
                          const SizedBox(width: 6),

                          // 2. Preview
                          _buildQuickActionButton(
                            context: context,
                            icon: Icons.remove_red_eye_outlined,
                            label: l10n.previewAction,
                            color: isDark ? Colors.white70 : Colors.black54,
                            isDark: isDark,
                            onPressed: () {
                              if (onPreview != null) {
                                onPreview!();
                              } else if (storyId.isNotEmpty) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => StoryDetailScreen(
                                      storyTitle: title,
                                      imageUrl: coverUrl,
                                      storyId: storyId,
                                    ),
                                  ),
                                );
                              }
                            },
                          ),
                          const Spacer(),

                          // 3. Manage (Pano)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFF9800).withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  l10n.yonet,
                                  style: GoogleFonts.outfit(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFFFF9800),
                                  ),
                                ),
                                const SizedBox(width: 3),
                                const Icon(Icons.arrow_forward_ios_rounded,
                                    size: 10, color: Color(0xFFFF9800)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBadge({
    required bool isPublished,
    required bool isCompleted,
    required AppLocalizations l10n,
  }) {
    Color badgeColor;
    String badgeText;

    if (!isPublished) {
      badgeColor = const Color(0xFFFF9800);
      badgeText = l10n.draft;
    } else if (isCompleted) {
      badgeColor = const Color(0xFF3B82F6);
      badgeText = l10n.completed;
    } else {
      badgeColor = const Color(0xFF10B981);
      badgeText = l10n.published;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: badgeColor.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Text(
        badgeText,
        style: GoogleFonts.outfit(
          fontSize: 8.5,
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildSmallStat(IconData icon, String value, bool isDark) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: isDark ? Colors.white38 : Colors.black38),
        const SizedBox(width: 3),
        Text(
          value,
          style: GoogleFonts.outfit(
            fontSize: 11,
            color: isDark ? Colors.white60 : Colors.black54,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActionButton({
    required BuildContext context,
    required IconData icon,
    required String label,
    required Color color,
    required bool isDark,
    required VoidCallback onPressed,
  }) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(7),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
        decoration: BoxDecoration(
          color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(7),
          border: Border.all(
            color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.05),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 12, color: color),
            const SizedBox(width: 3),
            Text(
              label,
              style: GoogleFonts.outfit(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white70 : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatCompact(dynamic number) {
    final int val = (number as num? ?? 0).toInt();
    if (val >= 1000000) return '${(val / 1000000).toStringAsFixed(1)}M';
    if (val >= 1000) return '${(val / 1000).toStringAsFixed(1)}K';
    return val.toString();
  }
}
