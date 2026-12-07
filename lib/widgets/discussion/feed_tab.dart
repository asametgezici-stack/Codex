import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../providers/premium_provider.dart';
import '../../services/app_config_service.dart';
import '../../services/discussion_service.dart';
import '../../services/ad_helper.dart';
import '../banner_ad_widget.dart';
import '../author_avatar.dart';
import 'discussion_item_card.dart';
import '../../services/hive_cache_service.dart';
import '../skeleton/skeleton_loaders.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';

// Cached post container for offline/cache display
class _CachedPost {
  final String id;
  final Map<String, dynamic> data;

  const _CachedPost(this.id, this.data);
}

class FeedTab extends ConsumerStatefulWidget {
  final String feedType;
  final Future<List<DocumentSnapshot>> Function(
      {DocumentSnapshot? lastDoc, String? category}) fetchFunction;
  final Function(String) onNavigateToDetail;
  final Function(String) onNavigateToProfile;
  final Function(String, String, String) onNavigateToStory;
  final Function(BuildContext, DocumentSnapshot) onShowRepostOptions;
  final Function(BuildContext, DocumentSnapshot) onShowMoreOptions;
  final bool shrinkWrap;
  final ScrollPhysics? physics;
  final bool isNested;

  const FeedTab({
    super.key,
    required this.feedType,
    required this.fetchFunction,
    required this.onNavigateToDetail,
    required this.onNavigateToProfile,
    required this.onNavigateToStory,
    required this.onShowRepostOptions,
    required this.onShowMoreOptions,
    this.shrinkWrap = false,
    this.physics,
    this.isNested = false,
  });

  @override
  ConsumerState<FeedTab> createState() => _FeedTabState();
}

class _FeedTabState extends ConsumerState<FeedTab> with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  final DiscussionService _service = DiscussionService();
  final ScrollController _scrollController = ScrollController();
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

  final List<DocumentSnapshot> _posts = [];
  bool _isLoading = false;
  bool _hasMore = true;
  DocumentSnapshot? _lastDocument;
  String? _cachedUserName;

  // Cache variables
  List<_CachedPost> _cachedPosts = [];
  bool _hasCachedPosts = false;

  @override
  void initState() {
    super.initState();
    _loadCachedFeed();
    _loadPosts();
    if (!widget.isNested) {
      _scrollController.addListener(_onScroll);
    }
  }

  void _loadCachedFeed() {
    final key =
        '${HiveCacheService.keyDiscussionFeed}${widget.feedType}_all';
    final cachedList = HiveCacheService.getList(key, maxAgeMinutes: 60);

    if (cachedList != null) {
      final List<_CachedPost> cachedPosts = [];
      for (var data in cachedList) {
        if (data['timestamp'] is int) {
          data['timestamp'] =
              Timestamp.fromMillisecondsSinceEpoch(data['timestamp']);
        }
        if (data['createdAt'] is int) {
          data['createdAt'] =
              Timestamp.fromMillisecondsSinceEpoch(data['createdAt']);
        }

        final id = (data['id'] ?? 'unknown').toString();
        cachedPosts.add(_CachedPost(id, data));
      }

      _cachedPosts = cachedPosts;
      _hasCachedPosts = true;
    }
  }

  void _cacheFeed(List<DocumentSnapshot> docs) {
    if (docs.isEmpty) return;
    final List<Map<String, dynamic>> serializableList = [];
    final itemsToCache = docs.take(20).toList();

    for (var doc in itemsToCache) {
      final data = doc.data() as Map<String, dynamic>;
      final serializableData = Map<String, dynamic>.from(data);
      serializableData['id'] = doc.id;

      if (serializableData['timestamp'] is Timestamp) {
        serializableData['timestamp'] =
            (serializableData['timestamp'] as Timestamp)
                .millisecondsSinceEpoch;
      }
      if (serializableData['createdAt'] is Timestamp) {
        serializableData['createdAt'] =
            (serializableData['createdAt'] as Timestamp)
                .millisecondsSinceEpoch;
      }

      serializableList.add(serializableData);
    }

    final key =
        '${HiveCacheService.keyDiscussionFeed}${widget.feedType}_all';
    HiveCacheService.putList(key, serializableList);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.hasClients &&
        _scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 200) {
      _loadPosts();
    }
  }

  Future<void> _loadPosts() async {
    if (_isLoading || !_hasMore) return;
    if (mounted) setState(() => _isLoading = true);

    List<DocumentSnapshot> newPosts =
        await widget.fetchFunction(lastDoc: _lastDocument);

    if (mounted) {
      setState(() {
        if (newPosts.length < 10) _hasMore = false;
        if (newPosts.isNotEmpty) {
          _lastDocument = newPosts.last;
          if (_posts.isEmpty) {
            _cacheFeed(newPosts);
          }
          _posts.addAll(newPosts);
        }
        _isLoading = false;
      });
    }
  }

  Future<void> _refresh() async {
    setState(() {
      _posts.clear();
      _lastDocument = null;
      _hasMore = true;
    });
    await _loadPosts();
  }

  // Ad positioning helpers
  static const int _adInterval = 5;
  // Discovery card insertion positions (post index)
  static const int _trendingInsertAt = 3;
  static const int _spotlightInsertAt = 8;

  int _calculateItemCount({required bool showAds}) {
    final adCount = showAds ? (_posts.length ~/ _adInterval) : 0;
    // Add 2 slots for discovery cards if we have enough posts
    int discoverySlots = 0;
    if (_posts.length > _trendingInsertAt) discoverySlots++;
    if (_posts.length > _spotlightInsertAt) discoverySlots++;
    return _posts.length + adCount + discoverySlots + (_hasMore ? 1 : 0);
  }

  bool _isAdPosition(int index, {required bool showAds}) {
    if (!showAds || _posts.isEmpty) return false;
    return (index + 1) % (_adInterval + 1) == 0;
  }

  int _getPostIndex(int index, int itemCount, {required bool showAds}) {
    if (!showAds) return index;
    final adsBeforeThisIndex = (index + 1) ~/ (_adInterval + 1);
    return index - adsBeforeThisIndex;
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l10n = AppLocalizations.of(context)!;

    if (_posts.isEmpty && _isLoading && !_hasCachedPosts) {
      return ListView.builder(
        shrinkWrap: widget.shrinkWrap,
        physics: widget.physics ?? (widget.shrinkWrap ? const NeverScrollableScrollPhysics() : null),
        itemCount: 5,
        padding: const EdgeInsets.only(top: 10),
        itemBuilder: (context, index) => const FeedItemSkeleton(),
      );
    }

    if (_posts.isEmpty && !_isLoading && !_hasCachedPosts) {
      final t = context.folio;
      final emptyView = Padding(
        padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
        child: Center(
          child: FolioBentoCard(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: t.signalCoral.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: t.signalCoral.withValues(alpha: 0.25),
                    ),
                  ),
                  child: Icon(
                    widget.feedType == 'following'
                        ? Icons.people_outline_rounded
                        : Icons.trending_up_rounded,
                    size: 30,
                    color: t.signalCoral,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  widget.feedType == 'following'
                      ? l10n.emptyFollowing
                      : l10n.noDiscussions,
                  style: FolioTypography.body(
                    color: t.inkSecondary,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      );

      if (widget.shrinkWrap) {
        return emptyView;
      }

      return RefreshIndicator(
        onRefresh: _refresh,
        color: t.signalCoral,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.6,
              child: emptyView,
            ),
          ],
        ),
      );
    }

    final isCachedMode = _posts.isEmpty && _hasCachedPosts;
    final premiumState = ref.watch(premiumProvider);
    final bool showAds = !kIsWeb &&
        AppConfig.adsEnabled &&
        !premiumState.isLoading &&
        !premiumState.isActive;

    final listView = ListView.builder(
      controller: (widget.shrinkWrap || widget.isNested) ? null : _scrollController,
      shrinkWrap: widget.shrinkWrap,
      physics: widget.physics ?? (widget.shrinkWrap ? const NeverScrollableScrollPhysics() : null),
      itemCount: isCachedMode
          ? _cachedPosts.length
          : _calculateItemCount(showAds: showAds),
      padding: const EdgeInsets.only(bottom: 80, top: 4),
        itemBuilder: (context, index) {
          if (isCachedMode) {
            final cached = _cachedPosts[index];
            return Opacity(
              opacity: 0.6,
              child: DiscussionItemCard(
                cachedDocId: cached.id,
                cachedData: cached.data,
                onCommentTap: widget.onNavigateToDetail,
                onProfileTap: widget.onNavigateToProfile,
                onStoryTap: widget.onNavigateToStory,
                onLikeTap: () {},
                onRepostTap: () {},
                onQuoteTap: (originalId) {
                  if (originalId != null) widget.onNavigateToDetail(originalId);
                },
                onMoreTap: () {},
              ),
            );
          }

          final currentPosts = _posts;

          // Ad position
          if (_isAdPosition(index, showAds: showAds)) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: BannerAdWidget(
                adUnitId: AdHelper.munakasaFeedBannerId,
                isAdaptive: true,
              ),
            );
          }

          final postIndex = _getPostIndex(index, currentPosts.length, showAds: showAds);

          // Insert Trending Topics discovery card after post index 3
          if (postIndex == _trendingInsertAt && currentPosts.length > _trendingInsertAt) {
            return _buildTrendingTopicsCard(context);
          }

          // Insert Spotlight Authors discovery card after post index 8
          if (postIndex == _spotlightInsertAt && currentPosts.length > _spotlightInsertAt) {
            return _buildSpotlightAuthorsCard(context);
          }

          // Adjust post index to account for inserted discovery cards
          int adjustedPostIndex = postIndex;
          if (currentPosts.length > _trendingInsertAt && postIndex > _trendingInsertAt) {
            adjustedPostIndex--;
          }
          if (currentPosts.length > _spotlightInsertAt && postIndex > _spotlightInsertAt) {
            adjustedPostIndex--;
          }

          if (adjustedPostIndex >= currentPosts.length) {
            return const Padding(
              padding: EdgeInsets.all(16.0),
              child: FeedItemSkeleton(),
            );
          }

          final doc = currentPosts[adjustedPostIndex];

          return DiscussionItemCard(
            doc: doc,
            onCommentTap: widget.onNavigateToDetail,
            onProfileTap: widget.onNavigateToProfile,
            onStoryTap: widget.onNavigateToStory,
            onLikeTap: () async {
              final data = doc.data() as Map<String, dynamic>;
              final likes = data['likes'] ?? [];
              final isLiked = likes.contains(currentUserId);

              if (!isLiked) {
                final postContent = data['content'] ?? "";
                final postSnippet = postContent.length > 30
                    ? "${postContent.substring(0, 30)}..."
                    : postContent;

                _cachedUserName ??= await FirebaseFirestore.instance
                    .collection('users')
                    .doc(currentUserId)
                    .get()
                    .then((doc) =>
                        doc.data()?['name'] as String? ??
                        AppLocalizations.of(context)!.defaultUserName);

                await _service.toggleLike(
                  postId: doc.id,
                  postOwnerId: data['authorId'],
                  isLiked: isLiked,
                  notificationTitle:
                      AppLocalizations.of(context)!.socialLikeNotifTitle,
                  notificationBody:
                      AppLocalizations.of(context)!.socialLikeNotifBody(
                          _cachedUserName!, postSnippet),
                );
              } else {
                await _service.toggleLike(
                  postId: doc.id,
                  postOwnerId: data['authorId'],
                  isLiked: true,
                );
              }
            },
            onRepostTap: () => widget.onShowRepostOptions(context, doc),
            onQuoteTap: (originalId) {
              if (originalId != null) widget.onNavigateToDetail(originalId);
            },
            onMoreTap: () => widget.onShowMoreOptions(context, doc),
          );
        },
      );

    if (widget.shrinkWrap) {
      return listView;
    }

    final bodyWidget = RefreshIndicator(
      onRefresh: _refresh,
      color: context.folio.signalCoral,
      child: listView,
    );

    if (widget.isNested) {
      return NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          if (notification is ScrollUpdateNotification) {
            if (notification.metrics.pixels >=
                notification.metrics.maxScrollExtent - 200) {
              _loadPosts();
            }
          }
          return false;
        },
        child: bodyWidget,
      );
    }

    return bodyWidget;
  }

  // ─── TRENDING TOPICS DISCOVERY CARD (from web sidebar) ───
  Widget _buildTrendingTopicsCard(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    final Map<String, int> tagCounts = {};
    final Iterable<Map<String, dynamic>> postMaps = _posts.isNotEmpty
        ? _posts.map((doc) => doc.data() as Map<String, dynamic>? ?? {})
        : _cachedPosts.map((c) => c.data);
    for (final data in postMaps) {
      final rawTags = data['tags'];
      if (rawTags is List && rawTags.isNotEmpty) {
        for (final tag in rawTags) {
          final clean = tag.toString().replaceAll('#', '').trim();
          if (clean.isNotEmpty) {
            tagCounts[clean] = (tagCounts[clean] ?? 0) + 1;
          }
        }
      } else {
        final content = (data['content'] ?? '').toString();
        for (final match in RegExp(r'#([A-Za-z0-9_ğüşöçıİĞÜŞÖÇ]+)').allMatches(content)) {
          final tag = match.group(1)?.trim() ?? '';
          if (tag.isNotEmpty) {
            tagCounts[tag] = (tagCounts[tag] ?? 0) + 1;
          }
        }
      }
    }

    if (tagCounts.isEmpty) {
      return const SizedBox.shrink();
    }

    final sortedEntries = tagCounts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final List<Map<String, String>> topics = sortedEntries
        .take(5)
        .map((e) => {'tag': e.key, 'posts': '${e.value}'})
        .toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      child: FolioBentoCard(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: t.signalCoral.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.local_fire_department_rounded,
                    color: t.signalCoral,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.gundemdekiKonular,
                    style: FolioTypography.display(
                      color: t.inkPrimary,
                      fontSize: 16,
                    ),
                  ),
                ),
                FolioMonoBadge(
                  label: folioUpper(
                    context,
                    l10n.discussionTop5Badge,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            ...topics.map((topic) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          '#${topic['tag']}',
                          style: FolioTypography.body(
                            color: t.signalCoral,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      FolioMonoBadge(
                        label: '${topic['posts']}',
                        backgroundColor: t.surfaceElevated,
                        textColor: t.inkSecondary,
                        borderColor: t.borderSubtle,
                      ),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }

  // ─── SPOTLIGHT AUTHORS DISCOVERY CARD (from web sidebar) ───
  Widget _buildSpotlightAuthorsCard(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      child: FolioBentoCard(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: t.petrolTeal.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.stars_rounded,
                    color: t.petrolTeal,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.haftaninYazarlari,
                    style: FolioTypography.display(
                      color: t.inkPrimary,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('users')
                  .orderBy('followersCount', descending: true)
                  .limit(4)
                  .snapshots(),
              builder: (context, snap) {
                if (!snap.hasData || snap.data!.docs.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      l10n.yazarlarYukleniyor,
                      style: FolioTypography.body(color: t.inkMuted, fontSize: 12),
                    ),
                  );
                }

                return Column(
                  children: snap.data!.docs.map((doc) {
                    final u = doc.data() as Map<String, dynamic>;
                    final rawName = (u['name'] ?? u['displayName'] ?? u['fullName'] ?? '').toString().trim();
                    final rawUsername = (u['username'] ?? '').toString().trim();
                    final rawEmail = (u['email'] ?? '').toString().trim();

                    final name = (rawName.isNotEmpty &&
                            rawName.toLowerCase() != 'user' &&
                            rawName.toLowerCase() != 'users' &&
                            rawName.toLowerCase() != 'anonim' &&
                            rawName.toLowerCase() != 'anonymous' &&
                            rawName.toLowerCase() != 'null')
                        ? rawName
                        : (rawUsername.isNotEmpty && rawUsername != '@new_user')
                            ? rawUsername.replaceAll('@', '')
                            : (rawEmail.isNotEmpty && rawEmail.contains('@'))
                                ? rawEmail.split('@')[0]
                                : l10n.author;

                    final username = (rawUsername.isNotEmpty && rawUsername != '@new_user')
                        ? (rawUsername.startsWith('@') ? rawUsername : '@$rawUsername')
                        : '@${name.toLowerCase().replaceAll(' ', '_')}';

                    final img = (u['profilePic'] ??
                            u['photoURL'] ??
                            u['photoUrl'] ??
                            u['profileImageUrl'] ??
                            u['avatarUrl'] ??
                            u['avatar'] ??
                            '')
                        .toString();

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: GestureDetector(
                        onTap: () => widget.onNavigateToProfile(doc.id),
                        child: Row(
                          children: [
                            AuthorAvatar(
                              imageUrl: img,
                              name: name,
                              radius: 18,
                              showName: false,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: FolioTypography.body(
                                      color: t.inkPrimary,
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    username,
                                    style: FolioTypography.mono(
                                      color: t.inkSecondary,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: t.contrastBlock,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                l10n.profil,
                                style: FolioTypography.mono(
                                  color: t.contrastInk,
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
