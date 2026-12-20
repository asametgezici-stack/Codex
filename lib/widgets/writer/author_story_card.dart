import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../common/codex_cached_image.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/utils/category_helper.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../../screens/interactive_story_dashboard_screen.dart';
import '../../screens/story_editor_screen.dart';
import '../../screens/story_detail_screen.dart';
import '../../services/story_service.dart';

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

  /// Opens the appropriate chapter creation flow and persists returned content.
  static Future<void> openQuickAddChapter(
    BuildContext context, {
    required String storyId,
    required Map<String, dynamic> storyData,
    required bool isPublished,
  }) async {
    if (storyId.isEmpty) return;
    if (storyData['storyFormat'] == 'interactive') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => InteractiveStoryDashboardScreen(
            storyData: storyData,
            isPublished: isPublished,
            storyId: storyId,
          ),
        ),
      );
      return;
    }

    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => StoryEditorScreen(
          storyData: storyData,
          chapterData: const {'title': '', 'content': ''},
          isEditing: false,
          storyId: storyId,
        ),
      ),
    );
    if (result is Map && result['action'] == 'save') {
      try {
        await StoryService.instance.saveChapterFromEditor(
          storyId: storyId,
          storyData: storyData,
          editorResult: Map<String, dynamic>.from(result),
          isPublished: isPublished,
          fallbackStoryTitle: l10n.untitledStory,
          fallbackChapterTitle: l10n.newChapterNotif(
              (storyData['title'] ?? l10n.untitledStory).toString()),
          fallbackAuthorName: l10n.anAuthor,
        );
        if (context.mounted) {
          messenger.showSnackBar(
            SnackBar(
              content: Text(l10n.success),
              backgroundColor: Colors.green,
            ),
          );
        }
      } catch (e) {
        if (context.mounted) {
          messenger.showSnackBar(
            SnackBar(
              content: Text(l10n.error(e.toString())),
              backgroundColor: Colors.redAccent,
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    final String rawCategory = (data["categories"] as List?)?.isNotEmpty == true
        ? data["categories"].first
        : (data["category"] ?? "Genel");

    final stats = data['stats'] as Map<String, dynamic>? ?? {};
    final bool isDuet = data['coAuthorIds'] != null &&
        data['coAuthorIds'] is List &&
        (data['coAuthorIds'] as List).isNotEmpty;
    final bool isInteractive = data['storyFormat'] == 'interactive';
    final bool isAudio = data['hasAudio'] == true ||
        data['isAudioStory'] == true ||
        data['storyFormat'] == 'audio' ||
        (data['podcast'] is Map && data['podcast']['isEnabled'] == true);
    final bool isCompleted = data['isCompleted'] == true;
    final dynamic rawScheduled = data['scheduledPublishAt'];
    DateTime? scheduledDate;
    if (rawScheduled is Timestamp) {
      scheduledDate = rawScheduled.toDate();
    } else if (rawScheduled is int && rawScheduled > 0) {
      scheduledDate = DateTime.fromMillisecondsSinceEpoch(rawScheduled);
    }
    final bool isScheduled =
        !isPublished && (data['isScheduled'] == true || scheduledDate != null);
    final String storyId = data['id'] ?? '';
    final String title = data['title'] ?? l10n.untitled;
    final String coverUrl = data["coverUrl"] ?? "";

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: FolioBentoCard(
        onTap: onTap,
        padding: const EdgeInsets.all(14),
        borderRadius: FolioMetrics.outerRadius,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Editorial Cover Frame with Status Tag
            Stack(
              children: [
                Container(
                  width: 94,
                  height: 138,
                  decoration: BoxDecoration(
                    color: t.surfaceElevated,
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    border: Border.all(
                      color: t.borderSubtle,
                      width: FolioMetrics.hairline,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.midRadius - 1),
                    child: coverUrl.isNotEmpty
                        ? CodexCachedImage(
                            imageUrl: coverUrl,
                            width: 94,
                            height: 138,
                            fit: BoxFit.cover,
                            memCacheWidth: 240,
                            memCacheHeight: 350,
                            placeholder: Container(
                              width: 94,
                              height: 138,
                              color: t.surfaceElevated,
                            ),
                            errorWidget: Container(
                              width: 94,
                              height: 138,
                              color: t.surfaceElevated,
                              child: Icon(
                                Icons.book_rounded,
                                color: t.inkMuted,
                              ),
                            ),
                          )
                        : Center(
                            child: Icon(
                              Icons.book_rounded,
                              color: t.inkMuted,
                            ),
                          ),
                  ),
                ),
                Positioned(
                  top: 6,
                  left: 6,
                  child: _buildStatusBadge(
                    t: t,
                    isPublished: isPublished,
                    isCompleted: isCompleted,
                    isScheduled: isScheduled,
                    l10n: l10n,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 14),

            // 2. Editorial Metadata & Quick Actions
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: [
                      FolioMonoBadge(
                        label: CategoryHelper.getTranslatedCategory(
                          context,
                          rawCategory,
                        ).toUpperCase(),
                        backgroundColor: t.signalCoral.withValues(alpha: 0.12),
                        textColor: t.signalCoral,
                        borderColor: t.signalCoral.withValues(alpha: 0.28),
                        fontSize: 9.5,
                      ),
                      if (isDuet)
                        FolioMonoBadge(
                          icon: Icons.group_rounded,
                          label: l10n.coAuthorBadgeUpper,
                          backgroundColor:
                              const Color(0xFF2563EB).withValues(alpha: 0.14),
                          textColor: const Color(0xFF2563EB),
                          borderColor:
                              const Color(0xFF2563EB).withValues(alpha: 0.35),
                          fontSize: 9.5,
                        ),
                      if (isInteractive)
                        FolioMonoBadge(
                          icon: Icons.account_tree_rounded,
                          label: folioUpper(context, l10n.interaktif),
                          backgroundColor: t.contrastBlock,
                          textColor: t.contrastInk,
                          borderColor: t.contrastBlock,
                          fontSize: 9.5,
                        ),
                      if (isAudio)
                        FolioMonoBadge(
                          icon: Icons.headphones_rounded,
                          label: l10n.webAudioBadge,
                          backgroundColor: t.petrolTeal.withValues(alpha: 0.14),
                          textColor: t.petrolTeal,
                          borderColor: t.petrolTeal.withValues(alpha: 0.35),
                          fontSize: 9.5,
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: FolioTypography.display(
                      fontSize: 16,
                      color: t.inkPrimary,
                      height: 1.2,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (isScheduled && scheduledDate != null) ...[
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(
                          Icons.schedule_send_rounded,
                          size: 13,
                          color: Color(0xFFD97706),
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            l10n.studioScheduledForLabel(
                              DateFormat('dd MMM yyyy, HH:mm').format(scheduledDate),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: FolioTypography.body(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFFD97706),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 12,
                    runSpacing: 4,
                    children: [
                      _buildSmallStat(
                        t,
                        Icons.layers_rounded,
                        "${stats['chapters'] ?? 0} ${l10n.chapter}",
                      ),
                      _buildSmallStat(
                        t,
                        Icons.visibility_rounded,
                        _formatCompact(stats['views'] ?? 0),
                      ),
                      _buildSmallStat(
                        t,
                        Icons.favorite_rounded,
                        _formatCompact(stats['likes'] ?? 0),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            _buildQuickActionButton(
                              t: t,
                              icon: Icons.add_circle_outline_rounded,
                              label: "+ ${l10n.chapter}",
                              accentColor: t.signalCoral,
                              onPressed: () {
                                if (onAddChapter != null) {
                                  onAddChapter!();
                                } else {
                                  openQuickAddChapter(
                                    context,
                                    storyId: storyId,
                                    storyData: data,
                                    isPublished: isPublished,
                                  );
                                }
                              },
                            ),
                            _buildQuickActionButton(
                              t: t,
                              icon: Icons.remove_red_eye_outlined,
                              label: l10n.previewAction,
                              accentColor: t.inkSecondary,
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
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: t.contrastBlock,
                            borderRadius: BorderRadius.circular(
                              FolioMetrics.innerRadius + 2,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                folioUpper(context, l10n.yonet),
                                style: FolioTypography.mono(
                                  fontSize: 10,
                                  color: t.contrastInk,
                                ),
                              ),
                              const SizedBox(width: 3),
                              Icon(
                                Icons.arrow_forward_rounded,
                                size: 12,
                                color: t.contrastInk,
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
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge({
    required FolioTokens t,
    required bool isPublished,
    required bool isCompleted,
    required bool isScheduled,
    required AppLocalizations l10n,
  }) {
    final Color badgeColor;
    final String badgeText;

    if (isScheduled) {
      badgeColor = const Color(0xFFD97706);
      badgeText = l10n.studioBadgeScheduledUpper;
    } else if (!isPublished) {
      badgeColor = t.signalCoral;
      badgeText = l10n.draft;
    } else if (isCompleted) {
      badgeColor = t.petrolTeal;
      badgeText = l10n.completed;
    } else {
      badgeColor = t.statusSuccess;
      badgeText = l10n.published;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: badgeColor,
        borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
      ),
      child: Text(
        badgeText.toUpperCase(),
        style: FolioTypography.mono(
          fontSize: 8.5,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildSmallStat(FolioTokens t, IconData icon, String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: t.inkMuted),
        const SizedBox(width: 4),
        Text(
          value,
          style: FolioTypography.mono(
            fontSize: 10.5,
            color: t.inkSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActionButton({
    required FolioTokens t,
    required IconData icon,
    required String label,
    required Color accentColor,
    required VoidCallback onPressed,
  }) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(FolioMetrics.innerRadius + 2),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        decoration: BoxDecoration(
          color: t.surfaceElevated,
          borderRadius: BorderRadius.circular(FolioMetrics.innerRadius + 2),
          border: Border.all(
            color: t.borderSubtle,
            width: FolioMetrics.hairline,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 12, color: accentColor),
            const SizedBox(width: 4),
            Text(
              label,
              style: FolioTypography.mono(
                fontSize: 10,
                color: t.inkPrimary,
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
