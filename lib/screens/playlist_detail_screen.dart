import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/age_eligibility_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/common/codex_cached_image.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';
import 'story_detail_screen.dart';

class PlaylistDetailScreen extends StatefulWidget {
  final String listId;
  final String listName;
  final String creatorName;

  const PlaylistDetailScreen({
    super.key,
    required this.listId,
    required this.listName,
    required this.creatorName,
  });

  @override
  State<PlaylistDetailScreen> createState() => _PlaylistDetailScreenState();
}

class _PlaylistDetailScreenState extends State<PlaylistDetailScreen> {
  bool _loading = true;
  bool _notFound = false;
  String? _error;
  String _resolvedTitle = '';
  String _resolvedCreator = '';
  String _description = '';
  List<Map<String, dynamic>> _stories = [];

  @override
  void initState() {
    super.initState();
    _resolvedTitle = widget.listName;
    _resolvedCreator = widget.creatorName;
    _loadPlaylist();
  }

  Future<void> _loadPlaylist() async {
    setState(() {
      _loading = true;
      _notFound = false;
      _error = null;
    });

    try {
      final db = FirebaseFirestore.instance;
      DocumentSnapshot<Map<String, dynamic>> doc =
          await db.collection('reading_lists').doc(widget.listId).get();
      if (!doc.exists) {
        doc = await db.collection('featured_playlists').doc(widget.listId).get();
      }
      if (!doc.exists || doc.data() == null) {
        if (!mounted) return;
        setState(() {
          _loading = false;
          _notFound = true;
        });
        return;
      }

      final data = doc.data()!;
      final rawIds = (data['storyIds'] as List?)
              ?.map((e) => e.toString().trim())
              .where((e) => e.isNotEmpty)
              .toList() ??
          const <String>[];

      final currentUid = FirebaseAuth.instance.currentUser?.uid;
      final canAccessMature = currentUid != null
          ? await AgeEligibilityService.canAccessMatureContent(currentUid)
          : false;

      final fetchedById = <String, Map<String, dynamic>>{};
      // Batch fetch stories in chunks of 30 (eliminates N+1 FutureBuilder storm)
      for (int i = 0; i < rawIds.length; i += 30) {
        final chunk = rawIds.sublist(i, (i + 30).clamp(0, rawIds.length));
        final snap = await db
            .collection('stories')
            .where(FieldPath.documentId, whereIn: chunk)
            .get();
        for (final sDoc in snap.docs) {
          final sData = Map<String, dynamic>.from(sDoc.data());
          if (sData['moderationHidden'] == true) continue;
          if (sData['isPublished'] == false) continue;
          if (!canAccessMature && AgeEligibilityService.isMatureStory(sData)) {
            continue;
          }
          sData['id'] = sDoc.id;
          fetchedById[sDoc.id] = sData;
        }
      }

      final ordered = <Map<String, dynamic>>[];
      for (final sid in rawIds) {
        final item = fetchedById[sid];
        if (item != null) ordered.add(item);
      }

      if (!mounted) return;
      setState(() {
        _resolvedTitle = (data['name'] ?? data['title'] ?? widget.listName)
            .toString()
            .trim();
        _resolvedCreator =
            (data['creatorName'] ?? data['curator'] ?? widget.creatorName)
                .toString()
                .trim();
        _description = (data['description'] ?? '').toString().trim();
        _stories = ordered;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    if (_loading) {
      return Scaffold(
        backgroundColor: t.bgCanvas,
        body: const SafeArea(child: SearchResultSkeleton()),
      );
    }

    if (_notFound || _error != null) {
      return Scaffold(
        backgroundColor: t.bgCanvas,
        appBar: AppBar(
          backgroundColor: t.bgCanvas,
          elevation: 0,
          leading: Padding(
            padding: const EdgeInsets.all(6),
            child: FolioIconButton(
              icon: Icons.arrow_back_rounded,
              size: 38,
              borderRadius: 10,
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: FolioBentoCard(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _notFound
                        ? Icons.playlist_remove_rounded
                        : Icons.cloud_off_rounded,
                    size: 42,
                    color: t.signalCoral,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _notFound ? l10n.noResultsFound : l10n.unknownError,
                    textAlign: TextAlign.center,
                    style: FolioTypography.display(
                      color: t.inkPrimary,
                      fontSize: 16,
                    ),
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 14),
                    FolioTactileButton(
                      label: l10n.webTryAgainBtn,
                      height: 40,
                      onPressed: _loadPlaylist,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: t.bgCanvas,
      body: RefreshIndicator(
        color: t.signalCoral,
        onRefresh: _loadPlaylist,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          slivers: [
            SliverAppBar(
              expandedHeight: 205,
              pinned: true,
              backgroundColor: const Color(0xFF0E1017),
              surfaceTintColor: Colors.transparent,
              leading: Padding(
                padding: const EdgeInsets.all(6),
                child: FolioIconButton(
                  icon: Icons.arrow_back_rounded,
                  size: 38,
                  borderRadius: 10,
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              flexibleSpace: FlexibleSpaceBar(
                titlePadding: const EdgeInsets.fromLTRB(56, 0, 16, 16),
                title: Text(
                  _resolvedTitle.isNotEmpty ? _resolvedTitle : widget.listName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FolioTypography.display(
                    color: const Color(0xFFFAF7F2),
                    fontSize: 18,
                    letterSpacing: -0.4,
                  ),
                ),
                background: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF0E1017), Color(0xFF1A1E2B)],
                    ),
                  ),
                  padding: const EdgeInsets.fromLTRB(20, 74, 20, 54),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          FolioMonoBadge(
                            label: folioUpper(
                              context,
                              l10n.storiesInList(_stories.length),
                            ),
                            backgroundColor: const Color(0xFFF97316),
                            textColor: Colors.white,
                            borderColor: Colors.transparent,
                            fontSize: 9.5,
                          ),
                          if (_resolvedCreator.isNotEmpty)
                            FolioMonoBadge(
                              label: folioUpper(context, _resolvedCreator),
                              backgroundColor:
                                  const Color(0xFFFAF7F2).withValues(alpha: 0.14),
                              textColor: const Color(0xFFFAF7F2),
                              borderColor: Colors.transparent,
                              fontSize: 9.5,
                            ),
                        ],
                      ),
                      if (_description.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Text(
                          _description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: FolioTypography.body(
                            color:
                                const Color(0xFFFAF7F2).withValues(alpha: 0.72),
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            if (_stories.isEmpty)
              SliverFillRemaining(
                child: Center(
                  child: FolioBentoCard(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.playlist_remove_rounded,
                          size: 36,
                          color: t.signalCoral,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          l10n.noStoriesYet,
                          style: FolioTypography.display(
                            color: t.inkSecondary,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 32),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final story = _stories[index];
                      final String storyId = (story['id'] ?? '').toString();
                      final String title =
                          (story['title'] ?? l10n.untitled).toString();
                      final String coverUrl =
                          (story['coverUrl'] ?? story['img'] ?? '').toString();
                      final String author =
                          (story['authorName'] ?? l10n.anonymous).toString();

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: FolioBentoCard(
                          onTap: () {
                            HapticFeedback.selectionClick();
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => StoryDetailScreen(
                                  storyTitle: title,
                                  imageUrl: coverUrl,
                                  storyId: storyId,
                                ),
                              ),
                            );
                          },
                          padding: const EdgeInsets.all(10),
                          child: Row(
                            children: [
                              Container(
                                width: 28,
                                height: 28,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: t.surfaceElevated,
                                  borderRadius: BorderRadius.circular(
                                    FolioMetrics.innerRadius,
                                  ),
                                  border: Border.all(
                                    color: t.borderSubtle,
                                    width: FolioMetrics.hairline,
                                  ),
                                ),
                                child: Text(
                                  (index + 1).toString().padLeft(2, '0'),
                                  style: FolioTypography.mono(
                                    color: index == 0
                                        ? t.signalCoral
                                        : t.inkPrimary,
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(
                                  FolioMetrics.innerRadius + 2,
                                ),
                                child: coverUrl.isNotEmpty
                                    ? CodexCachedImage(
                                        imageUrl: coverUrl,
                                        width: 58,
                                        height: 82,
                                        fit: BoxFit.cover,
                                      )
                                    : Container(
                                        width: 58,
                                        height: 82,
                                        color: t.surfaceElevated,
                                        child: Icon(
                                          Icons.auto_stories_rounded,
                                          color: t.inkMuted,
                                        ),
                                      ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      title,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: FolioTypography.display(
                                        color: t.inkPrimary,
                                        fontSize: 15,
                                        letterSpacing: -0.3,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      author,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: FolioTypography.body(
                                        color: t.inkSecondary,
                                        fontSize: 12.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.arrow_forward_rounded,
                                size: 16,
                                color: t.inkMuted,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                    childCount: _stories.length,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
