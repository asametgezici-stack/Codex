import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../user_badge_widget.dart';

class StoryDetailHeader extends StatefulWidget {
  final String storyTitle;
  final String imageUrl;
  final String storyId;
  final String authorName;
  final String? realAuthorName;
  final String authorId;
  final String? authorImageUrl;
  final bool isOriginal;
  final bool isCompleted;
  final bool isDuet;
  final bool hasAudio;
  final bool isInteractive;
  final List<String>? coAuthorNames;
  final VoidCallback onAddToList;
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
    required this.authorId,
    this.authorImageUrl,
    required this.isOriginal,
    this.isCompleted = false,
    this.isDuet = false,
    this.hasAudio = false,
    this.isInteractive = false,
    this.coAuthorNames,
    required this.onAddToList,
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
  late Future<DocumentSnapshot> _authorFuture;
  static const Color luxuryGold = Color(0xFFC5A059);
  bool _isFollowLoading = false;

  @override
  void initState() {
    super.initState();
    _authorFuture = FirebaseFirestore.instance
        .collection('users')
        .doc(widget.authorId)
        .get();
  }

  @override
  void didUpdateWidget(StoryDetailHeader oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.authorId != widget.authorId) {
      _authorFuture = FirebaseFirestore.instance
          .collection('users')
          .doc(widget.authorId)
          .get();
    }
  }

  Future<void> _toggleFollow(String currentUserId, String targetId, bool isFollowing) async {
    if (_isFollowLoading) return;
    setState(() => _isFollowLoading = true);
    try {
      final firestore = FirebaseFirestore.instance;
      await firestore.runTransaction((transaction) async {
        final currentUserRef = firestore.collection('users').doc(currentUserId);
        final targetUserRef = firestore.collection('users').doc(targetId);
        final followRef = currentUserRef.collection('following').doc(targetId);
        final followerRef = targetUserRef.collection('followers').doc(currentUserId);

        if (isFollowing) {
          transaction.delete(followRef);
          transaction.delete(followerRef);
          transaction.update(currentUserRef, {'stats.following': FieldValue.increment(-1)});
          transaction.update(targetUserRef, {'followerCount': FieldValue.increment(-1)});
        } else {
          transaction.set(followRef, {'createdAt': FieldValue.serverTimestamp()});
          transaction.set(followerRef, {'createdAt': FieldValue.serverTimestamp()});
          transaction.update(currentUserRef, {'stats.following': FieldValue.increment(1)});
          transaction.update(targetUserRef, {'followerCount': FieldValue.increment(1)});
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
    final bool isOfficial = widget.authorId == "codex_library_official";
    final Color badgeAccent = widget.dominantColor ?? luxuryGold;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    final currentUserId = FirebaseAuth.instance.currentUser?.uid;

    return SliverAppBar(
      expandedHeight: 490,
      pinned: true,
      stretch: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
      iconTheme: IconThemeData(color: isDark ? Colors.white : Colors.black87),
      actions: [
        if (widget.onGift != null)
          IconButton(
            icon: const Icon(Icons.card_giftcard),
            tooltip: l10n.gift,
            onPressed: widget.onGift,
          ),
        IconButton(
          icon: const Icon(Icons.playlist_add),
          tooltip: l10n.addToList,
          onPressed: widget.onAddToList,
        ),
        if (widget.onShareToChannel != null)
          IconButton(
            icon: const Icon(Icons.share),
            tooltip: l10n.shareToChannel,
            onPressed: widget.onShareToChannel,
          ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.parallax,
        background: Stack(
          fit: StackFit.expand,
          children: [
            // Deep Blurred Background
            ImageFiltered(
              imageFilter: ui.ImageFilter.blur(sigmaX: 36, sigmaY: 36),
              child: Opacity(
                opacity: isDark ? 0.32 : 0.12,
                child: CachedNetworkImage(
                  imageUrl: widget.imageUrl,
                  fit: BoxFit.cover,
                  memCacheHeight: 600,
                  errorListener: (err) {},
                  errorWidget: (context, url, error) => Container(color: Colors.transparent),
                ),
              ),
            ),
            // Multi-Layer Premium Vignette & Gradient Overlays
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: isDark ? 0.4 : 0.1),
                    Colors.transparent,
                    Theme.of(context).scaffoldBackgroundColor.withValues(alpha: 0.92),
                    Theme.of(context).scaffoldBackgroundColor,
                  ],
                  stops: const [0.0, 0.45, 0.88, 1.0],
                ),
              ),
            ),
            // Centered Content Column
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(top: 42.0, left: 16, right: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Modern rounded cinema poster card with dominant shadow glow
                    Container(
                      width: 140,
                      height: 210,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: isDark ? 0.18 : 0.12),
                          width: 1.2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: (widget.dominantColor ?? const Color(0xFFFF9800))
                                .withValues(alpha: isDark ? 0.45 : 0.25),
                            blurRadius: 40,
                            spreadRadius: 4,
                            offset: const Offset(0, 12),
                          ),
                          BoxShadow(
                            color: Colors.black.withValues(alpha: isDark ? 0.45 : 0.18),
                            blurRadius: 18,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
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
                                  debugPrint("Story cover image 404 or network error: $err");
                                },
                                placeholder: (context, url) => Container(
                                  color: isDark ? const Color(0xFF1B1B2A) : Colors.grey.shade200,
                                  child: const Center(
                                    child: SizedBox(
                                      width: 24,
                                      height: 24,
                                      child: CircularProgressIndicator(strokeWidth: 2),
                                    ),
                                  ),
                                ),
                                errorWidget: (context, url, error) => Container(
                                  color: isDark ? const Color(0xFF1E1B4B) : const Color(0xFFEEF2FF),
                                  child: Center(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.auto_stories_rounded,
                                          size: 38,
                                          color: (widget.dominantColor ?? const Color(0xFF6C5CE7)).withValues(alpha: 0.7),
                                        ),
                                        const SizedBox(height: 6),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                          child: Text(
                                            widget.storyTitle,
                                            style: GoogleFonts.outfit(
                                              fontSize: 10,
                                              fontWeight: FontWeight.bold,
                                              color: isDark ? Colors.white70 : Colors.black54,
                                            ),
                                            maxLines: 2,
                                            textAlign: TextAlign.center,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            // Glass screen reflection overlay
                            Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Colors.white.withValues(alpha: 0.08),
                                    Colors.transparent,
                                    Colors.black.withValues(alpha: 0.12),
                                  ],
                                  stops: const [0.0, 0.5, 1.0],
                                ),
                              ),
                            ),
                            // Golden/Dominant seal overlay
                            if (widget.isOriginal || isOfficial)
                              Positioned(
                                top: 8,
                                left: 8,
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.65),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: (widget.dominantColor ?? luxuryGold).withValues(alpha: 0.8),
                                        width: 1.0),
                                  ),
                                  child: Image.asset('assets/images/logo1.png',
                                      height: 10,
                                      width: 10,
                                      fit: BoxFit.contain),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Badges Row (Centered)
                    Wrap(
                      spacing: 8.0,
                      runSpacing: 8.0,
                      alignment: WrapAlignment.center,
                      children: [
                        if (widget.rating != null && widget.rating! > 0)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.amber.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.amber.withValues(alpha: 0.4), width: 0.8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.star_rounded, size: 13, color: Colors.amber),
                                const SizedBox(width: 4),
                                Text(
                                  widget.rating!.toStringAsFixed(1),
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.amber,
                                  ),
                                ),
                                if (widget.ratingCount != null && widget.ratingCount! > 0) ...[
                                  const SizedBox(width: 3),
                                  Text(
                                    "(${widget.ratingCount})",
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 9,
                                      color: isDark ? Colors.white60 : Colors.black54,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        if (widget.isOriginal && !isOfficial)
                          _buildOriginalBadge(l10n, badgeAccent),
                        if (widget.hasAudio)
                          _buildAudioBadge(l10n, badgeAccent),
                        if (widget.isInteractive)
                          _buildInteractiveBadge(l10n, badgeAccent),
                        if (widget.isDuet)
                          _buildDuetBadge(l10n, badgeAccent),
                        if (widget.isCompleted)
                          _buildCompletedBadge(l10n, badgeAccent),
                      ],
                    ),
                    const SizedBox(height: 14),
                    // Title Centered
                    Text(
                      widget.storyTitle,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 23,
                        fontWeight: FontWeight.w800,
                        color: isDark ? Colors.white : const Color(0xFF111116),
                        letterSpacing: -0.5,
                        height: 1.25,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 10),
                    // Author Info & Follow Row (Centered)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        FutureBuilder<DocumentSnapshot>(
                          future: _authorFuture,
                          builder: (context, snap) {
                            final userData = (snap.hasData && snap.data?.data() != null)
                                ? snap.data!.data() as Map<String, dynamic>
                                : null;
                            final displayName = isOfficial
                                ? (widget.realAuthorName ?? widget.authorName)
                                : (userData?['name'] ?? userData?['username'] ?? widget.authorName);

                            return GestureDetector(
                              onTap: widget.onAuthorTap,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? Colors.white.withValues(alpha: 0.06)
                                      : Colors.black.withValues(alpha: 0.04),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: (widget.dominantColor ?? luxuryGold).withValues(alpha: 0.28),
                                    width: 0.8,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    _buildAuthorAvatar(userData, isOfficial, isDark),
                                    const SizedBox(width: 8),
                                    ConstrainedBox(
                                      constraints: const BoxConstraints(maxWidth: 150),
                                      child: Text(
                                        displayName,
                                        style: GoogleFonts.plusJakartaSans(
                                          color: isDark ? Colors.white.withValues(alpha: 0.85) : Colors.black87,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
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
                        // Direct Follow Button in Header
                        if (currentUserId != null &&
                            currentUserId != widget.authorId &&
                            !isOfficial &&
                            widget.authorId.isNotEmpty) ...[
                          const SizedBox(width: 10),
                          StreamBuilder<DocumentSnapshot>(
                            stream: FirebaseFirestore.instance
                                .collection('users')
                                .doc(currentUserId)
                                .collection('following')
                                .doc(widget.authorId)
                                .snapshots(),
                            builder: (context, followSnap) {
                              final bool isFollowing =
                                  followSnap.hasData && followSnap.data!.exists;
                              return GestureDetector(
                                onTap: _isFollowLoading
                                    ? null
                                    : () => _toggleFollow(currentUserId,
                                        widget.authorId, isFollowing),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 9, vertical: 3.5),
                                  decoration: BoxDecoration(
                                    color: isFollowing
                                        ? (isDark ? Colors.white12 : Colors.black.withValues(alpha: 0.06))
                                        : badgeAccent.withValues(alpha: 0.16),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: isFollowing
                                          ? (isDark ? Colors.white24 : Colors.black12)
                                          : badgeAccent.withValues(alpha: 0.5),
                                      width: 0.8,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (_isFollowLoading)
                                        SizedBox(
                                          width: 9,
                                          height: 9,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 1.2,
                                            color: badgeAccent,
                                          ),
                                        )
                                      else
                                        Icon(
                                          isFollowing
                                              ? Icons.check_rounded
                                              : Icons.add_rounded,
                                          size: 11,
                                          color: isFollowing
                                              ? (isDark ? Colors.white70 : Colors.black87)
                                              : badgeAccent,
                                        ),
                                      const SizedBox(width: 4),
                                      Text(
                                        isFollowing
                                            ? l10n.followingStatus
                                            : l10n.followAction,
                                        style: GoogleFonts.plusJakartaSans(
                                          fontSize: 9.5,
                                          fontWeight: FontWeight.bold,
                                          color: isFollowing
                                              ? (isDark ? Colors.white70 : Colors.black87)
                                              : badgeAccent,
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
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompletedBadge(AppLocalizations l10n, Color accent) {
      final l10n = AppLocalizations.of(context)!;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return _buildBadgeHelper(l10n.completed, Icons.check_circle_outline_rounded, accent, isDark);
  }

  Widget _buildOriginalBadge(AppLocalizations l10n, Color accent) {
      final l10n = AppLocalizations.of(context)!;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return _buildBadgeHelper(l10n.codexOriginal, Icons.verified_outlined, accent, isDark);
  }

  Widget _buildDuetBadge(AppLocalizations l10n, Color accent) {
      final l10n = AppLocalizations.of(context)!;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return _buildBadgeHelper(l10n.badgeDuet, Icons.people_outline_rounded, accent, isDark);
  }

  Widget _buildAudioBadge(AppLocalizations l10n, Color accent) {
      final l10n = AppLocalizations.of(context)!;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return _buildBadgeHelper(l10n.badgeAudioBook, Icons.headset_outlined, accent, isDark);
  }

  Widget _buildInteractiveBadge(AppLocalizations l10n, Color accent) {
      final l10n = AppLocalizations.of(context)!;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return _buildBadgeHelper(l10n.badgeInteractive, Icons.account_tree_outlined, accent, isDark);
  }

  Widget _buildBadgeHelper(String text, IconData icon, Color accent, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.black.withValues(alpha: 0.02),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: accent.withValues(alpha: 0.35),
          width: 0.8,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: accent, size: 12),
          const SizedBox(width: 6),
          Text(
            text.toUpperCase(),
            style: GoogleFonts.plusJakartaSans(
              color: isDark ? Colors.white.withValues(alpha: 0.9) : Colors.black87,
              fontSize: 9,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAuthorAvatar(Map<String, dynamic>? userData, bool isOfficial, bool isDark) {
    if (isOfficial) {
      return Container(
        width: 22,
        height: 22,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.black.withValues(alpha: 0.65),
          border: Border.all(
            color: (widget.dominantColor ?? luxuryGold).withValues(alpha: 0.8),
            width: 1.0,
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
    final initial = displayName.trim().isNotEmpty ? displayName.trim()[0].toUpperCase() : '';

    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: (widget.dominantColor ?? luxuryGold).withValues(alpha: 0.6),
          width: 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: (widget.dominantColor ?? luxuryGold).withValues(alpha: 0.25),
            blurRadius: 4,
            spreadRadius: 0.5,
          ),
        ],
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
                placeholder: (context, url) => Container(
                  color: isDark ? const Color(0xFF1E1E2C) : Colors.grey.shade300,
                ),
                errorWidget: (context, url, error) => _buildFallbackInitial(initial, isDark),
              )
            : _buildFallbackInitial(initial, isDark),
      ),
    );
  }

  Widget _buildFallbackInitial(String initial, bool isDark) {
    if (initial.isNotEmpty) {
      return Container(
        color: (widget.dominantColor ?? luxuryGold).withValues(alpha: isDark ? 0.35 : 0.2),
        child: Center(
          child: Text(
            initial,
            style: GoogleFonts.outfit(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
        ),
      );
    }
    return Container(
      color: isDark ? const Color(0xFF1E1E2C) : Colors.grey.shade200,
      child: Icon(
        Icons.person_rounded,
        size: 13,
        color: isDark ? Colors.white60 : Colors.black54,
      ),
    );
  }
}

