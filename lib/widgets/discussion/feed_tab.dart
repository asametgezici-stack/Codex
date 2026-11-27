import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/discussion_service.dart';
import '../../services/app_config_service.dart';
import '../../services/ad_helper.dart';
import '../banner_ad_widget.dart';
import '../author_avatar.dart';
import 'discussion_item_card.dart';
import '../../services/hive_cache_service.dart';
import '../skeleton/skeleton_loaders.dart';
import '../../theme/app_theme.dart';

// Cached snapshot adapter for offline/cache display
class _CachedSnapshot implements DocumentSnapshot {
  final Map<String, dynamic> _data;
  final String _id;

  _CachedSnapshot(this._id, this._data);

  @override
  String get id => _id;

  @override
  Map<String, dynamic>? data() => _data;

  @override
  bool get exists => true;

  @override
  dynamic get(Object field) => _data[field.toString()];

  @override
  dynamic operator [](Object field) => _data[field.toString()];

  @override
  SnapshotMetadata get metadata => throw UnimplementedError();
  @override
  DocumentReference<Object?> get reference => throw UnimplementedError();
}

class FeedTab extends StatefulWidget {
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
  State<FeedTab> createState() => _FeedTabState();
}

class _FeedTabState extends State<FeedTab> with AutomaticKeepAliveClientMixin {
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
  List<DocumentSnapshot> _cachedPosts = [];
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

    if (cachedList != null && mounted) {
      final List<DocumentSnapshot> cachedSnapshots = [];
      for (var data in cachedList) {
        if (data['timestamp'] is int) {
          data['timestamp'] =
              Timestamp.fromMillisecondsSinceEpoch(data['timestamp']);
        }
        if (data['createdAt'] is int) {
          data['createdAt'] =
              Timestamp.fromMillisecondsSinceEpoch(data['createdAt']);
        }

        final id = data['id'] ?? 'unknown';
        cachedSnapshots.add(_CachedSnapshot(id, data));
      }

      setState(() {
        _cachedPosts = cachedSnapshots;
        _hasCachedPosts = true;
      });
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

  int _calculateItemCount() {
    final adCount = _posts.length ~/ _adInterval;
    // Add 2 slots for discovery cards if we have enough posts
    int discoverySlots = 0;
    if (_posts.length > _trendingInsertAt) discoverySlots++;
    if (_posts.length > _spotlightInsertAt) discoverySlots++;
    return _posts.length + adCount + discoverySlots + (_hasMore ? 1 : 0);
  }

  bool _isAdPosition(int index) {
    if (_posts.isEmpty) return false;
    return (index + 1) % (_adInterval + 1) == 0;
  }

  int _getPostIndex(int index, int itemCount) {
    final adsBeforeThisIndex = (index + 1) ~/ (_adInterval + 1);
    return index - adsBeforeThisIndex;
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
      final emptyView = Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.05)
                      : Colors.grey.withValues(alpha: 0.08),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  widget.feedType == 'following'
                      ? Icons.people_outline_rounded
                      : Icons.trending_up_rounded,
                  size: 48,
                  color: Colors.grey[400],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                widget.feedType == 'following'
                    ? l10n.emptyFollowing
                    : l10n.noDiscussions,
                style: GoogleFonts.poppins(
                  color: Colors.grey[500],
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );

      if (widget.shrinkWrap) {
        return emptyView;
      }

      return RefreshIndicator(
        onRefresh: _refresh,
        color: AppConfig.primaryColor,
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

    final listView = ListView.builder(
      controller: (widget.shrinkWrap || widget.isNested) ? null : _scrollController,
      shrinkWrap: widget.shrinkWrap,
      physics: widget.physics ?? (widget.shrinkWrap ? const NeverScrollableScrollPhysics() : null),
      itemCount: _posts.isEmpty && _hasCachedPosts
          ? _cachedPosts.length
          : _calculateItemCount(),
      padding: const EdgeInsets.only(bottom: 80, top: 4),
        itemBuilder: (context, index) {
          final currentPosts =
              _posts.isEmpty && _hasCachedPosts ? _cachedPosts : _posts;

          // Ad position
          if (_posts.isNotEmpty && _isAdPosition(index)) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: BannerAdWidget(
                adUnitId: AdHelper.munakasaFeedBannerId,
                isAdaptive: true,
              ),
            );
          }

          final postIndex = _posts.isEmpty && _hasCachedPosts
              ? index
              : _getPostIndex(index, currentPosts.length);

          // Insert Trending Topics discovery card after post index 3
          if (_posts.isNotEmpty && postIndex == _trendingInsertAt && currentPosts.length > _trendingInsertAt) {
            return _buildTrendingTopicsCard(context);
          }

          // Insert Spotlight Authors discovery card after post index 8
          if (_posts.isNotEmpty && postIndex == _spotlightInsertAt && currentPosts.length > _spotlightInsertAt) {
            return _buildSpotlightAuthorsCard(context);
          }

          // Adjust post index to account for inserted discovery cards
          int adjustedPostIndex = postIndex;
          if (_posts.isNotEmpty && currentPosts.length > _trendingInsertAt && postIndex > _trendingInsertAt) {
            adjustedPostIndex--;
          }
          if (_posts.isNotEmpty && currentPosts.length > _spotlightInsertAt && postIndex > _spotlightInsertAt) {
            adjustedPostIndex--;
          }

          if (adjustedPostIndex >= currentPosts.length) {
            return const Padding(
              padding: EdgeInsets.all(16.0),
              child: FeedItemSkeleton(),
            );
          }

          final doc = currentPosts[adjustedPostIndex];
          final isCachedItem = _posts.isEmpty && _hasCachedPosts;

          return Opacity(
            opacity: isCachedItem ? 0.6 : 1.0,
            child: DiscussionItemCard(
              doc: doc,
              onCommentTap: widget.onNavigateToDetail,
              onProfileTap: widget.onNavigateToProfile,
              onStoryTap: widget.onNavigateToStory,
              onLikeTap: () async {
                if (isCachedItem) return;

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
            ),
          );
        },
      );

    if (widget.shrinkWrap) {
      return listView;
    }

    final bodyWidget = RefreshIndicator(
      onRefresh: _refresh,
      color: AppConfig.primaryColor,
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBg = isDark ? AppTheme.darkSurface : Colors.white;
    final borderColor = isDark
        ? Colors.white.withValues(alpha: 0.08)
        : Colors.black.withValues(alpha: 0.06);

    final List<Map<String, String>> topics = [
      {'tag': 'KarakterGelisimi', 'posts': '248'},
      {'tag': 'EvrenTasarimi', 'posts': '182'},
      {'tag': 'FantastikKurgu', 'posts': '145'},
      {'tag': 'BolumYorumlari', 'posts': '98'},
      {'tag': 'YazarlikIpuclari', 'posts': '76'},
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.local_fire_department_rounded,
                    color: Colors.orange, size: 18),
              ),
              const SizedBox(width: 10),
              Text(
                l10n.gundemdekiKonular,
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...topics.map((t) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        '#${t['tag']}',
                        style: GoogleFonts.outfit(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.orange,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.white.withValues(alpha: 0.06)
                            : Colors.grey.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '${t['posts']}',
                        style: GoogleFonts.outfit(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: isDark ? Colors.grey[400] : Colors.grey[600],
                        ),
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  // ─── SPOTLIGHT AUTHORS DISCOVERY CARD (from web sidebar) ───
  Widget _buildSpotlightAuthorsCard(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBg = isDark ? AppTheme.darkSurface : Colors.white;
    final borderColor = isDark
        ? Colors.white.withValues(alpha: 0.08)
        : Colors.black.withValues(alpha: 0.06);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.stars_rounded,
                    color: Colors.orange, size: 18),
              ),
              const SizedBox(width: 10),
              Text(
                l10n.haftaninYazarlari,
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: isDark ? Colors.white : Colors.black87,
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
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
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
                                  style: GoogleFonts.outfit(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: isDark
                                        ? Colors.white
                                        : Colors.black87,
                                  ),
                                ),
                                Text(
                                  username,
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: isDark
                                        ? Colors.grey[400]
                                        : Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFFFF8A00),
                                  Color(0xFFFF5E00),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Text(
                              l10n.profil,
                              style: GoogleFonts.outfit(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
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
    );
  }
}
