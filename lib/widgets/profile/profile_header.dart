import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'dart:ui' as ui;
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:share_plus/share_plus.dart';

import '../user_badge_widget.dart';
import '../../screens/follow_list_screen.dart';
import '../../screens/edit_profile_screen.dart';
import '../../screens/settings_screen.dart';
import '../../screens/admin_screen.dart';
import '../../services/firestore_helper.dart';
import '../../screens/chat/channels/channel_chat_screen.dart';
import '../common/full_screen_image_viewer.dart';
import 'reader_level_badge.dart';
import '../../utils/category_helper.dart';

class ProfileHeader extends StatefulWidget {
  final Map<String, dynamic> userData;
  final String currentUserId;
  final bool isDark;
  final VoidCallback toggleTheme;
  final VoidCallback onLogout;
  final VoidCallback onSync;
  final Color rankColor;
  final List<dynamic> badges;
  final VoidCallback? onTapStories;
  final VoidCallback? onTapReads;

  const ProfileHeader({
    super.key,
    required this.userData,
    required this.currentUserId,
    required this.isDark,
    required this.toggleTheme,
    required this.onLogout,
    required this.onSync,
    required this.rankColor,
    this.badges = const [],
    this.onTapStories,
    this.onTapReads,
  });

  @override
  State<ProfileHeader> createState() => _ProfileHeaderState();
}

class _ProfileHeaderState extends State<ProfileHeader> {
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
    final scaffoldBgColor = Theme.of(context).scaffoldBackgroundColor;
    final stats = widget.userData['stats'] as Map<String, dynamic>? ?? {};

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

    final bool isAdmin = widget.userData['role'] == 'admin';
    final int userXp = (widget.userData['xp'] as num?)?.toInt() ?? 0;

    final String displayName = (widget.userData['name'] != null &&
            widget.userData['name'].toString().trim().isNotEmpty &&
            widget.userData['name'].toString().toLowerCase() != 'user')
        ? widget.userData['name']
        : (widget.userData['username'] != null &&
                widget.userData['username'].toString().trim().isNotEmpty &&
                widget.userData['username'] != '@new_user')
            ? widget.userData['username'].toString().replaceAll('@', '')
            : l10n.user;

    final String rawBio = (widget.userData['bio'] ?? l10n.henuzBirBiyografiEklenmemis).toString().trim();
    final bool isLongBio = rawBio.length > 110;

    return SliverToBoxAdapter(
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
                          color: widget.isDark
                              ? const Color(0xFF13131F)
                              : Colors.grey.shade300,
                        ),
                        errorWidget: (context, url, error) =>
                            _buildDefaultBannerGradient(widget.isDark),
                      )
                    else
                      _buildDefaultBannerGradient(widget.isDark),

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

              // Glassy Action Buttons (Top Right)
              Positioned(
                top: MediaQuery.of(context).padding.top + 6,
                right: 12,
                child: Row(
                  children: [
                    _buildGlassAction(
                      Icons.share_rounded,
                      () => _shareProfile(context, widget.userData),
                      tooltip: l10n.share,
                    ),
                    _buildGlassAction(
                      widget.isDark
                          ? Icons.light_mode_rounded
                          : Icons.dark_mode_rounded,
                      widget.toggleTheme,
                    ),
                    if (isAdmin)
                      _buildGlassAction(
                        Icons.admin_panel_settings_rounded,
                        () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (c) => const AdminScreen())),
                        color: Colors.orange,
                      ),
                    _buildGlassAction(
                      Icons.settings_rounded,
                      () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (c) => const SettingsScreen())),
                    ),
                    _buildGlassAction(
                      Icons.logout_rounded,
                      widget.onLogout,
                      color: Colors.redAccent,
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
                            'profile_pic_${widget.currentUserId}');
                      }
                    },
                    child: Hero(
                      tag: 'profile_pic_${widget.currentUserId}',
                      child: ReaderLevelBadge(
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
                                    color: widget.isDark
                                        ? const Color(0xFF13131F)
                                        : Colors.grey.shade300,
                                  ),
                                  errorWidget: (c, u, e) =>
                                      _buildAvatarFallback(displayName, 68),
                                )
                              : _buildAvatarFallback(displayName, 68),
                        ),
                      ),
                    ),
                  ),
                ),

                // Action Buttons on Right
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    children: [
                      _buildHeaderAction(
                        context,
                        Icons.edit_outlined,
                        l10n.editProfile,
                        () => _openEditProfile(context, widget.userData),
                        isPrimary: true,
                      ),
                      const SizedBox(width: 8),
                      _buildHeaderAction(
                        context,
                        Icons.sync_rounded,
                        "",
                        widget.onSync,
                        isIconOnly: true,
                      ),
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
                            color: widget.isDark
                                ? Colors.white
                                : Colors.black87,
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
                        widget.userData['username'] ?? "",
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

                  // Bio (clean 1-2 lines)
                  if (rawBio.isNotEmpty &&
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
                          color: widget.isDark
                              ? Colors.white.withValues(alpha: 0.85)
                              : Colors.black87,
                        ),
                      ),
                    ),
                  ],

                  // Single Horizontal Scrollable Rail for Genres, Channel, Socials
                  const SizedBox(height: 8),
                  _buildUnifiedHorizontalRail(
                      context, widget.userData, widget.isDark, l10n),

                  const SizedBox(height: 10),

                  // Compact Stats Bar (44px)
                  _buildCompactStatsBar(context, l10n, stats),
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
          .where('ownerId', isEqualTo: widget.currentUserId)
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
                ownerId: widget.currentUserId,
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

  Widget _buildCompactStatsBar(
      BuildContext context, AppLocalizations l10n, Map<String, dynamic> stats) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      decoration: BoxDecoration(
        color: widget.isDark
            ? Colors.white.withValues(alpha: 0.04)
            : Colors.black.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: widget.isDark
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
                  userId: widget.currentUserId,
                  isFollowers: true,
                ),
              ),
            ),
          ),
          _buildCompactDivider(widget.isDark),
          _buildCompactStat(
            context,
            l10n.following,
            stats['following'] ?? 0,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (c) => FollowListScreen(
                  userId: widget.currentUserId,
                  isFollowers: false,
                ),
              ),
            ),
          ),
          _buildCompactDivider(widget.isDark),
          _buildCompactStat(
            context,
            l10n.works,
            stats['works'] ?? 0,
            widget.onTapStories,
          ),
          _buildCompactDivider(widget.isDark),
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

  Widget _buildGlassAction(IconData icon, VoidCallback onTap,
      {Color color = Colors.white, String? tooltip}) {
    return Container(
      margin: const EdgeInsets.only(left: 6),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            color: Colors.black.withValues(alpha: 0.28),
            child: IconButton(
              icon: Icon(icon, color: color, size: 18),
              tooltip: tooltip,
              onPressed: onTap,
              padding: const EdgeInsets.all(8),
              constraints: const BoxConstraints(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderAction(
      BuildContext context, IconData icon, String label, VoidCallback onTap,
      {bool isPrimary = false, bool isIconOnly = false}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: isPrimary
            ? Colors.orange
            : (isDark
                ? Colors.white.withValues(alpha: 0.08)
                : Colors.black.withValues(alpha: 0.05)),
        foregroundColor: isPrimary
            ? Colors.white
            : (isDark ? Colors.white : Colors.black87),
        elevation: isPrimary ? 2 : 0,
        padding: EdgeInsets.symmetric(
            horizontal: isIconOnly ? 10 : 14, vertical: 8),
        minimumSize: Size(isIconOnly ? 36 : 0, 36),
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
      child: isIconOnly
          ? Icon(icon, size: 16)
          : Row(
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

  void _openEditProfile(
      BuildContext context, Map<String, dynamic> userData) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditProfileScreen(
          currentName: userData['name'] ?? "",
          currentBio: userData['bio'] ?? "",
          currentTitle: userData['username'] ?? "",
          currentGenres:
              (userData['genres'] as List<dynamic>?)?.cast<String>() ?? [],
          currentLocation: userData['location'] ?? "",
          currentBirthDate: userData['birthDate'] ?? "",
          currentWritingStyle: userData['writingStyle'] ?? "",
          currentInstagram: userData['instagram'] ?? "",
          currentTwitter: userData['twitter'] ?? "",
          currentTiktok: userData['tiktok'] ?? "",
          currentCustomUrl: userData['customUrl'] ?? "",
          currentCustomUrlTitle: userData['customUrlTitle'] ?? "",
          currentChannelDisplayName: userData['channelDisplayName'],
          currentProfilePicUrl: userData['profilePic'] ?? "",
          currentCoverPicUrl:
              userData['bannerUrl'] ?? userData['coverPic'] ?? "",
          usernameLastChangedAt: userData['usernameLastChangedAt'] is Timestamp
              ? (userData['usernameLastChangedAt'] as Timestamp).toDate()
              : null,
          reservedUsername: userData['reservedUsername'],
        ),
      ),
    );
    if (result == null) return;

    Map<String, dynamic> updates = {
      'name': result['name'],
      'keywords': FirestoreHelper.generateKeywords(result['name']),
      'bio': result['bio'],
      'username': result['title'],
      'genres': result['genres'],
      'location': result['location'],
      'writingStyle': result['writingStyle'],
      'instagram': result['instagram'],
      'twitter': result['twitter'],
      'tiktok': result['tiktok'],
      'customUrl': result['customUrl'],
      'customUrlTitle': result['customUrlTitle'],
      'channelDisplayName': result['channelDisplayName'],
    };

    if (result['newProfileImage'] != null) {
      updates['profilePic'] = result['newProfileImage'];
    }
    if (result['newCoverImage'] != null) {
      updates['bannerUrl'] = result['newCoverImage'];
      updates['coverPic'] = result['newCoverImage'];
    }
    if (result['usernameLastChangedAt'] != null) {
      updates['usernameLastChangedAt'] = result['usernameLastChangedAt'];
    }
    if (result.containsKey('reservedUsername')) {
      updates['reservedUsername'] = result['reservedUsername'];
    }

    final userRef = FirebaseFirestore.instance
        .collection('users')
        .doc(widget.currentUserId);
    await userRef.update(updates);
    if (result['birthDate'] != null) {
      await userRef.collection('private').doc('account').set({
        'birthDate': result['birthDate'],
      }, SetOptions(merge: true));
    }
  }
}
