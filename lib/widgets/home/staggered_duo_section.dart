import 'package:cached_network_image/cached_network_image.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../screens/story_detail_screen.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../utils/firestore_constants.dart';
import '../mobile/folio_bento.dart';
import '../skeleton/skeleton_loaders.dart';

/// Asymmetric `1+2` Kinetic Folio Bento showcase grid.
class StaggeredDuoSection extends StatelessWidget {
  final String title;
  final Future<List<Map<String, dynamic>>> future;
  final Color headerColor;
  final Function(BuildContext, String, Map<String, dynamic>)? onLongPress;

  const StaggeredDuoSection({
    super.key,
    required this.title,
    required this.future,
    required this.headerColor,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.folio;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FolioSectionHeader(
          title: title,
          accentColor: t.petrolTeal,
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 304,
          child: FutureBuilder<List<Map<String, dynamic>>>(
            future: future,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting &&
                  !snapshot.hasData) {
                return _buildShimmer();
              }
              if (!snapshot.hasData || snapshot.data!.length < 3) {
                return const SizedBox.shrink();
              }

              final stories = snapshot.data!;
              return ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                physics: const BouncingScrollPhysics(),
                itemCount: (stories.length / 3).ceil(),
                itemBuilder: (context, groupIndex) {
                  final startIdx = groupIndex * 3;
                  if (startIdx >= stories.length) {
                    return const SizedBox.shrink();
                  }
                  return _DuoGroup(
                    bigStory: stories[startIdx],
                    smallStory1: startIdx + 1 < stories.length
                        ? stories[startIdx + 1]
                        : null,
                    smallStory2: startIdx + 2 < stories.length
                        ? stories[startIdx + 2]
                        : null,
                    onLongPress: onLongPress,
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildShimmer() {
    return SkeletonShim(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Expanded(
              flex: 55,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.circular(FolioMetrics.outerRadius),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 42,
              child: Column(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                      ),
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

class _DuoGroup extends StatelessWidget {
  final Map<String, dynamic> bigStory;
  final Map<String, dynamic>? smallStory1;
  final Map<String, dynamic>? smallStory2;
  final Function(BuildContext, String, Map<String, dynamic>)? onLongPress;

  const _DuoGroup({
    required this.bigStory,
    this.smallStory1,
    this.smallStory2,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final groupWidth = screenWidth - 32;

    return Container(
      width: groupWidth,
      margin: const EdgeInsets.only(right: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 55,
            child: _StaggeredCard(
              data: bigStory,
              isBig: true,
              onLongPress: onLongPress,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 42,
            child: Column(
              children: [
                Expanded(
                  child: smallStory1 != null
                      ? _StaggeredCard(
                          data: smallStory1!,
                          isBig: false,
                          onLongPress: onLongPress,
                        )
                      : const SizedBox.shrink(),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: smallStory2 != null
                      ? _StaggeredCard(
                          data: smallStory2!,
                          isBig: false,
                          onLongPress: onLongPress,
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StaggeredCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final bool isBig;
  final Function(BuildContext, String, Map<String, dynamic>)? onLongPress;

  const _StaggeredCard({
    required this.data,
    required this.isBig,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final docId = data['_id'] as String? ?? '';
    final title = (data['title'] ?? '').toString();
    final author = (data['realAuthorName'] ?? data['authorName'] ?? '').toString();
    final coverUrl = data['coverUrl'] ?? FirestoreConstants.placeholderImage;
    final stats = data['stats'] as Map<String, dynamic>? ?? {};
    final double radius =
        isBig ? FolioMetrics.outerRadius : FolioMetrics.midRadius;

    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (c) => StoryDetailScreen(
              storyTitle: title,
              imageUrl: coverUrl,
              storyId: docId,
            ),
          ),
        );
      },
      onLongPress: () => onLongPress?.call(context, docId, data),
      child: Container(
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(
            color: t.borderSubtle,
            width: FolioMetrics.hairline,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(radius),
          child: Stack(
            fit: StackFit.expand,
            children: [
              CachedNetworkImage(
                imageUrl: coverUrl,
                fit: BoxFit.cover,
                memCacheHeight: isBig ? 600 : 400,
                errorWidget: (c, u, e) => Container(color: t.surfaceElevated),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.86),
                    ],
                    stops: const [0.38, 1.0],
                  ),
                ),
              ),
              if (isBig)
                Positioned(
                  top: 10,
                  left: 10,
                  child: FolioMonoBadge(
                    label: folioUpper(
                      context,
                      AppLocalizations.of(context)?.codexPicks ?? title,
                    ),
                    backgroundColor: t.contrastBlock.withValues(alpha: 0.90),
                    textColor: t.contrastInk,
                    borderColor: Colors.transparent,
                    fontSize: 9,
                  ),
                ),
              Positioned(
                bottom: isBig ? 14 : 10,
                left: isBig ? 14 : 10,
                right: isBig ? 14 : 10,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: isBig ? 3 : 2,
                      overflow: TextOverflow.ellipsis,
                      style: FolioTypography.display(
                        color: Colors.white,
                        fontSize: isBig ? 16 : 12.5,
                        letterSpacing: -0.3,
                        height: 1.16,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      author,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FolioTypography.body(
                        color: Colors.white70,
                        fontSize: isBig ? 11.5 : 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (isBig) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          _miniStat(
                            Icons.visibility_rounded,
                            _formatNumber(stats['views'] ?? 0),
                          ),
                          const SizedBox(width: 10),
                          _miniStat(
                            Icons.star_rounded,
                            _formatNumber(stats['likes'] ?? 0),
                            color: t.signalCoral,
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _miniStat(
    IconData icon,
    String text, {
    Color color = Colors.white70,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 11),
        const SizedBox(width: 3),
        Text(
          text,
          style: FolioTypography.mono(
            color: Colors.white70,
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  String _formatNumber(dynamic number) {
    final n = (number is num) ? number.toInt() : 0;
    if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return n.toString();
  }
}
