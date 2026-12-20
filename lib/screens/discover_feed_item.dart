import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../models/story_teaser.dart';
import 'story_detail_screen.dart';
import 'public_profile_screen.dart';
import '../widgets/common/codex_cached_image.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/teaser/teaser_comments_sheet.dart';
import '../widgets/teaser/friend_selection_sheet.dart';
import '../services/notification_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../utils/category_helper.dart';

class DiscoverFeedItem extends StatefulWidget {
  final StoryTeaser teaser;
  final bool isFirstItem;

  const DiscoverFeedItem({
    super.key,
    required this.teaser,
    this.isFirstItem = false,
  });

  @override
  State<DiscoverFeedItem> createState() => _DiscoverFeedItemState();
}

class _DiscoverFeedItemState extends State<DiscoverFeedItem> {
  bool _isLiked = false;
  int _likesCount = 0;
  bool _showHeartAnimation = false;
  bool _isSaved = false;
  bool _isFollowing = false;
  int? _storyReadingMinutes;
  String? _storyCategory;

  @override
  void initState() {
    super.initState();
    _likesCount = widget.teaser.likesCount;
    _checkIfLiked();
    _checkIfSaved();
    _checkIfFollowing();
    _loadStoryDetails();
  }

  void _checkIfLiked() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final doc = await FirebaseFirestore.instance
        .collection('story_teasers')
        .doc(widget.teaser.id)
        .collection('likes')
        .doc(user.uid)
        .get();

    if (mounted && doc.exists) {
      setState(() => _isLiked = true);
    }
  }

  void _checkIfSaved() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('saved_teasers')
        .doc(widget.teaser.id)
        .get();

    if (mounted && doc.exists) {
      setState(() => _isSaved = true);
    }
  }

  void _checkIfFollowing() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('following')
        .doc(widget.teaser.authorId)
        .get();

    if (mounted && doc.exists) {
      setState(() => _isFollowing = true);
    }
  }

  void _loadStoryDetails() async {
    final sid = widget.teaser.storyId?.trim() ?? '';
    if (sid.isEmpty) return;
    
    try {
      final doc = await FirebaseFirestore.instance
          .collection('stories')
          .doc(sid)
          .get();
          
      if (mounted && doc.exists) {
        final data = doc.data();
        final stats = data?['stats'] as Map<String, dynamic>?;
        final int totalWords = stats?['totalWords'] ?? 0;
        
        final String? category = data?['category'] as String?;
        final List<dynamic>? categoriesList = data?['categories'] as List<dynamic>?;
        String? finalCategory;
        if (category != null && category.isNotEmpty) {
          finalCategory = category;
        } else if (categoriesList != null && categoriesList.isNotEmpty) {
          finalCategory = categoriesList.first.toString();
        }
        
        setState(() {
          if (totalWords > 0) {
            _storyReadingMinutes = (totalWords / 200).ceil();
          }
          _storyCategory = finalCategory;
        });
      }
    } catch (e) {
      debugPrint("Error loading story totalWords: $e");
    }
  }

  Future<void> _toggleSaveTeaser() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final l10n = AppLocalizations.of(context)!;
    final isCurrentlySaved = _isSaved;

    setState(() {
      _isSaved = !_isSaved;
    });

    try {
      final docRef = FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('saved_teasers')
          .doc(widget.teaser.id);

      if (isCurrentlySaved) {
          final l10n = AppLocalizations.of(context)!;
        await docRef.delete();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.postUnsaved),
            duration: const Duration(seconds: 1),
          ));
        }
      } else {
        await docRef.set({
          ...widget.teaser.toMap(),
          'savedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.postSaved),
            duration: const Duration(seconds: 1),
          ));
        }
      }
    } catch (e) {
      if (mounted) {
          final l10n = AppLocalizations.of(context)!;
        setState(() {
          _isSaved = isCurrentlySaved;
        });
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.error(e.toString()))));
      }
    }
  }

  Future<void> _toggleFollowAuthor() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final l10n = AppLocalizations.of(context)!;
    final isCurrentlyFollowing = _isFollowing;

    setState(() {
      _isFollowing = !_isFollowing;
    });

    try {
      await NotificationService.toggleFollow(
        targetUserId: widget.teaser.authorId,
        isFollowing: isCurrentlyFollowing,
        l10n: l10n,
      );
    } catch (e) {
      if (mounted) {
          final l10n = AppLocalizations.of(context)!;
        setState(() {
          _isFollowing = isCurrentlyFollowing;
        });
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.error(e.toString()))));
      }
    }
  }

  String _formatCount(int count) {
    if (count >= 1000000) {
      double value = count / 1000000;
      return "${value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 1)}M";
    } else if (count >= 1000) {
      double value = count / 1000;
      return "${value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 1)}K";
    }
    return count.toString();
  }

  void _onDoubleTap() {
    if (!_isLiked) {
      _toggleLikeTeaser();
      setState(() => _showHeartAnimation = true);
      Future.delayed(const Duration(milliseconds: 1000), () {
        if (mounted) setState(() => _showHeartAnimation = false);
      });
    }
  }

  Future<void> _toggleLikeTeaser() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    setState(() {
      if (_isLiked) {
        _isLiked = false;
        _likesCount--;
      } else {
        _isLiked = true;
        _likesCount++;
      }
    });

    final teaserRef = FirebaseFirestore.instance
        .collection('story_teasers')
        .doc(widget.teaser.id);
    final likeRef = teaserRef.collection('likes').doc(user.uid);

    if (_isLiked) {
      await likeRef.set({'timestamp': FieldValue.serverTimestamp()});
      await teaserRef.update({'likesCount': FieldValue.increment(1)});
    } else {
      await likeRef.delete();
      await teaserRef.update({'likesCount': FieldValue.increment(-1)});
    }
  }

  Color _hexToColor(String hexString) {
    if (hexString.isEmpty) return Colors.black;
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors =
        widget.teaser.gradientColors.map((c) => _hexToColor(c)).toList();
    if (colors.isEmpty) colors.addAll([Colors.black87, Colors.grey.shade900]);
    if (colors.length == 1) {
      colors.add(colors.first); // Need at least 2 for linear gradient
    }

    const tDark = FolioTokens.dark;
    return GestureDetector(
      onDoubleTap: _onDoubleTap,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (CodexCachedImage.isValidUrl(widget.teaser.backgroundImageUrl))
            CodexCachedImage(
              imageUrl: widget.teaser.backgroundImageUrl!,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
              memCacheWidth: 540,
              memCacheHeight: 960,
              placeholder: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: colors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
              errorWidget: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: colors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            )
          else
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: colors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),

          // Obsidian scrim preserving clean contrast
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    tDark.bgCanvas.withValues(alpha: 0.68),
                    tDark.bgCanvas.withValues(alpha: 0.44),
                    tDark.bgCanvas.withValues(alpha: 0.94),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.0, 0.45, 1.0],
                ),
              ),
            ),
          ),

          // Center Editorial Quote Stage
          Center(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(26, 86, 78, 190),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 28,
                    height: 3,
                    color: tDark.signalCoral,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.teaser.teaserText,
                    textAlign: TextAlign.center,
                    maxLines: 8,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.merriweather(
                      color: tDark.inkPrimary,
                      fontSize: 20.5,
                      height: 1.55,
                      fontWeight: FontWeight.w600,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: 28,
                    height: 3,
                    color: tDark.signalCoral,
                  ),
                ],
              ),
            ),
          ),

          if (_showHeartAnimation)
            Center(
              child: Icon(
                Icons.favorite_rounded,
                color: tDark.signalCoral,
                size: 84,
              ),
            ),

          // Right Side Tactile Action Rail
          Positioned(
            right: 12,
            bottom: 168 + MediaQuery.of(context).padding.bottom,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _buildProfileAvatar(),
                const SizedBox(height: 16),
                _buildRailActionButton(
                  icon: _isLiked
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  iconColor: _isLiked ? tDark.signalCoral : tDark.inkPrimary,
                  label: _formatCount(_likesCount),
                  onTap: () {
                    HapticFeedback.lightImpact();
                    _toggleLikeTeaser();
                  },
                ),
                const SizedBox(height: 12),
                _buildRailActionButton(
                  icon: Icons.chat_bubble_outline_rounded,
                  label: l10n.comments,
                  onTap: () {
                    HapticFeedback.selectionClick();
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (context) =>
                          TeaserCommentsSheet(teaserId: widget.teaser.id),
                    );
                  },
                ),
                const SizedBox(height: 12),
                _buildRailActionButton(
                  icon: _isSaved
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  iconColor: _isSaved ? tDark.signalCoral : tDark.inkPrimary,
                  label: l10n.saved,
                  onTap: () {
                    HapticFeedback.lightImpact();
                    _toggleSaveTeaser();
                  },
                ),
                const SizedBox(height: 12),
                _buildRailActionButton(
                  icon: Icons.send_rounded,
                  label: l10n.send,
                  onTap: _showShareOptions,
                ),
              ],
            ),
          ),

          // Bottom Kinetic Folio Obsidian Info Bento Card
          Positioned(
            left: 14,
            right: 72,
            bottom: 14 + MediaQuery.of(context).padding.bottom,
            child: _buildInfoCard(l10n),
          ),

          if (widget.isFirstItem)
            Positioned(
              bottom: 248 + MediaQuery.of(context).padding.bottom,
              left: 0,
              right: 70,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.keyboard_double_arrow_up_rounded,
                      color: tDark.signalCoral,
                      size: 24,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      folioUpper(context, l10n.swipeUpDiscover),
                      style: FolioTypography.mono(
                        color: tDark.inkSecondary,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(AppLocalizations l10n) {
    const tDark = FolioTokens.dark;
    final List<String> genres = [];
    final String? trimmedStoryId = widget.teaser.storyId?.trim();
    final bool hasStory = trimmedStoryId != null && trimmedStoryId.isNotEmpty;

    if (_storyCategory != null && _storyCategory!.isNotEmpty) {
      genres.add(CategoryHelper.getTranslatedCategory(context, _storyCategory!));
    } else if (hasStory) {
      genres.add(l10n.story);
    } else {
      genres.add(l10n.independentPost);
    }

    final int? readingMinutes =
        (_storyReadingMinutes != null && _storyReadingMinutes! > 0)
            ? _storyReadingMinutes
            : null;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: tDark.surfaceCard.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
        border: Border.all(
          color: tDark.borderSubtle,
          width: FolioMetrics.hairline,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              ...genres.map(
                (genre) => Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: FolioMonoBadge(
                    label: genre.toUpperCase(),
                    backgroundColor: tDark.signalCoral.withValues(alpha: 0.16),
                    textColor: tDark.signalCoral,
                    borderColor: tDark.signalCoral.withValues(alpha: 0.35),
                    fontSize: 9,
                  ),
                ),
              ),
              const Spacer(),
              FolioMonoBadge(
                icon: Icons.visibility_outlined,
                label: _formatCount(widget.teaser.viewsCount),
                backgroundColor: tDark.surfaceElevated,
                textColor: tDark.inkSecondary,
                borderColor: tDark.borderSubtle,
                fontSize: 9.5,
              ),
              if (readingMinutes != null) ...[
                const SizedBox(width: 6),
                FolioMonoBadge(
                  icon: Icons.schedule_rounded,
                  label: '$readingMinutes ${l10n.readingTime}',
                  backgroundColor: tDark.surfaceElevated,
                  textColor: tDark.inkSecondary,
                  borderColor: tDark.borderSubtle,
                  fontSize: 9.5,
                ),
              ],
            ],
          ),
          const SizedBox(height: 10),

          if (widget.teaser.storyTitle != null &&
              widget.teaser.storyTitle!.trim().isNotEmpty) ...[
            Text(
              widget.teaser.storyTitle!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: FolioTypography.display(
                color: tDark.inkPrimary,
                fontSize: 18,
                letterSpacing: -0.4,
              ),
            ),
            const SizedBox(height: 3),
          ],

          if (widget.teaser.description != null &&
              widget.teaser.description!.isNotEmpty) ...[
            Text(
              widget.teaser.description!,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: FolioTypography.body(
                color: tDark.inkSecondary,
                fontSize: 13,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 10),
          ],

          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PublicProfileScreen(
                          userId: widget.teaser.authorId,
                        ),
                      ),
                    );
                  },
                  child: Row(
                    children: [
                      CodexAvatar(
                        imageUrl: widget.teaser.authorPic,
                        name: widget.teaser.storyAuthorName ??
                            widget.teaser.authorName ??
                            l10n.unknown,
                        radius: 15,
                        showBorder: true,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.teaser.storyAuthorName ??
                                  widget.teaser.authorName ??
                                  l10n.unknown,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: FolioTypography.display(
                                color: tDark.inkPrimary,
                                fontSize: 13,
                                letterSpacing: -0.2,
                              ),
                            ),
                            Text(
                              "@${widget.teaser.authorName?.replaceAll(' ', '').toLowerCase() ?? 'user'}",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: FolioTypography.mono(
                                color: tDark.inkMuted,
                                fontSize: 9.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              if (FirebaseAuth.instance.currentUser != null &&
                  FirebaseAuth.instance.currentUser!.uid !=
                      widget.teaser.authorId)
                GestureDetector(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    _toggleFollowAuthor();
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color:
                          _isFollowing ? Colors.transparent : tDark.signalCoral,
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.innerRadius + 2),
                      border: Border.all(
                        color: _isFollowing
                            ? tDark.borderSubtle
                            : tDark.signalCoral,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _isFollowing ? Icons.check_rounded : Icons.add_rounded,
                          color: Colors.white,
                          size: 12,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _isFollowing ? l10n.following : l10n.follow,
                          style: FolioTypography.mono(
                            color: Colors.white,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),

          if (hasStory) ...[
            const SizedBox(height: 12),
            FolioTactileButton(
              label: l10n.readNow,
              leadingIcon: Icons.menu_book_rounded,
              trailingArrow: true,
              expanded: true,
              height: 42,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (c) => StoryDetailScreen(
                      storyId: trimmedStoryId,
                      storyTitle: widget.teaser.storyTitle ?? l10n.untitled,
                      imageUrl: widget.teaser.backgroundImageUrl ?? '',
                    ),
                  ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRailActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color iconColor = Colors.white,
  }) {
    const tDark = FolioTokens.dark;
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: tDark.surfaceCard.withValues(alpha: 0.90),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: tDark.borderSubtle,
                width: FolioMetrics.hairline,
              ),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: FolioTypography.mono(
            color: tDark.inkPrimary,
            fontSize: 9.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _buildProfileAvatar() {
    const tDark = FolioTokens.dark;
    final user = FirebaseAuth.instance.currentUser;
    final isSelf = user?.uid == widget.teaser.authorId;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                PublicProfileScreen(userId: widget.teaser.authorId),
          ),
        );
      },
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          CodexAvatar(
            imageUrl: widget.teaser.authorPic,
            name: widget.teaser.authorName ?? 'Codex',
            radius: 21,
            showBorder: true,
          ),
          if (!isSelf)
            Positioned(
              bottom: -5,
              left: 0,
              right: 0,
              child: GestureDetector(
                onTap: _toggleFollowAuthor,
                child: Center(
                  child: Container(
                    height: 18,
                    width: 18,
                    decoration: BoxDecoration(
                      color: _isFollowing
                          ? tDark.statusSuccess
                          : tDark.signalCoral,
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(color: tDark.bgCanvas, width: 1.5),
                    ),
                    child: Icon(
                      _isFollowing ? Icons.check : Icons.add,
                      color: Colors.white,
                      size: 11,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _showShareOptions() {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        padding: EdgeInsets.only(
          left: 18,
          right: 18,
          top: 12,
          bottom: MediaQuery.of(context).padding.bottom + 18,
        ),
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          border: Border.all(
            color: t.borderSubtle,
            width: FolioMetrics.hairline,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 34,
              height: 4,
              decoration: BoxDecoration(
                color: t.borderSubtle,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.share,
              style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: FolioTactileButton(
                    label: l10n.sendMessage,
                    leadingIcon: Icons.people_alt_rounded,
                    variant: FolioButtonVariant.petrolSecondary,
                    expanded: true,
                    onPressed: () {
                      Navigator.pop(context);
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) =>
                            FriendSelectionSheet(teaser: widget.teaser),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FolioTactileButton(
                    label: l10n.share,
                    leadingIcon: Icons.share_rounded,
                    expanded: true,
                    onPressed: () {
                      Navigator.pop(context);
                      final String shareText =
                          l10n.codyShareText(widget.teaser.teaserText);
                      SharePlus.instance.share(ShareParams(text: shareText));
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
