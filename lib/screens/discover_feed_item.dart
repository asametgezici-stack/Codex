import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../models/story_teaser.dart';
import 'story_detail_screen.dart';
import 'public_profile_screen.dart';
import '../widgets/teaser/teaser_comments_sheet.dart';
import '../widgets/teaser/friend_selection_sheet.dart';
import '../services/notification_service.dart';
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

class _DiscoverFeedItemState extends State<DiscoverFeedItem>
    with SingleTickerProviderStateMixin {
  bool _isLiked = false;
  int _likesCount = 0;
  bool _showHeartAnimation = false;
  bool _isSaved = false;
  bool _isFollowing = false;
  int? _storyReadingMinutes;
  String? _storyCategory;

  // Ken Burns animation
  late AnimationController _kenBurnsController;
  late Animation<double> _scaleAnimation;
  late Animation<Alignment> _alignAnimation;

  @override
  void initState() {
    super.initState();
    _likesCount = widget.teaser.likesCount;
    _checkIfLiked();
    _checkIfSaved();
    _checkIfFollowing();
    _loadStoryDetails();

    // Ken Burns: slow zoom + pan over 12 seconds
    _kenBurnsController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat(reverse: true);
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(parent: _kenBurnsController, curve: Curves.easeInOut),
    );
    _alignAnimation = AlignmentTween(
      begin: Alignment.center,
      end: const Alignment(0.3, -0.2),
    ).animate(
      CurvedAnimation(parent: _kenBurnsController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _kenBurnsController.dispose();
    super.dispose();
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
    if (widget.teaser.storyId == null) return;
    
    try {
      final doc = await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.teaser.storyId)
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

    return GestureDetector(
      onDoubleTap: _onDoubleTap,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // 1. Background Image with Ken Burns Effect
          if (widget.teaser.backgroundImageUrl != null &&
              widget.teaser.backgroundImageUrl!.isNotEmpty)
            AnimatedBuilder(
              animation: _kenBurnsController,
              builder: (context, child) => ClipRect(
                child: Transform.scale(
                  scale: _scaleAnimation.value,
                  alignment: _alignAnimation.value,
                  child: child,
                ),
              ),
              child: CachedNetworkImage(
                imageUrl: widget.teaser.backgroundImageUrl!,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
                memCacheWidth: 400,
                memCacheHeight: 800,
                placeholder: (context, url) => Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: colors,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: colors,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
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

          // 2. Cinematic Gradient Overlay (Header protection + Center readability + Bottom deep darkness)
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withValues(alpha: 0.5),
                    Colors.black.withValues(alpha: 0.2),
                    Colors.black.withValues(alpha: 0.8),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.0, 0.45, 1.0],
                ),
              ),
            ),
          ),

          // 3. Center Text (The Teaser Quote with Cinematic Typography)
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "❝",
                    style: GoogleFonts.playfairDisplay(
                      color: Colors.orangeAccent.withValues(alpha: 0.6),
                      fontSize: 44,
                      fontWeight: FontWeight.bold,
                    ),
                  ).animate().fadeIn(duration: 600.ms).scale(begin: const Offset(0.8, 0.8)),
                  const SizedBox(height: 8),
                  Text(
                    widget.teaser.teaserText,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.playfairDisplay(
                      color: Colors.white,
                      fontSize: 22,
                      height: 1.5,
                      fontWeight: FontWeight.w600,
                      fontStyle: FontStyle.italic,
                      shadows: [
                        Shadow(
                          color: Colors.black.withValues(alpha: 0.8),
                          blurRadius: 15,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                  )
                      .animate()
                      .fadeIn(duration: 800.ms)
                      .moveY(begin: 30, end: 0, curve: Curves.easeOutQuad),
                  const SizedBox(height: 16),
                  Text(
                    "❞",
                    style: GoogleFonts.playfairDisplay(
                      color: Colors.orangeAccent.withValues(alpha: 0.6),
                      fontSize: 44,
                      fontWeight: FontWeight.bold,
                    ),
                  ).animate().fadeIn(duration: 600.ms, delay: 300.ms).scale(begin: const Offset(0.8, 0.8)),
                ],
              ),
            ),
          ),

          // 4. Double Tap Heart Animation
          if (_showHeartAnimation)
            Center(
              child: Icon(
                Icons.favorite,
                color: Colors.white.withValues(alpha: 0.85),
                size: 100,
              )
                  .animate()
                  .scale(
                      begin: const Offset(0.5, 0.5),
                      end: const Offset(1.5, 1.5),
                      duration: 200.ms,
                      curve: Curves.easeOutBack)
                  .fadeOut(delay: 500.ms, duration: 300.ms),
            ),

          // 5. Sleek Floating Left Progress Indicator
          Positioned(
            left: 8,
            top: 150,
            bottom: 250,
            width: 2,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(1),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    bottom: 120,
                    left: 0,
                    right: 0,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Colors.orangeAccent, Colors.pinkAccent],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                        borderRadius: BorderRadius.circular(1),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.orangeAccent.withValues(alpha: 0.6),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 6. Right Side Action Bar (Glassmorphic Buttons)
          Positioned(
            right: 16,
            bottom: 180 + MediaQuery.of(context).padding.bottom,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _buildProfileAvatar(),
                const SizedBox(height: 18),
                _buildGlassActionButton(
                  icon: _isLiked ? Icons.favorite : Icons.favorite_border,
                  iconColor: _isLiked ? Colors.redAccent : Colors.white,
                  label: _formatCount(_likesCount),
                  onTap: _toggleLikeTeaser,
                  isPulse: !_isLiked,
                ),
                const SizedBox(height: 18),
                _buildGlassActionButton(
                  icon: Icons.chat_bubble_outline,
                  label: l10n.comments,
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (context) =>
                          TeaserCommentsSheet(teaserId: widget.teaser.id),
                    );
                  },
                ),
                const SizedBox(height: 18),
                _buildGlassActionButton(
                  icon: _isSaved ? Icons.bookmark : Icons.bookmark_border,
                  iconColor: _isSaved ? Colors.orangeAccent : Colors.white,
                  label: l10n.saved,
                  onTap: _toggleSaveTeaser,
                ),
                const SizedBox(height: 18),
                _buildGlassActionButton(
                  icon: Icons.send_rounded,
                  label: l10n.send,
                  onTap: _showShareOptions,
                ),
              ],
            ).animate().slideX(
                begin: 1.0,
                end: 0,
                duration: 600.ms,
                curve: Curves.easeOutExpo),
          ),

          // 7. Bottom Info Area (Glassmorphism Info Card)
          Positioned(
            left: 16,
            right: 80,
            bottom: 16 + MediaQuery.of(context).padding.bottom,
            child: _buildInfoCard(l10n)
                .animate()
                .slideY(
                    begin: 0.5,
                    end: 0,
                    duration: 500.ms,
                    curve: Curves.easeOutExpo),
          ),

          // 8. Swipe Hint Overlay (only for first teaser item to guide user)
          if (widget.isFirstItem)
            Positioned(
              bottom: 240 + MediaQuery.of(context).padding.bottom,
              left: 0,
              right: 0,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.keyboard_double_arrow_up_rounded,
                      color: Colors.white70,
                      size: 32,
                    )
                        .animate(onPlay: (controller) => controller.repeat())
                        .moveY(begin: 10, end: -10, duration: 1000.ms, curve: Curves.easeInOut)
                        .fadeOut(duration: 1000.ms),
                    const SizedBox(height: 4),
                    Text(
                      l10n.swipeUpDiscover,
                      style: GoogleFonts.outfit(
                        color: Colors.white70,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 1,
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
      final l10n = AppLocalizations.of(context)!;
    final List<String> genres = [];
    final bool isTurkish = Localizations.localeOf(context).languageCode == 'tr';
    
    if (_storyCategory != null && _storyCategory!.isNotEmpty) {
      genres.add(CategoryHelper.getTranslatedCategory(context, _storyCategory!));
    } else if (widget.teaser.storyId != null) {
      // Linked to a story, but category not yet loaded or missing
      genres.add(isTurkish ? 'Hikaye' : 'Story');
    } else {
      // Independent post/Cody
      genres.add(l10n.independentPost);
    }

    final int fallbackMinutes = 3 + (widget.teaser.teaserText.length % 12);
    final int readingMinutes = _storyReadingMinutes ?? fallbackMinutes;

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.35),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.12),
              width: 1.5,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Genre Tags + Reading Time + Views
              Row(
                children: [
                  ...genres.map((genre) => Container(
                    margin: const EdgeInsets.only(right: 6),
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.orangeAccent.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Colors.orangeAccent.withValues(alpha: 0.4),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      genre,
                      style: GoogleFonts.outfit(
                        color: Colors.orangeAccent,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  )),
                  const Spacer(),
                  // Views & Reading Time Info
                  Row(
                    children: [
                      const Icon(Icons.remove_red_eye_outlined, color: Colors.white70, size: 12),
                      const SizedBox(width: 4),
                      Text(
                        _formatCount(widget.teaser.viewsCount),
                        style: GoogleFonts.outfit(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(width: 10),
                      const Icon(Icons.access_time_rounded, color: Colors.white70, size: 12),
                      const SizedBox(width: 4),
                      Text(
                        "$readingMinutes ${l10n.readingTime}",
                        style: GoogleFonts.outfit(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Title (Story or Teaser Title)
              if (widget.teaser.storyTitle != null) ...[
                Text(
                  widget.teaser.storyTitle!,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    shadows: [const Shadow(color: Colors.black38, blurRadius: 4, offset: Offset(0, 1))],
                  ),
                ),
                const SizedBox(height: 4),
              ],

              // Description / Comment
              if (widget.teaser.description != null && widget.teaser.description!.isNotEmpty) ...[
                Text(
                  widget.teaser.description!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.outfit(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: 14,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 12),
              ],

              // Author Line + Follow / Unfollow pill + Read Now
              Row(
                children: [
                  // Author Info
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PublicProfileScreen(userId: widget.teaser.authorId),
                          ),
                        );
                      },
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(1.5),
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                colors: [Colors.orangeAccent, Colors.pinkAccent],
                              ),
                            ),
                            child: CircleAvatar(
                              radius: 14,
                              backgroundColor: Colors.black87,
                              backgroundImage: widget.teaser.authorPic != null
                                  ? NetworkImage(widget.teaser.authorPic!)
                                  : null,
                              child: widget.teaser.authorPic == null
                                  ? const Icon(Icons.person, size: 14, color: Colors.white)
                                  : null,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.teaser.storyAuthorName ?? widget.teaser.authorName ?? l10n.unknown,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "@${widget.teaser.authorName?.replaceAll(' ', '').toLowerCase() ?? 'user'}",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.outfit(
                                    color: Colors.white60,
                                    fontSize: 10,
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

                  // Follow / Following Action pill
                  if (FirebaseAuth.instance.currentUser != null &&
                      FirebaseAuth.instance.currentUser!.uid != widget.teaser.authorId)
                    GestureDetector(
                      onTap: _toggleFollowAuthor,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: _isFollowing ? Colors.transparent : Colors.orangeAccent.withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: _isFollowing ? Colors.white60 : Colors.transparent,
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              _isFollowing ? Icons.check : Icons.add,
                              color: Colors.white,
                              size: 10,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              _isFollowing ? l10n.following : l10n.follow,
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),

              // READ NOW Button (if linked to a story) - Full-Width premium call to action
              if (widget.teaser.storyId != null) ...[
                const SizedBox(height: 12),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (c) => StoryDetailScreen(
                          storyId: widget.teaser.storyId!,
                          storyTitle: widget.teaser.storyTitle!,
                          imageUrl: widget.teaser.backgroundImageUrl ?? 'https://picsum.photos/150',
                        ),
                      ),
                    );
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Colors.orangeAccent, Colors.deepOrange],
                      ),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.orangeAccent.withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.menu_book, color: Colors.white, size: 14),
                        const SizedBox(width: 6),
                        Text(
                          l10n.readNow,
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ).animate(onPlay: (controller) => controller.repeat(reverse: true))
                    .scale(end: const Offset(1.02, 1.02), duration: 1000.ms, curve: Curves.easeInOut),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGlassActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color iconColor = Colors.white,
    bool isPulse = false,
  }) {
    Widget button = ClipOval(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.1),
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.15),
              width: 1.5,
            ),
          ),
          child: Icon(icon, color: iconColor, size: 24),
        ),
      ),
    );

    if (isPulse) {
      button = button.animate(onPlay: (controller) => controller.repeat(reverse: true))
          .scale(end: const Offset(1.06, 1.06), duration: 1200.ms, curve: Curves.easeInOut);
    }

    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: button,
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: GoogleFonts.outfit(
            color: Colors.white.withValues(alpha: 0.9),
            fontSize: 12,
            fontWeight: FontWeight.w600,
            shadows: [
              const Shadow(color: Colors.black54, blurRadius: 4, offset: Offset(0, 1)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProfileAvatar() {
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
      child: Container(
        width: 52,
        height: 52,
        padding: const EdgeInsets.all(2),
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [Colors.orangeAccent, Colors.pinkAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: Colors.black87,
              backgroundImage: widget.teaser.authorPic != null
                  ? NetworkImage(widget.teaser.authorPic!)
                  : const NetworkImage("https://picsum.photos/150"),
            ),
            if (!isSelf)
              Positioned(
                bottom: -4,
                left: 0,
                right: 0,
                child: GestureDetector(
                  onTap: _toggleFollowAuthor,
                  child: Center(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      height: 18,
                      width: 18,
                      decoration: BoxDecoration(
                        color: _isFollowing ? Colors.green : Colors.orangeAccent,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.black87, width: 1.5),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.3),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Icon(
                        _isFollowing ? Icons.check : Icons.add,
                        color: Colors.white,
                        size: 11,
                      ),
                    ),
                  ),
                ),
              )
          ],
        ),
      ),
    );
  }

  void _showShareOptions() {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  l10n.share,
                  style: GoogleFonts.outfit(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildShareOption(
                      icon: Icons.people_alt_rounded,
                      label: l10n.sendMessage,
                      color: Colors.blueAccent,
                      onTap: () {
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
                    _buildShareOption(
                      icon: Icons.share_rounded,
                      label: l10n.share,
                      color: Colors.orangeAccent,
                      onTap: () {
                        Navigator.pop(context);
                        final String shareText =
                            l10n.codyShareText(widget.teaser.teaserText);
                        // ignore: deprecated_member_use
                        Share.share(shareText);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildShareOption({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 32),
          ),
          const SizedBox(height: 12),
          Text(
            label,
            style: GoogleFonts.outfit(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
