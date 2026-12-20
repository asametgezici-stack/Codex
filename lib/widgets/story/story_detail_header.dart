import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:share_plus/share_plus.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../utils/co_author_helper.dart';
import '../../screens/public_profile_screen.dart';
import '../mobile/folio_bento.dart';
import '../mobile/folio_buttons.dart';
import '../user_badge_widget.dart';

class StoryDetailHeader extends StatefulWidget {
  final String storyTitle;
  final String imageUrl;
  final String storyId;
  final String authorName;
  final String? realAuthorName;
  final String? authorUsername;
  final String authorId;
  final String? authorImageUrl;
  final bool isOriginal;
  final bool isCompleted;
  final bool isDuet;
  final bool hasAudio;
  final bool isInteractive;
  final List<String>? coAuthorNames;
  final List<String>? coAuthorIds;
  final Map<String, String>? coAuthorColors;
  final VoidCallback onAddToList;
  final VoidCallback? onReport;
  final VoidCallback onAuthorTap;
  final VoidCallback? onGift;
  final VoidCallback? onShareToChannel;
  final Color? dominantColor;
  final Color? vibrantColor;
  final double? rating;
  final int? ratingCount;

  const StoryDetailHeader({
    super.key,
    required this.storyTitle,
    required this.imageUrl,
    required this.storyId,
    required this.authorName,
    this.realAuthorName,
    this.authorUsername,
    required this.authorId,
    this.authorImageUrl,
    required this.isOriginal,
    this.isCompleted = false,
    this.isDuet = false,
    this.hasAudio = false,
    this.isInteractive = false,
    this.coAuthorNames,
    this.coAuthorIds,
    this.coAuthorColors,
    required this.onAddToList,
    this.onReport,
    required this.onAuthorTap,
    this.onGift,
    this.onShareToChannel,
    this.dominantColor,
    this.vibrantColor,
    this.rating,
    this.ratingCount,
  });

  @override
  State<StoryDetailHeader> createState() => _StoryDetailHeaderState();
}

class _StoryDetailHeaderState extends State<StoryDetailHeader> {
  late Future<DocumentSnapshot?> _authorFuture;
  Stream<DocumentSnapshot>? _followStream;
  bool _isFollowLoading = false;

  Future<DocumentSnapshot?> _fetchAuthorDoc() async {
    if (widget.authorId.isEmpty || FirebaseAuth.instance.currentUser == null) {
      return null;
    }
    return FirebaseFirestore.instance
        .collection('users')
        .doc(widget.authorId)
        .get();
  }

  Stream<DocumentSnapshot>? _buildFollowStream() {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;
    if (currentUserId == null ||
        widget.authorId.isEmpty ||
        currentUserId == widget.authorId) {
      return null;
    }
    return FirebaseFirestore.instance
        .collection('users')
        .doc(currentUserId)
        .collection('following')
        .doc(widget.authorId)
        .snapshots();
  }

  @override
  void initState() {
    super.initState();
    _authorFuture = _fetchAuthorDoc();
    _followStream = _buildFollowStream();
  }

  @override
  void didUpdateWidget(StoryDetailHeader oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.authorId != widget.authorId) {
      _authorFuture = _fetchAuthorDoc();
      _followStream = _buildFollowStream();
    }
  }

  Future<void> _toggleFollow(
      String currentUserId, String targetId, bool isFollowing) async {
    if (_isFollowLoading) return;
    HapticFeedback.lightImpact();
    setState(() => _isFollowLoading = true);
    try {
      final firestore = FirebaseFirestore.instance;
      await firestore.runTransaction((transaction) async {
        final currentUserRef = firestore.collection('users').doc(currentUserId);
        final targetUserRef = firestore.collection('users').doc(targetId);
        final followRef = currentUserRef.collection('following').doc(targetId);
        final followerRef =
            targetUserRef.collection('followers').doc(currentUserId);

        if (isFollowing) {
          transaction.delete(followRef);
          transaction.delete(followerRef);
          transaction.update(
              currentUserRef, {'stats.following': FieldValue.increment(-1)});
          transaction.update(targetUserRef, {
            'followerCount': FieldValue.increment(-1),
            'stats.followers': FieldValue.increment(-1),
          });
        } else {
          transaction
              .set(followRef, {'createdAt': FieldValue.serverTimestamp()});
          transaction
              .set(followerRef, {'createdAt': FieldValue.serverTimestamp()});
          transaction.update(
              currentUserRef, {'stats.following': FieldValue.increment(1)});
          transaction.update(targetUserRef, {
            'followerCount': FieldValue.increment(1),
            'stats.followers': FieldValue.increment(1),
          });
        }
      });
    } catch (e) {
      debugPrint("Error toggling follow: $e");
    } finally {
      if (mounted) setState(() => _isFollowLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final bool isOfficial = widget.authorId == "codex_library_official";
    final Color badgeAccent = widget.dominantColor ?? t.signalCoral;
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;

    return SliverAppBar(
      expandedHeight: 450,
      pinned: true,
      stretch: true,
      backgroundColor: t.bgCanvas,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      leadingWidth: 58,
      leading: Center(
        child: Padding(
          padding: const EdgeInsets.only(left: 10),
          child: FolioIconButton(
            icon: Icons.arrow_back_rounded,
            onPressed: () => Navigator.of(context).maybePop(),
            size: 38,
            backgroundColor: t.surfaceCard,
            iconColor: t.inkPrimary,
          ),
        ),
      ),
      actions: [
        if (widget.onReport != null)
          Padding(
            padding: const EdgeInsets.only(right: 4),
            child: FolioIconButton(
              icon: Icons.flag_outlined,
              tooltip: l10n.reportPost,
              onPressed: widget.onReport!,
              size: 38,
              backgroundColor: t.surfaceCard,
              iconColor: t.statusDanger,
            ),
          ),
        if (widget.onGift != null)
          Padding(
            padding: const EdgeInsets.only(right: 4),
            child: FolioIconButton(
              icon: Icons.card_giftcard_rounded,
              tooltip: l10n.gift,
              onPressed: widget.onGift,
              size: 38,
              backgroundColor: t.surfaceCard,
              iconColor: t.signalCoral,
            ),
          ),
        Padding(
          padding: const EdgeInsets.only(right: 4),
          child: FolioIconButton(
            icon: Icons.playlist_add_rounded,
            tooltip: l10n.addToList,
            onPressed: widget.onAddToList,
            size: 38,
            backgroundColor: t.surfaceCard,
            iconColor: t.inkPrimary,
          ),
        ),
        Padding(
          padding: EdgeInsets.only(
            right: widget.onShareToChannel != null ? 4 : 10,
          ),
          child: FolioIconButton(
            icon: Icons.share_rounded,
            tooltip: l10n.share,
            onPressed: () {
              final rawSlug = (widget.authorUsername ?? '')
                  .trim()
                  .replaceAll(RegExp(r'^@+'), '')
                  .replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '');
              final url = rawSlug.isNotEmpty
                  ? 'https://codexstories.com/story/$rawSlug/${widget.storyId}'
                  : 'https://codexstories.com/story/${widget.storyId}';
              SharePlus.instance.share(
                ShareParams(
                  text: '${widget.storyTitle} - ${widget.authorName}\n$url',
                  subject: widget.storyTitle,
                ),
              );
              final uid = FirebaseAuth.instance.currentUser?.uid;
              if (uid != null && uid.isNotEmpty) {
                FirebaseFirestore.instance.collection('users').doc(uid).set({
                  'stats': {'shares_count': FieldValue.increment(1)},
                }, SetOptions(merge: true)).catchError((_) {});
              }
            },
            size: 38,
            backgroundColor: t.surfaceCard,
            iconColor: t.inkPrimary,
          ),
        ),
        if (widget.onShareToChannel != null)
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: FolioIconButton(
              icon: Icons.campaign_rounded,
              tooltip: l10n.shareToChannel,
              onPressed: widget.onShareToChannel,
              size: 38,
              backgroundColor: t.surfaceCard,
              iconColor: t.inkPrimary,
            ),
          ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.parallax,
        background: Container(
          color: t.bgCanvas,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 220,
                child: Container(
                  decoration: BoxDecoration(
                    color: badgeAccent.withValues(alpha: 0.08),
                    border: Border(
                      bottom: BorderSide(
                          color: t.borderSubtle, width: FolioMetrics.hairline),
                    ),
                  ),
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 48, 20, 12),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 142,
                        height: 206,
                        decoration: BoxDecoration(
                          color: t.surfaceElevated,
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.midRadius),
                          border: Border.all(
                            color: t.borderSubtle,
                            width: FolioMetrics.hairline,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.14),
                              blurRadius: 22,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.midRadius),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Hero(
                                tag: "hero_cover_${widget.storyId}",
                                child: CachedNetworkImage(
                                  imageUrl: widget.imageUrl,
                                  fit: BoxFit.cover,
                                  memCacheHeight: 600,
                                  errorListener: (err) {
                                    debugPrint(
                                        "Story cover image 404 or network error: $err");
                                  },
                                  placeholder: (context, url) => Container(
                                    color: t.surfaceElevated,
                                    child: Center(
                                      child: SizedBox(
                                        width: 22,
                                        height: 22,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: t.signalCoral,
                                        ),
                                      ),
                                    ),
                                  ),
                                  errorWidget: (context, url, error) =>
                                      Container(
                                    color: t.surfaceElevated,
                                    padding: const EdgeInsets.all(10),
                                    child: Center(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.auto_stories_rounded,
                                            size: 34,
                                            color: badgeAccent,
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            widget.storyTitle,
                                            style: FolioTypography.body(
                                              fontSize: 10.5,
                                              fontWeight: FontWeight.w700,
                                              color: t.inkSecondary,
                                            ),
                                            maxLines: 2,
                                            textAlign: TextAlign.center,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 0,
                                bottom: 0,
                                left: 0,
                                width: 4,
                                child: Container(color: badgeAccent),
                              ),
                              if (widget.isOriginal || isOfficial)
                                Positioned(
                                  top: 8,
                                  right: 8,
                                  child: Container(
                                    padding: const EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                      color: t.contrastBlock,
                                      borderRadius: BorderRadius.circular(
                                          FolioMetrics.innerRadius),
                                      border: Border.all(
                                        color: badgeAccent.withValues(alpha: 0.7),
                                        width: FolioMetrics.hairline,
                                      ),
                                    ),
                                    child: Image.asset(
                                      'assets/images/logo1.png',
                                      height: 11,
                                      width: 11,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 6.0,
                        runSpacing: 6.0,
                        alignment: WrapAlignment.center,
                        children: [
                          if (widget.rating != null && widget.rating! > 0)
                            FolioMonoBadge(
                              label: widget.ratingCount != null &&
                                      widget.ratingCount! > 0
                                  ? '${widget.rating!.toStringAsFixed(1)} (${widget.ratingCount})'
                                  : widget.rating!.toStringAsFixed(1),
                              icon: Icons.star_rounded,
                              backgroundColor:
                                  t.statusWarning.withValues(alpha: 0.14),
                              textColor: t.statusWarning,
                              borderColor:
                                  t.statusWarning.withValues(alpha: 0.4),
                            ),
                          if (widget.isOriginal && !isOfficial)
                            _buildBadgeHelper(l10n.codexOriginal,
                                Icons.verified_outlined, t.signalCoral),
                          if (widget.hasAudio)
                            _buildBadgeHelper(l10n.badgeAudioBook,
                                Icons.headset_outlined, t.petrolTeal),
                          if (widget.isInteractive)
                            _buildBadgeHelper(l10n.badgeInteractive,
                                Icons.account_tree_outlined, t.signalCoral),
                          if (widget.isDuet)
                            _buildBadgeHelper(
                              l10n.unnamedCoAuthor,
                              Icons.people_outline_rounded,
                              const Color(0xFF2563EB),
                            ),
                          if (widget.isCompleted)
                            _buildBadgeHelper(
                                l10n.completed,
                                Icons.check_circle_outline_rounded,
                                t.statusSuccess),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        widget.storyTitle,
                        textAlign: TextAlign.center,
                        style: FolioTypography.display(
                          fontSize: 23,
                          height: 1.15,
                          color: t.inkPrimary,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          FutureBuilder<DocumentSnapshot?>(
                            future: _authorFuture,
                            builder: (context, snap) {
                              final userData =
                                  (snap.hasData && snap.data?.data() != null)
                                      ? snap.data!.data() as Map<String, dynamic>
                                      : null;
                              final displayName = isOfficial
                                  ? (widget.realAuthorName ?? widget.authorName)
                                  : (userData?['name'] ??
                                      userData?['username'] ??
                                      widget.authorName);

                              return GestureDetector(
                                onTap: widget.onAuthorTap,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: t.surfaceCard,
                                    borderRadius: BorderRadius.circular(
                                        FolioMetrics.capsuleRadius),
                                    border: Border.all(
                                      color: t.borderSubtle,
                                      width: FolioMetrics.hairline,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      _buildAuthorAvatar(
                                          userData, isOfficial, t, badgeAccent),
                                      if (widget.isDuet) ...[
                                        const SizedBox(width: 6),
                                        Container(
                                          width: 8,
                                          height: 8,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: CoAuthorHelper.hexToColor(
                                              widget.coAuthorColors?[widget.authorId] ??
                                                  CoAuthorHelper.paletteHex[0],
                                            ),
                                          ),
                                        ),
                                      ],
                                      const SizedBox(width: 8),
                                      ConstrainedBox(
                                        constraints:
                                            const BoxConstraints(maxWidth: 145),
                                        child: Text(
                                          displayName,
                                          style: FolioTypography.body(
                                            fontSize: 12.5,
                                            color: t.inkPrimary,
                                            fontWeight: FontWeight.w700,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      if (userData != null) ...[
                                        const SizedBox(width: 4),
                                        UserBadgeWidget(
                                          userData: userData,
                                          iconSize: 13,
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                          if (currentUserId != null &&
                              currentUserId != widget.authorId &&
                              !isOfficial &&
                              widget.authorId.isNotEmpty) ...[
                            const SizedBox(width: 8),
                            StreamBuilder<DocumentSnapshot>(
                              stream: _followStream,
                              builder: (context, followSnap) {
                                final bool isFollowing =
                                    followSnap.hasData && followSnap.data!.exists;
                                return GestureDetector(
                                  onTap: _isFollowLoading
                                      ? null
                                      : () => _toggleFollow(currentUserId,
                                          widget.authorId, isFollowing),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 11, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: isFollowing
                                          ? t.surfaceElevated
                                          : t.contrastBlock,
                                      borderRadius: BorderRadius.circular(
                                          FolioMetrics.capsuleRadius),
                                      border: Border.all(
                                        color: isFollowing
                                            ? t.borderSubtle
                                            : t.contrastBlock,
                                        width: FolioMetrics.hairline,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        if (_isFollowLoading)
                                          SizedBox(
                                            width: 10,
                                            height: 10,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 1.5,
                                              color: isFollowing
                                                  ? t.inkPrimary
                                                  : t.contrastInk,
                                            ),
                                          )
                                        else
                                          Icon(
                                            isFollowing
                                                ? Icons.check_rounded
                                                : Icons.add_rounded,
                                            size: 12,
                                            color: isFollowing
                                                ? t.inkPrimary
                                                : t.contrastInk,
                                          ),
                                        const SizedBox(width: 4),
                                        Text(
                                          isFollowing
                                              ? folioUpper(context, l10n.followingStatus)
                                              : folioUpper(context, l10n.followAction),
                                          style: FolioTypography.mono(
                                            fontSize: 9.5,
                                            color: isFollowing
                                                ? t.inkPrimary
                                                : t.contrastInk,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ],
                      ),
                      if (widget.isDuet &&
                          ((widget.coAuthorNames?.isNotEmpty ?? false) ||
                              (widget.coAuthorIds?.isNotEmpty ?? false))) ...[
                        const SizedBox(height: 8),
                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 6,
                          runSpacing: 6,
                          children: List.generate(
                            (widget.coAuthorIds?.isNotEmpty ?? false)
                                ? widget.coAuthorIds!.length
                                : (widget.coAuthorNames?.length ?? 0),
                            (i) {
                              final coUid = (widget.coAuthorIds != null &&
                                      i < widget.coAuthorIds!.length)
                                  ? widget.coAuthorIds![i]
                                  : '';
                              final coName = (widget.coAuthorNames != null &&
                                      i < widget.coAuthorNames!.length)
                                  ? widget.coAuthorNames![i]
                                  : l10n.unnamedCoAuthor;
                              final colorMap = widget.coAuthorColors;
                              final String? mappedHex =
                                  (coUid.isNotEmpty && colorMap != null)
                                      ? colorMap[coUid]
                                      : null;
                              final coHex = mappedHex ??
                                  CoAuthorHelper.paletteHex[
                                      (i + 1) % CoAuthorHelper.paletteHex.length];
                              final coColor = CoAuthorHelper.hexToColor(coHex);
                              return GestureDetector(
                                onTap: coUid.isNotEmpty
                                    ? () => Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) => PublicProfileScreen(
                                              userId: coUid,
                                            ),
                                          ),
                                        )
                                    : null,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: coColor.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(
                                        FolioMetrics.capsuleRadius),
                                    border: Border.all(
                                      color: coColor.withValues(alpha: 0.4),
                                      width: FolioMetrics.hairline,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        width: 7,
                                        height: 7,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: coColor,
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        coName,
                                        style: FolioTypography.body(
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w700,
                                          color: t.inkPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBadgeHelper(String text, IconData icon, Color accent) {
    return FolioMonoBadge(
      label: text.toUpperCase(),
      icon: icon,
      backgroundColor: accent.withValues(alpha: 0.12),
      textColor: accent,
      borderColor: accent.withValues(alpha: 0.35),
    );
  }

  Widget _buildAuthorAvatar(
    Map<String, dynamic>? userData,
    bool isOfficial,
    FolioTokens t,
    Color badgeAccent,
  ) {
    if (isOfficial) {
      return Container(
        width: 22,
        height: 22,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: t.contrastBlock,
          border: Border.all(
            color: badgeAccent,
            width: FolioMetrics.hairline,
          ),
        ),
        child: Image.asset(
          'assets/images/logo1.png',
          fit: BoxFit.contain,
        ),
      );
    }

    String? photoUrl = widget.authorImageUrl;
    if (userData != null) {
      final raw = userData['profilePic'] ??
          userData['photoURL'] ??
          userData['photoUrl'] ??
          userData['profileImageUrl'] ??
          userData['avatarUrl'] ??
          userData['avatar'];
      if (raw != null && raw.toString().trim().isNotEmpty) {
        photoUrl = raw.toString().trim();
      }
    }

    final bool hasValidUrl = photoUrl != null &&
        photoUrl.isNotEmpty &&
        (photoUrl.startsWith('http://') || photoUrl.startsWith('https://'));

    final displayName = isOfficial
        ? (widget.realAuthorName ?? widget.authorName)
        : (userData?['name'] ?? userData?['username'] ?? widget.authorName);
    final initial =
        displayName.trim().isNotEmpty ? displayName.trim()[0].toUpperCase() : '';

    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: t.borderSubtle,
          width: FolioMetrics.hairline,
        ),
      ),
      child: ClipOval(
        child: hasValidUrl
            ? CachedNetworkImage(
                imageUrl: photoUrl,
                width: 22,
                height: 22,
                fit: BoxFit.cover,
                memCacheWidth: 66,
                errorListener: (err) {
                  debugPrint("Story detail header author avatar error: $err");
                },
                placeholder: (context, url) =>
                    Container(color: t.surfaceElevated),
                errorWidget: (context, url, error) =>
                    _buildFallbackInitial(initial, t, badgeAccent),
              )
            : _buildFallbackInitial(initial, t, badgeAccent),
      ),
    );
  }

  Widget _buildFallbackInitial(
      String initial, FolioTokens t, Color badgeAccent) {
    if (initial.isNotEmpty) {
      return Container(
        color: badgeAccent.withValues(alpha: 0.18),
        child: Center(
          child: Text(
            initial,
            style: FolioTypography.mono(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: t.inkPrimary,
            ),
          ),
        ),
      );
    }
    return Container(
      color: t.surfaceElevated,
      child: Icon(
        Icons.person_rounded,
        size: 13,
        color: t.inkMuted,
      ),
    );
  }
}

