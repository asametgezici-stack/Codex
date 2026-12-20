import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:share_plus/share_plus.dart';

import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../user_badge_widget.dart';
import '../../screens/follow_list_screen.dart';
import '../../screens/edit_profile_screen.dart';
import '../../screens/settings_screen.dart';
import '../../screens/admin_screen.dart';
import '../../services/firestore_helper.dart';
import '../../services/username_service.dart';
import '../../screens/chat/channels/channel_chat_screen.dart';
import '../common/full_screen_image_viewer.dart';
import 'reader_level_badge.dart';
import '../../utils/category_helper.dart';
import '../../utils/badge_helper.dart';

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
    final shareId = widget.currentUserId.isNotEmpty
        ? widget.currentUserId
        : cleanUsername;
    final shareUrl = "https://codexstories.com/user/$shareId";
    SharePlus.instance.share(
      ShareParams(text: l10n.shareProfileMessage(name, cleanUsername, shareUrl)),
    );
  }

  Widget _buildDefaultBannerGradient(FolioTokens t) {
    return Container(
      width: double.infinity,
      height: 146,
      color: t.contrastBlock,
      child: Stack(
        children: [
          Positioned(
            top: -18,
            right: -12,
            child: Container(
              width: 112,
              height: 112,
              decoration: BoxDecoration(
                color: t.signalCoral.withValues(alpha: 0.22),
                borderRadius: BorderRadius.circular(28),
              ),
            ),
          ),
          Positioned(
            bottom: -24,
            left: 16,
            child: Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: t.petrolTeal.withValues(alpha: 0.45),
                  width: 2,
                ),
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
    final t = context.folio;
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
    final int userXp = BadgeHelper.resolveXp(widget.userData, stats);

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
          Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 146,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (hasBanner)
                      CachedNetworkImage(
                        imageUrl: rawBanner,
                        fit: BoxFit.cover,
                        memCacheHeight: 400,
                        placeholder: (context, url) =>
                            Container(color: t.contrastBlock),
                        errorWidget: (context, url, error) =>
                            _buildDefaultBannerGradient(t),
                      )
                    else
                      _buildDefaultBannerGradient(t),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            t.bgCanvas.withValues(alpha: 0.25),
                            t.bgCanvas,
                          ],
                          stops: const [0.0, 0.55, 1.0],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: MediaQuery.of(context).padding.top + 8,
                right: 14,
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
                        color: t.signalCoral,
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
                      color: t.statusDanger,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 112, 16, 0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    GestureDetector(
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
                          size: 74,
                          showLabel: false,
                          child: ClipOval(
                            child: profilePic.isNotEmpty
                                ? CachedNetworkImage(
                                    imageUrl: profilePic,
                                    fit: BoxFit.cover,
                                    width: 70,
                                    height: 70,
                                    placeholder: (c, u) => Container(
                                      width: 70,
                                      height: 70,
                                      color: t.surfaceElevated,
                                    ),
                                    errorWidget: (c, u, e) =>
                                        _buildAvatarFallback(t, displayName, 70),
                                  )
                                : _buildAvatarFallback(t, displayName, 70),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 42, bottom: 2),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            _buildHeaderAction(
                              context,
                              Icons.edit_outlined,
                              folioUpper(context, l10n.edit),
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
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        displayName,
                        style: FolioTypography.display(
                          color: t.inkPrimary,
                          fontSize: 21,
                          letterSpacing: -0.4,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    const SizedBox(width: 6),
                    UserBadgeWidget(userData: widget.userData, iconSize: 19),
                  ],
                ),
                if (widget.userData['isFoundingAuthor'] == true) ...[
                  const SizedBox(height: 6),
                  _buildFoundingAuthorSealPill(l10n),
                ],
                  const SizedBox(height: 3),

                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      Text(
                        widget.userData['username'] ?? "",
                        style: FolioTypography.mono(
                          color: t.inkSecondary,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (widget.userData['location']?.toString().isNotEmpty == true) ...[
                        Text("•", style: TextStyle(color: t.inkMuted, fontSize: 12)),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.location_on_outlined, size: 12, color: t.inkMuted),
                            const SizedBox(width: 2),
                            Text(
                              widget.userData['location'].toString(),
                              style: FolioTypography.mono(color: t.inkMuted, fontSize: 11.5),
                            ),
                          ],
                        ),
                      ],
                      if (widget.userData['birthDate']?.toString().isNotEmpty == true) ...[
                        Text("•", style: TextStyle(color: t.inkMuted, fontSize: 12)),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.cake_outlined, size: 12, color: t.inkMuted),
                            const SizedBox(width: 2),
                            Text(
                              _formatBirthDate(widget.userData['birthDate'].toString()),
                              style: FolioTypography.mono(color: t.inkMuted, fontSize: 11.5),
                            ),
                          ],
                        ),
                      ],
                      if (widget.userData['writingStyle']?.toString().isNotEmpty == true) ...[
                        Text("•", style: TextStyle(color: t.inkMuted, fontSize: 12)),
                        Text(
                          widget.userData['writingStyle'].toString(),
                          style: FolioTypography.mono(color: t.inkMuted, fontSize: 11.5),
                        ),
                      ],
                    ],
                  ),

                  if (rawBio.isNotEmpty &&
                      rawBio != l10n.henuzBirBiyografiEklenmemis) ...[
                    const SizedBox(height: 8),
                    GestureDetector(
                      onTap: isLongBio
                          ? () => setState(() => _isBioExpanded = !_isBioExpanded)
                          : null,
                      child: Text(
                        rawBio,
                        maxLines: _isBioExpanded ? null : 2,
                        overflow: _isBioExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
                        style: FolioTypography.body(
                          color: t.inkPrimary,
                          fontSize: 13.5,
                          height: 1.45,
                        ),
                      ),
                    ),
                  ],

                  const SizedBox(height: 10),
                  _buildUnifiedHorizontalRail(
                      context, widget.userData, widget.isDark, l10n),

                  const SizedBox(height: 12),

                  _buildCompactStatsBar(context, l10n, stats),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildFoundingAuthorSealPill(AppLocalizations l10n) {
    final dynamic rawNum = widget.userData['foundingAuthorNumber'];
    final int? numVal = rawNum is num
        ? rawNum.toInt()
        : (rawNum is String ? int.tryParse(rawNum) : null);
    final String label = (numVal != null && numVal > 0)
        ? l10n.foundingAuthorBadgeNum('$numVal')
        : l10n.foundingAuthorBadge;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4.5),
      decoration: BoxDecoration(
        color: const Color(0xFF0E1017),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: const Color(0xFFF59E0B).withValues(alpha: 0.7),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.workspace_premium_rounded,
            size: 13.5,
            color: Color(0xFFF59E0B),
          ),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: FolioTypography.mono(
                color: const Color(0xFFFDE68A),
                fontSize: 10.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.35,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatarFallback(FolioTokens t, String name, double size) {
    final clean = name.trim();
    final initial = clean.isNotEmpty ? clean[0].toUpperCase() : 'C';
    return Container(
      width: size,
      height: size,
      color: t.contrastBlock,
      child: Center(
        child: Text(
          initial,
          style: FolioTypography.display(
            color: t.contrastInk,
            fontSize: size * 0.44,
          ),
        ),
      ),
    );
  }

  Widget _buildUnifiedHorizontalRail(
      BuildContext context, Map<String, dynamic> userData, bool isDark, AppLocalizations l10n) {
    final t = context.folio;
    final List<dynamic> rawGenres =
        (userData['genres'] as List<dynamic>?) ?? [];

    final List<Widget> items = [];

    for (var genre in rawGenres.take(4)) {
      final translated = CategoryHelper.getTranslatedCategory(context, genre.toString());
      items.add(
        FolioMonoBadge(
          label: translated,
          icon: Icons.auto_awesome_rounded,
          backgroundColor: t.surfaceCard,
          textColor: t.inkPrimary,
          borderColor: t.borderSubtle,
        ),
      );
    }

    items.add(_buildChannelRailItem(context, l10n));

    if (userData['instagram']?.toString().isNotEmpty == true) {
      items.add(_buildSocialRailItem(
        context,
        FontAwesomeIcons.instagram,
        "Instagram",
        t.signalCoral,
        () => _launchURL("https://instagram.com/${userData['instagram']}"),
      ));
    }
    if (userData['twitter']?.toString().isNotEmpty == true) {
      items.add(_buildSocialRailItem(
        context,
        FontAwesomeIcons.xTwitter,
        "X",
        t.inkPrimary,
        () => _launchURL("https://twitter.com/${userData['twitter']}"),
      ));
    }
    if (userData['tiktok']?.toString().isNotEmpty == true) {
      items.add(_buildSocialRailItem(
        context,
        FontAwesomeIcons.tiktok,
        "TikTok",
        t.inkPrimary,
        () => _launchURL("https://tiktok.com/@${userData['tiktok']}"),
      ));
    }
    if (userData['customUrl']?.toString().isNotEmpty == true) {
      items.add(_buildSocialRailItem(
        context,
        Icons.link_rounded,
        userData['customUrlTitle']?.toString().isNotEmpty == true
            ? userData['customUrlTitle'].toString()
            : "Link",
        t.petrolTeal,
        () => _launchURL(userData['customUrl'].toString()),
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
      BuildContext context, AppLocalizations l10n) {
    final t = context.folio;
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
          borderRadius: BorderRadius.circular(8),
          child: FolioMonoBadge(
            label: "$channelLabel • $memberCount",
            icon: Icons.chat_bubble_outline_rounded,
            backgroundColor: t.signalCoral.withValues(alpha: 0.12),
            textColor: t.signalCoral,
            borderColor: t.signalCoral.withValues(alpha: 0.35),
          ),
        );
      },
    );
  }

  Widget _buildSocialRailItem(
      BuildContext context, IconData icon, String label, Color color, VoidCallback onTap) {
    final t = context.folio;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 12, color: color),
            const SizedBox(width: 5),
            Text(
              label,
              style: FolioTypography.mono(
                color: t.inkPrimary,
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompactStatsBar(
      BuildContext context, AppLocalizations l10n, Map<String, dynamic> stats) {
    final t = context.folio;
    return FolioBentoCard(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
      borderRadius: FolioMetrics.midRadius,
      child: Row(
        children: [
          Expanded(
            child: _buildCompactStat(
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
          ),
          _buildCompactDivider(t),
          Expanded(
            child: _buildCompactStat(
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
          ),
          _buildCompactDivider(t),
          Expanded(
            child: _buildCompactStat(
              context,
              l10n.works,
              stats['works'] ?? 0,
              widget.onTapStories,
            ),
          ),
          _buildCompactDivider(t),
          Expanded(
            child: _buildCompactStat(
              context,
              l10n.metricReads,
              stats['views'] ?? 0,
              widget.onTapReads,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompactStat(
      BuildContext context, String label, int value, VoidCallback? onTap) {
    final t = context.folio;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _formatNumber(value),
              style: FolioTypography.display(
                color: t.inkPrimary,
                fontSize: 16.5,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label.toUpperCase(),
              style: FolioTypography.mono(
                color: t.inkMuted,
                fontSize: 9,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompactDivider(FolioTokens t) {
    return Container(
      height: 22,
      width: 1,
      color: t.borderSubtle,
    );
  }

  Widget _buildGlassAction(IconData icon, VoidCallback onTap,
      {Color color = Colors.white, String? tooltip}) {
    return Container(
      margin: const EdgeInsets.only(left: 6),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.56),
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
      ),
      child: IconButton(
        icon: Icon(icon, color: color, size: 17),
        tooltip: tooltip,
        onPressed: onTap,
        padding: const EdgeInsets.all(8),
        constraints: const BoxConstraints(),
      ),
    );
  }

  Widget _buildHeaderAction(
      BuildContext context, IconData icon, String label, VoidCallback onTap,
      {bool isPrimary = false, bool isIconOnly = false}) {
    final t = context.folio;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 32,
        padding: EdgeInsets.symmetric(horizontal: isIconOnly ? 9 : 11),
        decoration: BoxDecoration(
          color: isPrimary ? t.signalCoral : t.surfaceCard,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isPrimary ? t.contrastBlock : t.borderSubtle,
            width: FolioMetrics.hairline,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 13.5,
              color: isPrimary ? Colors.white : t.inkPrimary,
            ),
            if (!isIconOnly) ...[
              const SizedBox(width: 5),
              Text(
                label,
                style: FolioTypography.mono(
                  color: isPrimary ? Colors.white : t.inkPrimary,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ],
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

  void _openEditProfile(
      BuildContext context, Map<String, dynamic> userData) async {
    final userRef = FirebaseFirestore.instance
        .collection('users')
        .doc(widget.currentUserId);

    // Load authoritative birthDate from private/account so editing profile never wipes it
    String resolvedBirthDate = (userData['birthDate'] ?? '').toString().trim();
    try {
      final privSnap =
          await userRef.collection('private').doc('account').get();
      if (privSnap.exists) {
        final privBirth =
            (privSnap.data()?['birthDate'] ?? '').toString().trim();
        if (privBirth.isNotEmpty) {
          resolvedBirthDate = privBirth;
        }
      }
    } catch (_) {}

    if (!context.mounted) return;
    final l10n = AppLocalizations.of(context)!;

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
          currentBirthDate: resolvedBirthDate,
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

    // 1. If username changed, atomically claim via UsernameService (globally unique + 14-day cooldown)
    final oldSlug =
        UsernameService.normalizeSlug((userData['username'] ?? '').toString());
    final requestedSlug =
        UsernameService.normalizeSlug((result['title'] ?? '').toString());
    if (requestedSlug.isNotEmpty && requestedSlug != oldSlug) {
      final claim = await UsernameService.instance.claimUsername(requestedSlug);
      if (!claim.ok) {
        if (context.mounted) {
          final String msg = switch (claim.reason) {
            'taken' => l10n.usernameTaken,
            'reserved' => l10n.usernameReserved,
            'cooldown' => l10n.usernameCooldownError,
            _ => l10n.usernameFormatHint,
          };
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(msg), backgroundColor: Colors.redAccent),
          );
        }
        return;
      }
    }

    // 2. Persist non-username profile fields safely
    final cleanName = (result['name'] ?? '').toString().trim();
    final Map<String, dynamic> updates = {
      'name': cleanName,
      'name_lowercase': cleanName.toLowerCase(),
      'keywords': FirestoreHelper.generateKeywords(cleanName),
      'bio': result['bio'],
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

    // Never write raw GPS latitude/longitude onto public user documents
    if (result['newProfileImage'] != null) {
      updates['profilePic'] = result['newProfileImage'];
    }
    if (result['newCoverImage'] != null) {
      updates['bannerUrl'] = result['newCoverImage'];
      updates['coverPic'] = result['newCoverImage'];
    }

    // Only write birthDate if non-empty (prevents blanking out stored birthDate!)
    final newBirthDate = (result['birthDate'] ?? '').toString().trim();
    if (newBirthDate.isNotEmpty) {
      final parsedDob = DateTime.tryParse(newBirthDate);
      if (parsedDob != null) {
        final now = DateTime.now();
        int age = now.year - parsedDob.year;
        if (now.month < parsedDob.month ||
            (now.month == parsedDob.month && now.day < parsedDob.day)) {
          age--;
        }
        if (age < 18) {
          updates['hideFollowLists'] = true;
        }
      }
    }

    await userRef.update(updates);

    // Keep public user_stats mirror synchronized for Web SSR & search
    FirebaseFirestore.instance.collection('user_stats').doc(widget.currentUserId).set({
      'name': cleanName,
      'name_lowercase': cleanName.toLowerCase(),
      if (result['newProfileImage'] != null)
        'profilePic': result['newProfileImage'],
      if (updates.containsKey('hideFollowLists'))
        'hideFollowLists': updates['hideFollowLists'],
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true)).catchError((_) {});

    if (newBirthDate.isNotEmpty) {
      await userRef.collection('private').doc('account').set({
        'birthDate': newBirthDate,
      }, SetOptions(merge: true));
    }
  }
}
