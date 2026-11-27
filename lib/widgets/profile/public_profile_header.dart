import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:ui' as ui;
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:share_plus/share_plus.dart';

import '../user_badge_widget.dart';
import '../../screens/follow_list_screen.dart';
import '../../screens/chat/chat_detail_screen.dart';
import '../../services/chat_service.dart';
import '../../screens/chat/channels/channel_chat_screen.dart';
import '../common/full_screen_image_viewer.dart';
import 'reader_level_badge.dart';
import '../../utils/category_helper.dart';

class PublicProfileHeader extends StatefulWidget {
  final Map<String, dynamic> userData;
  final String userId;
  final String currentUserId;
  final bool isFollowing;
  final VoidCallback onToggleFollow;
  final Color rankColor;
  final VoidCallback onReport;
  final VoidCallback onBlock;
  final VoidCallback? onSync;
  final List<dynamic> badges;
  final bool isWriterSubscribable;
  final bool isSubscribed;
  final VoidCallback? onSubscribe;
  final VoidCallback? onTapStories;
  final VoidCallback? onTapReads;

  const PublicProfileHeader({
    super.key,
    required this.userData,
    required this.userId,
    required this.currentUserId,
    required this.isFollowing,
    required this.onToggleFollow,
    required this.rankColor,
    required this.onReport,
    required this.onBlock,
    this.onSync,
    this.badges = const [],
    this.isWriterSubscribable = false,
    this.isSubscribed = false,
    this.onSubscribe,
    this.onTapStories,
    this.onTapReads,
  });

  @override
  State<PublicProfileHeader> createState() => _PublicProfileHeaderState();
}

class _PublicProfileHeaderState extends State<PublicProfileHeader> {
  bool _isBioExpanded = false;

  void _shareProfile(BuildContext context, Map<String, dynamic> userData) {
    final l10n = AppLocalizations.of(context)!;
    final username = userData['username'] ?? '';
    final name = userData['name'] ?? 'Codex';
    final cleanUsername = username.toString().replaceAll('@', '').trim();
    final shareUrl = "https://codex.app/user/$cleanUsername";
    SharePlus.instance.share(
      ShareParams(text: l10n.shareProfileMessage(name, cleanUsername, shareUrl)),
    );
  }

  Widget _buildDefaultBannerGradient(bool isDark) {
    return Container(
      width: double.infinity,
      height: 140,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? const [Color(0xFF1E1B4B), Color(0xFF311042), Color(0xFF0F172A)]
              : const [Color(0xFFFFE29F), Color(0xFFFFA99F), Color(0xFFFF719A)],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -20,
            right: -20,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: isDark ? 0.05 : 0.2),
              ),
            ),
          ),
          Positioned(
            bottom: -30,
            left: -20,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: isDark ? 0.03 : 0.15),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scaffoldBgColor = Theme.of(context).scaffoldBackgroundColor;
    final stats = widget.userData['stats'] as Map<String, dynamic>? ?? {};

    final rawName = (widget.userData['name'] ?? widget.userData['displayName'] ?? widget.userData['fullName'] ?? '').toString().trim();
    final rawUsername = (widget.userData['username'] ?? '').toString().trim();
    final rawEmail = (widget.userData['email'] ?? '').toString().trim();

    bool isValidName(String n) {
      if (n.isEmpty) return false;
      final lower = n.toLowerCase();
      if (lower.startsWith('user_')) return false;
      return lower != 'user' && lower != 'users' &&
             lower != 'anonim' && lower != 'anonymous' &&
             lower != 'null' && lower != 'bir kullanıcı' &&
             lower != 'okur';
    }

    final String displayName = isValidName(rawName)
        ? rawName
        : (rawUsername.isNotEmpty && rawUsername != '@new_user' && rawUsername != '@okur' && !rawUsername.contains('user_'))
            ? rawUsername.replaceAll('@', '')
            : (rawEmail.isNotEmpty && rawEmail.contains('@'))
                ? rawEmail.split('@')[0]
                : l10n.author;

    final String displayUsername = (rawUsername.isNotEmpty && rawUsername != '@new_user' && !rawUsername.contains('user_'))
        ? (rawUsername.startsWith('@') ? rawUsername : '@$rawUsername')
        : (rawEmail.isNotEmpty && rawEmail.contains('@'))
            ? '@${rawEmail.split('@')[0]}'
            : '@${displayName.toLowerCase().replaceAll(' ', '_')}';

    final String profilePic = (widget.userData['profilePic'] ??
            widget.userData['photoURL'] ??
            widget.userData['photoUrl'] ??
            widget.userData['profileImageUrl'] ??
            widget.userData['avatarUrl'] ??
            widget.userData['avatar'] ??
            "")
        .toString()
        .trim();

    final String rawBanner = (widget.userData['bannerUrl'] ??
            widget.userData['coverPic'] ??
            "")
        .toString()
        .trim();
    final bool hasBanner = rawBanner.isNotEmpty &&
        (rawBanner.startsWith('http://') || rawBanner.startsWith('https://'));

    final bool isOfficial = widget.userId == "codex_library_official";
    final int userXp = (widget.userData['xp'] as num?)?.toInt() ?? 0;

    final String rawBio = (widget.userData['bio'] ?? l10n.henuzBirBiyografiEklenmemis).toString().trim();
    final bool isLongBio = rawBio.length > 110;    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Sleek Cinematic Banner (140px)
          Stack(
            clipBehavior: Clip.none,
            children: [
              SizedBox(
                height: 140,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (hasBanner)
                      CachedNetworkImage(
                        imageUrl: rawBanner,
                        fit: BoxFit.cover,
                        memCacheHeight: 400,
                        placeholder: (context, url) => Container(
                          color: isDark
                              ? const Color(0xFF13131F)
                              : Colors.grey.shade300,
                        ),
                        errorWidget: (context, url, error) =>
                            _buildDefaultBannerGradient(isDark),
                      )
                    else
                      _buildDefaultBannerGradient(isDark),

                    // Gradient overlay to smoothly blend banner into scaffold
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            scaffoldBgColor.withValues(alpha: 0.15),
                            scaffoldBgColor.withValues(alpha: 0.7),
                            scaffoldBgColor,
                          ],
                          stops: const [0.0, 0.45, 0.85, 1.0],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Header Action Buttons (Glassy: Back, Share, More)
              Positioned(
                top: MediaQuery.of(context).padding.top + 6,
                left: 12,
                right: 12,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildGlassRoundButton(
                      Icons.arrow_back_ios_new_rounded,
                      () => Navigator.pop(context),
                    ),
                    Row(
                      children: [
                        _buildGlassRoundButton(
                          Icons.share_rounded,
                          () => _shareProfile(context, widget.userData),
                        ),
                        if (widget.currentUserId != widget.userId &&
                            widget.currentUserId.isNotEmpty) ...[
                          const SizedBox(width: 6),
                          _buildGlassRoundButton(
                            Icons.more_vert_rounded,
                            () => _showMoreMenu(context, l10n),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          // 2. Avatar & Action Buttons Row (Overlapping banner)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Avatar with ReaderLevelBadge (Zero Overflow)
                Transform.translate(
                  offset: const Offset(0, -32),
                  child: GestureDetector(
                    onTap: () {
                      if (profilePic.isNotEmpty) {
                        FullScreenImageViewer.show(context, profilePic,
                            'profile_pic_${widget.userId}');
                      }
                    },
                    child: Hero(
                      tag: 'profile_pic_${widget.userId}',
                      child: isOfficial
                          ? Container(
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.black.withValues(alpha: 0.65),
                                border: Border.all(
                                  color: Colors.orange.withValues(alpha: 0.8),
                                  width: 2,
                                ),
                              ),
                              child: ClipOval(
                                child: Image.asset(
                                  "assets/images/logo1.png",
                                  width: 68,
                                  height: 68,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            )
                          : ReaderLevelBadge(
                              xp: userXp,
                              size: 72,
                              showLabel: false,
                              child: ClipOval(
                                child: profilePic.isNotEmpty
                                    ? CachedNetworkImage(
                                        imageUrl: profilePic,
                                        fit: BoxFit.cover,
                                        width: 68,
                                        height: 68,
                                        placeholder: (c, u) => Container(
                                          width: 68,
                                          height: 68,
                                          color: isDark
                                              ? const Color(0xFF13131F)
                                              : Colors.grey.shade300,
                                        ),
                                        errorWidget: (c, u, e) =>
                                            _buildAvatarFallback(
                                                displayName, 68),
                                      )
                                    : _buildAvatarFallback(displayName, 68),
                              ),
                            ),
                    ),
                  ),
                ),

                // Action Buttons on Right (Follow, Message, Subscribe)
                if (widget.currentUserId.isNotEmpty &&
                    widget.currentUserId != widget.userId)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      children: [
                        _buildHeaderAction(
                          context,
                          widget.isFollowing
                              ? Icons.check
                              : Icons.person_add_rounded,
                          widget.isFollowing ? l10n.following : l10n.follow,
                          widget.onToggleFollow,
                          isPrimary: !widget.isFollowing,
                        ),
                        const SizedBox(width: 8),
                        if (!isOfficial)
                          _buildHeaderAction(
                            context,
                            Icons.message_rounded,
                            l10n.message,
                            () => _openChat(context, widget.userData),
                          ),
                        if (widget.isWriterSubscribable &&
                            widget.onSubscribe != null &&
                            widget.currentUserId.isNotEmpty) ...[
                          const SizedBox(width: 8),
                          _buildHeaderAction(
                            context,
                            widget.isSubscribed
                                ? Icons.workspace_premium
                                : Icons.workspace_premium_outlined,
                            widget.isSubscribed
                                ? l10n.subscribed
                                : l10n.subscribe,
                            widget.onSubscribe!,
                            isPrimary: !widget.isSubscribed,
                            customColor: Colors.amber.shade700,
                          ),
                        ],
                      ],
                    ),
                  ),
              ],
            ),
          ),

          // 3. User Identity, Bio, Horizontal Rail, and Compact Stats Bar
          Transform.translate(
            offset: const Offset(0, -22),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name + Badges
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          displayName,
                          style: GoogleFonts.outfit(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                      const SizedBox(width: 6),
                      UserBadgeWidget(
                          userData: widget.userData, iconSize: 20),
                    ],
                  ),
                  const SizedBox(height: 2),

                  // Username + Location + BirthDate inline
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 6,
                    children: [
                      Text(
                        displayUsername,
                        style: GoogleFonts.outfit(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey,
                        ),
                      ),
                      if (widget.userData['location']?.toString().isNotEmpty ==
                          true) ...[
                        const Text("•",
                            style:
                                TextStyle(color: Colors.grey, fontSize: 12)),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.location_on_outlined,
                                size: 12, color: Colors.grey),
                            const SizedBox(width: 2),
                            Text(
                              widget.userData['location'].toString(),
                              style: GoogleFonts.outfit(
                                  fontSize: 12, color: Colors.grey),
                            ),
                          ],
                        ),
                      ],
                      if (widget.userData['birthDate']
                              ?.toString()
                              .isNotEmpty ==
                          true) ...[
                        const Text("•",
                            style:
                                TextStyle(color: Colors.grey, fontSize: 12)),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.cake_outlined,
                                size: 12, color: Colors.grey),
                            const SizedBox(width: 2),
                            Text(
                              _formatBirthDate(
                                  widget.userData['birthDate'].toString()),
                              style: GoogleFonts.outfit(
                                  fontSize: 12, color: Colors.grey),
                            ),
                          ],
                        ),
                      ],
                      if (widget.userData['writingStyle']
                              ?.toString()
                              .isNotEmpty ==
                          true) ...[
                        const Text("•",
                            style:
                                TextStyle(color: Colors.grey, fontSize: 12)),
                        Text(
                          widget.userData['writingStyle'].toString(),
                          style: GoogleFonts.outfit(
                              fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ],
                  ),

                  // Bio (clean 1-2 lines, hidden for official account)
                  if (!isOfficial &&
                      rawBio.isNotEmpty &&
                      rawBio != l10n.henuzBirBiyografiEklenmemis) ...[
                    const SizedBox(height: 6),
                    GestureDetector(
                      onTap: isLongBio
                          ? () => setState(
                              () => _isBioExpanded = !_isBioExpanded)
                          : null,
                      child: Text(
                        rawBio,
                        maxLines: _isBioExpanded ? null : 2,
                        overflow: _isBioExpanded
                            ? TextOverflow.visible
                            : TextOverflow.ellipsis,
                        style: GoogleFonts.outfit(
                          fontSize: 13,
                          height: 1.4,
                          color: isDark
                              ? Colors.white.withValues(alpha: 0.85)
                              : Colors.black87,
                        ),
                      ),
                    ),
                  ],

                  // Single Horizontal Scrollable Rail for Genres, Channel, Socials
                  const SizedBox(height: 8),
                  _buildUnifiedHorizontalRail(
                      context, widget.userData, isDark, l10n),

                  const SizedBox(height: 10),

                  // Compact Stats Bar (44px)
                  _buildCompactStatsBar(context, l10n, stats, isDark, isOfficial),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatarFallback(String name, double size) {
    final clean = name.trim();
    final initial = clean.isNotEmpty ? clean[0].toUpperCase() : 'C';
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [Color(0xFFFF8C00), Color(0xFFE65100)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Text(
          initial,
          style: GoogleFonts.outfit(
            fontSize: size * 0.45,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildUnifiedHorizontalRail(
      BuildContext context, Map<String, dynamic> userData, bool isDark, AppLocalizations l10n) {
    final List<dynamic> rawGenres =
        (userData['genres'] as List<dynamic>?) ?? [];
    
    final List<Widget> items = [];

    // 1. Genres
    for (var genre in rawGenres.take(4)) {
      final translated = CategoryHelper.getTranslatedCategory(context, genre.toString());
      items.add(
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
          decoration: BoxDecoration(
            color: isDark
                ? Colors.white.withValues(alpha: 0.06)
                : Colors.black.withValues(alpha: 0.04),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.1)
                  : Colors.black.withValues(alpha: 0.08),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.auto_awesome,
                  size: 11, color: Colors.orange.withValues(alpha: 0.9)),
              const SizedBox(width: 4),
              Text(
                translated,
                style: GoogleFonts.outfit(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.85)
                      : Colors.black87,
                ),
              ),
            ],
          ),
        ),
      );
    }

    // 2. Channel Link
    items.add(_buildChannelRailItem(context, isDark, l10n));

    // 3. Socials
    if (userData['instagram']?.toString().isNotEmpty == true) {
      items.add(_buildSocialRailItem(
        FontAwesomeIcons.instagram,
        "Instagram",
        Colors.orange,
        () => _launchURL("https://instagram.com/${userData['instagram']}"),
        isDark,
      ));
    }
    if (userData['twitter']?.toString().isNotEmpty == true) {
      items.add(_buildSocialRailItem(
        FontAwesomeIcons.xTwitter,
        "X",
        isDark ? Colors.white : Colors.black,
        () => _launchURL("https://twitter.com/${userData['twitter']}"),
        isDark,
      ));
    }
    if (userData['tiktok']?.toString().isNotEmpty == true) {
      items.add(_buildSocialRailItem(
        FontAwesomeIcons.tiktok,
        "TikTok",
        isDark ? Colors.white : Colors.black,
        () => _launchURL("https://tiktok.com/@${userData['tiktok']}"),
        isDark,
      ));
    }
    if (userData['customUrl']?.toString().isNotEmpty == true) {
      items.add(_buildSocialRailItem(
        Icons.link_rounded,
        userData['customUrlTitle']?.toString().isNotEmpty == true
            ? userData['customUrlTitle'].toString()
            : "Link",
        Colors.blue,
        () => _launchURL(userData['customUrl'].toString()),
        isDark,
      ));
    }

    if (items.isEmpty) return const SizedBox.shrink();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: items
            .map((w) => Padding(
                padding: const EdgeInsets.only(right: 6),
                child: w))
            .toList(),
      ),
    );
  }

  Widget _buildChannelRailItem(
      BuildContext context, bool isDark, AppLocalizations l10n) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('channels')
          .where('ownerId', isEqualTo: widget.userId)
          .limit(1)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const SizedBox.shrink();
        }

        final channelDoc = snapshot.data!.docs.first;
        final channelData = channelDoc.data() as Map<String, dynamic>;
        final int memberCount = channelData['membersCount'] ??
            (channelData['members'] as List?)?.length ??
            1;

        final String channelLabel = (widget.userData['channelDisplayName'] != null &&
                widget.userData['channelDisplayName'].toString().trim().isNotEmpty)
            ? widget.userData['channelDisplayName'].toString()
            : l10n.channelTitle;

        return InkWell(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ChannelChatScreen(
                channelId: channelDoc.id,
                channelName: channelData['name'] ?? "",
                channelImage: channelData['imageUrl'] ?? "",
                ownerId: widget.userId,
              ),
            ),
          ),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.orange.withValues(alpha: isDark ? 0.12 : 0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.orange.withValues(alpha: 0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.chat_bubble_outline_rounded,
                    size: 11, color: Colors.orange.withValues(alpha: 0.95)),
                const SizedBox(width: 4),
                Text(
                  "$channelLabel • $memberCount",
                  style: GoogleFonts.outfit(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Colors.orange.withValues(alpha: 0.95),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSocialRailItem(IconData icon, String label, Color color,
      VoidCallback onTap, bool isDark) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: isDark
              ? Colors.white.withValues(alpha: 0.05)
              : Colors.black.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDark
                ? Colors.white.withValues(alpha: 0.08)
                : Colors.black.withValues(alpha: 0.05),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 12, color: color),
            const SizedBox(width: 4),
            Text(
              label,
              style: GoogleFonts.outfit(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: isDark
                    ? Colors.white.withValues(alpha: 0.8)
                    : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompactStatsBar(BuildContext context, AppLocalizations l10n,
      Map<String, dynamic> stats, bool isDark, bool isOfficial) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.04)
            : Colors.black.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : Colors.black.withValues(alpha: 0.05),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildCompactStat(
            context,
            l10n.followers,
            widget.userData['followerCount'] ?? 0,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (c) => FollowListScreen(
                  userId: widget.userId,
                  isFollowers: true,
                ),
              ),
            ),
          ),
          if (!isOfficial) ...[
            _buildCompactDivider(isDark),
            _buildCompactStat(
              context,
              l10n.following,
              stats['following'] ?? 0,
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (c) => FollowListScreen(
                    userId: widget.userId,
                    isFollowers: false,
                  ),
                ),
              ),
            ),
          ],
          _buildCompactDivider(isDark),
          _buildCompactStat(
            context,
            l10n.works,
            stats['works'] ?? 0,
            widget.onTapStories,
          ),
          _buildCompactDivider(isDark),
          _buildCompactStat(
            context,
            l10n.metricReads,
            stats['views'] ?? 0,
            widget.onTapReads,
          ),
        ],
      ),
    );
  }

  Widget _buildCompactStat(
      BuildContext context, String label, int value, VoidCallback? onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _formatNumber(value),
              style: GoogleFonts.outfit(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label.toUpperCase(),
              style: GoogleFonts.outfit(
                fontSize: 9,
                color: Colors.grey,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompactDivider(bool isDark) {
    return Container(
      height: 20,
      width: 1,
      color: isDark ? Colors.white12 : Colors.black12,
    );
  }

  Widget _buildGlassRoundButton(IconData icon, VoidCallback onTap) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          color: Colors.black.withValues(alpha: 0.28),
          child: IconButton(
            icon: Icon(icon, color: Colors.white, size: 18),
            onPressed: onTap,
            padding: const EdgeInsets.all(8),
            constraints: const BoxConstraints(),
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderAction(
      BuildContext context, IconData icon, String label, VoidCallback onTap,
      {bool isPrimary = false, Color? customColor}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = customColor ?? Colors.orange;

    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: isPrimary
            ? primaryColor
            : (isDark
                ? Colors.white.withValues(alpha: 0.08)
                : Colors.black.withValues(alpha: 0.05)),
        foregroundColor: isPrimary
            ? Colors.white
            : (isDark ? Colors.white : Colors.black87),
        elevation: isPrimary ? 2 : 0,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        minimumSize: const Size(0, 36),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: isPrimary
              ? BorderSide.none
              : BorderSide(
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.12)
                      : Colors.black.withValues(alpha: 0.08)),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14),
          const SizedBox(width: 5),
          Text(
            label,
            style: GoogleFonts.outfit(
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  void _showMoreMenu(BuildContext context, AppLocalizations l10n) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (c) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.report_problem, color: Colors.orange),
              title: Text(l10n.reportUser),
              onTap: () {
                Navigator.pop(c);
                widget.onReport();
              },
            ),
            ListTile(
              leading: const Icon(Icons.block, color: Colors.red),
              title: Text(l10n.blockUser),
              onTap: () {
                Navigator.pop(c);
                widget.onBlock();
              },
            ),
            if (widget.onSync != null)
              ListTile(
                leading: const Icon(Icons.sync, color: Colors.blue),
                title: Text(l10n.syncStats),
                onTap: () {
                  Navigator.pop(c);
                  widget.onSync!();
                },
              ),
          ],
        ),
      ),
    );
  }

  void _openChat(BuildContext context, Map<String, dynamic> userData) {
    final l10n = AppLocalizations.of(context)!;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (c) => ChatDetailScreen(
          chatId: ChatService().getChatId(widget.currentUserId, widget.userId),
          otherUserId: widget.userId,
          otherUserName: userData['name'] ?? l10n.user,
          otherUserImg: userData['profilePic'],
        ),
      ),
    );
  }

  Future<void> _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  String _formatBirthDate(String rawDate) {
    if (!rawDate.contains('T')) return rawDate;
    try {
      final dt = DateTime.tryParse(rawDate);
      if (dt != null) {
        return "${dt.day.toString().padLeft(2, '0')}/${dt.month.toString().padLeft(2, '0')}/${dt.year}";
      }
    } catch (_) {}
    return rawDate;
  }

  String _formatNumber(int num) {
    if (num < 0) return '0';
    if (num >= 1000000) return '${(num / 1000000).toStringAsFixed(1)}M';
    if (num >= 1000) return '${(num / 1000).toStringAsFixed(1)}K';
    return num.toString();
  }
}
