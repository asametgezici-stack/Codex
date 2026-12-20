import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:share_plus/share_plus.dart';

import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../user_badge_widget.dart';
import '../../screens/follow_list_screen.dart';
import '../../screens/chat/chat_detail_screen.dart';
import '../../services/age_eligibility_service.dart';
import '../../services/chat_service.dart';
import '../../screens/chat/channels/channel_chat_screen.dart';
import '../common/full_screen_image_viewer.dart';
import 'reader_level_badge.dart';
import '../../utils/category_helper.dart';
import '../../utils/badge_helper.dart';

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
  final bool canRenewSubscription;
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
    this.canRenewSubscription = false,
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
    final shareId = widget.userId.isNotEmpty ? widget.userId : cleanUsername;
    final shareUrl = "https://codexstories.com/user/$shareId";
    SharePlus.instance.share(
      ShareParams(text: l10n.shareProfileMessage(name, cleanUsername, shareUrl)),
    );
  }

  Widget _buildOfficialCodexHeader(
    BuildContext context,
    FolioTokens t,
    AppLocalizations l10n,
    Map<String, dynamic> stats,
  ) {
    final int worksCount = (stats['works'] as num?)?.toInt() ?? 0;
    final int viewsCount = (stats['views'] as num?)?.toInt() ?? 0;
    final double topPad = MediaQuery.of(context).padding.top;

    return SliverToBoxAdapter(
      child: Container(
        margin: EdgeInsets.fromLTRB(14, topPad + 8, 14, 6),
        decoration: BoxDecoration(
          color: const Color(0xFF141413),
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius + 4),
          border: Border.all(
            color: const Color(0xFFD9A441).withValues(alpha: 0.42),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.28),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Positioned(
              top: -40,
              right: -28,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: t.signalCoral.withValues(alpha: 0.16),
                ),
              ),
            ),
            Positioned(
              bottom: -50,
              left: -30,
              child: Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFD9A441).withValues(alpha: 0.12),
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top gold-coral hairline
                Container(
                  height: 3.5,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFFE84A27),
                        Color(0xFFD9A441),
                        Color(0xFF268B8A),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 12, 14, 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Navigation & Share row (NO Follow, NO Message, NO Block/Report!)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildGlassRoundButton(
                            Icons.arrow_back_rounded,
                            () => Navigator.pop(context),
                          ),
                          Row(
                            children: [
                              if (widget.onSync != null) ...[
                                _buildGlassRoundButton(
                                  Icons.sync_rounded,
                                  widget.onSync!,
                                ),
                                const SizedBox(width: 6),
                              ],
                              _buildGlassRoundButton(
                                Icons.share_rounded,
                                () => _shareProfile(context, widget.userData),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Official Codex Crest
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                width: 74,
                                height: 74,
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1E1D1B),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: const Color(0xFFD9A441)
                                        .withValues(alpha: 0.6),
                                    width: 1.5,
                                  ),
                                ),
                                child: Image.asset(
                                  "assets/images/logo1.png",
                                  fit: BoxFit.contain,
                                ),
                              ),
                              Positioned(
                                bottom: -4,
                                right: -4,
                                child: Container(
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    color: t.signalCoral,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: const Color(0xFF141413),
                                      width: 2,
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.verified_rounded,
                                    color: Colors.white,
                                    size: 13,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 9,
                                    vertical: 3.5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFD9A441)
                                        .withValues(alpha: 0.16),
                                    borderRadius: BorderRadius.circular(99),
                                    border: Border.all(
                                      color: const Color(0xFFD9A441)
                                          .withValues(alpha: 0.45),
                                    ),
                                  ),
                                  child: Text(
                                    l10n.officialArchiveBadgeUpper,
                                    style: FolioTypography.mono(
                                      color: const Color(0xFFF2C97D),
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 1.0,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Codex Library',
                                  style: FolioTypography.display(
                                    color: Colors.white,
                                    fontSize: 23,
                                    letterSpacing: -0.4,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '@codex',
                                  style: FolioTypography.mono(
                                    color: Colors.white.withValues(alpha: 0.62),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        l10n.officialArchiveShortDesc,
                        style: FolioTypography.body(
                          color: const Color(0xFFD6D0C4),
                          fontSize: 13,
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: 14),
                      // Clean 2-Pillar Official Archive Metrics (NO Followers / Following!)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 11,
                          horizontal: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.06),
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.midRadius),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.12),
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: widget.onTapStories,
                                child: Column(
                                  children: [
                                    Text(
                                      _formatNumber(worksCount),
                                      style: FolioTypography.display(
                                        color: Colors.white,
                                        fontSize: 18,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      folioUpper(context, l10n.works),
                                      style: FolioTypography.mono(
                                        color: const Color(0xFFF2C97D),
                                        fontSize: 9.5,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 0.8,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              height: 26,
                              width: 1,
                              color: Colors.white.withValues(alpha: 0.14),
                            ),
                            Expanded(
                              child: GestureDetector(
                                onTap: widget.onTapReads,
                                child: Column(
                                  children: [
                                    Text(
                                      _formatNumber(viewsCount),
                                      style: FolioTypography.display(
                                        color: Colors.white,
                                        fontSize: 18,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      folioUpper(context, l10n.metricReads),
                                      style: FolioTypography.mono(
                                        color: const Color(0xFF8CE0DD),
                                        fontSize: 9.5,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 0.8,
                                      ),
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
                ),
              ],
            ),
          ],
        ),
      ),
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

    final rawName = (widget.userData['name'] ??
            widget.userData['displayName'] ??
            widget.userData['fullName'] ??
            '')
        .toString()
        .trim();
    final rawUsername = (widget.userData['username'] ?? '').toString().trim();
    final rawEmail = (widget.userData['email'] ?? '').toString().trim();

    bool isValidName(String n) {
      if (n.isEmpty) return false;
      final lower = n.toLowerCase();
      if (lower.startsWith('user_')) return false;
      return lower != 'user' &&
          lower != 'users' &&
          lower != 'anonim' &&
          lower != 'anonymous' &&
          lower != 'null' &&
          lower != 'bir kullanıcı' &&
          lower != 'okur';
    }

    final String displayName = isValidName(rawName)
        ? rawName
        : (rawUsername.isNotEmpty &&
                rawUsername != '@new_user' &&
                rawUsername != '@okur' &&
                !rawUsername.contains('user_'))
            ? rawUsername.replaceAll('@', '')
            : (rawEmail.isNotEmpty && rawEmail.contains('@'))
                ? rawEmail.split('@')[0]
                : l10n.author;

    final String displayUsername = (rawUsername.isNotEmpty &&
            rawUsername != '@new_user' &&
            !rawUsername.contains('user_'))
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

    final bool isOfficial = widget.userId == "codex_library_official" ||
        rawUsername.toLowerCase().replaceAll('@', '') == 'codex';
    if (isOfficial) {
      return _buildOfficialCodexHeader(context, t, l10n, stats);
    }

    final int userXp = BadgeHelper.resolveXp(widget.userData, stats);

    final String rawBio =
        (widget.userData['bio'] ?? l10n.henuzBirBiyografiEklenmemis)
            .toString()
            .trim();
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
                left: 14,
                right: 14,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildGlassRoundButton(
                      Icons.arrow_back_rounded,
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
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 112, 16, 0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    GestureDetector(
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
                                  color: t.contrastBlock,
                                  border: Border.all(
                                    color: t.signalCoral,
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
                                              _buildAvatarFallback(
                                                  t, displayName, 70),
                                        )
                                      : _buildAvatarFallback(
                                          t, displayName, 70),
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    if (widget.currentUserId.isNotEmpty &&
                        widget.currentUserId != widget.userId)
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 42, bottom: 2),
                          child: Align(
                            alignment: Alignment.bottomRight,
                            child: Wrap(
                              alignment: WrapAlignment.end,
                              spacing: 6,
                              runSpacing: 6,
                              children: [
                                _buildHeaderAction(
                                  context,
                                  widget.isFollowing
                                      ? Icons.check_rounded
                                      : Icons.person_add_rounded,
                                  widget.isFollowing
                                      ? l10n.following
                                      : l10n.follow,
                                  widget.onToggleFollow,
                                  isPrimary: !widget.isFollowing,
                                ),
                                if (!isOfficial)
                                  _buildHeaderAction(
                                    context,
                                    Icons.message_rounded,
                                    l10n.message,
                                    () => _openChat(context, widget.userData),
                                  ),
                                if (widget.isWriterSubscribable &&
                                    widget.onSubscribe != null &&
                                    widget.currentUserId.isNotEmpty)
                                  _buildHeaderAction(
                                    context,
                                    widget.isSubscribed
                                        ? Icons.workspace_premium_rounded
                                        : Icons.workspace_premium_outlined,
                                    widget.canRenewSubscription
                                        ? l10n.subscribe
                                        : (widget.isSubscribed
                                            ? l10n.subscribed
                                            : l10n.subscribe),
                                    widget.onSubscribe!,
                                    isPrimary: !widget.isSubscribed ||
                                        widget.canRenewSubscription,
                                    customColor: widget.canRenewSubscription
                                        ? Colors.amber.shade700
                                        : t.petrolTeal,
                                  ),
                              ],
                            ),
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
                    UserBadgeWidget(
                      userData: widget.userData,
                      userId: widget.userId,
                      iconSize: 19,
                    ),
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
                        displayUsername,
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

                  if (!isOfficial &&
                      rawBio.isNotEmpty &&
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
                  _buildUnifiedHorizontalRail(context, widget.userData, l10n),

                  const SizedBox(height: 12),

                  _buildCompactStatsBar(context, l10n, stats, isOfficial),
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
      BuildContext context, Map<String, dynamic> userData, AppLocalizations l10n) {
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

    final bool isOwnProfile = widget.currentUserId.isNotEmpty &&
        widget.currentUserId == widget.userId;
    final bool hideExternalLinks =
        !isOwnProfile && AgeEligibilityService.isMinorProfileData(userData);

    if (!hideExternalLinks &&
        userData['instagram']?.toString().isNotEmpty == true) {
      items.add(_buildSocialRailItem(
        context,
        FontAwesomeIcons.instagram,
        "Instagram",
        t.signalCoral,
        () => _launchURL("https://instagram.com/${userData['instagram']}"),
      ));
    }
    if (!hideExternalLinks &&
        userData['twitter']?.toString().isNotEmpty == true) {
      items.add(_buildSocialRailItem(
        context,
        FontAwesomeIcons.xTwitter,
        "X",
        t.inkPrimary,
        () => _launchURL("https://twitter.com/${userData['twitter']}"),
      ));
    }
    if (!hideExternalLinks &&
        userData['tiktok']?.toString().isNotEmpty == true) {
      items.add(_buildSocialRailItem(
        context,
        FontAwesomeIcons.tiktok,
        "TikTok",
        t.inkPrimary,
        () => _launchURL("https://tiktok.com/@${userData['tiktok']}"),
      ));
    }
    if (!hideExternalLinks &&
        userData['customUrl']?.toString().isNotEmpty == true) {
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

  Widget _buildChannelRailItem(BuildContext context, AppLocalizations l10n) {
    final t = context.folio;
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

  Widget _buildCompactStatsBar(BuildContext context, AppLocalizations l10n,
      Map<String, dynamic> stats, bool isOfficial) {
    final t = context.folio;
    final bool isOwnProfile = widget.currentUserId.isNotEmpty &&
        widget.currentUserId == widget.userId;
    final bool isFollowListLocked =
        !isOwnProfile && AgeEligibilityService.isMinorProfileData(widget.userData);

    void showMinorPrivacyNotice() {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Row(
            children: [
              const Icon(Icons.shield_outlined, color: Colors.white, size: 18),
              const SizedBox(width: 10),
              Expanded(child: Text(l10n.minorFollowListPrivateNotice)),
            ],
          ),
        ),
      );
    }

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
              isFollowListLocked
                  ? showMinorPrivacyNotice
                  : () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (c) => FollowListScreen(
                            userId: widget.userId,
                            isFollowers: true,
                          ),
                        ),
                      ),
              locked: isFollowListLocked,
            ),
          ),
          if (!isOfficial) ...[
            _buildCompactDivider(t),
            Expanded(
              child: _buildCompactStat(
                context,
                l10n.following,
                stats['following'] ?? 0,
                isFollowListLocked
                    ? showMinorPrivacyNotice
                    : () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (c) => FollowListScreen(
                              userId: widget.userId,
                              isFollowers: false,
                            ),
                          ),
                        ),
                locked: isFollowListLocked,
              ),
            ),
          ],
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
      BuildContext context, String label, int value, VoidCallback? onTap,
      {bool locked = false}) {
    final t = context.folio;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _formatNumber(value),
                  style: FolioTypography.display(
                      color: t.inkPrimary, fontSize: 16.5),
                ),
                if (locked) ...[
                  const SizedBox(width: 3),
                  Icon(Icons.lock_outline_rounded,
                      size: 12, color: t.inkMuted),
                ],
              ],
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
    return Container(height: 22, width: 1, color: t.borderSubtle);
  }

  Widget _buildGlassRoundButton(IconData icon, VoidCallback onTap) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.56),
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.white, size: 17),
        onPressed: onTap,
        padding: const EdgeInsets.all(8),
        constraints: const BoxConstraints(),
      ),
    );
  }

  Widget _buildHeaderAction(
      BuildContext context, IconData icon, String label, VoidCallback onTap,
      {bool isPrimary = false, Color? customColor}) {
    final t = context.folio;
    final primaryColor = customColor ?? t.signalCoral;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 32,
        padding: const EdgeInsets.symmetric(horizontal: 11),
        decoration: BoxDecoration(
          color: isPrimary ? primaryColor : t.surfaceCard,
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
        ),
      ),
    );
  }

  void _showMoreMenu(BuildContext context, AppLocalizations l10n) {
    final t = context.folio;
    showModalBottomSheet(
      context: context,
      backgroundColor: t.surfaceCard,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(FolioMetrics.outerRadius),
        ),
        side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      builder: (c) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 36,
                height: 4,
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: t.borderSubtle,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                ),
                leading: Icon(Icons.report_problem_outlined, color: t.signalCoral),
                title: Text(
                  l10n.reportUser,
                  style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                ),
                onTap: () {
                  Navigator.pop(c);
                  widget.onReport();
                },
              ),
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                ),
                leading: Icon(Icons.block_rounded, color: t.statusDanger),
                title: Text(
                  l10n.blockUser,
                  style: FolioTypography.body(color: t.statusDanger, fontSize: 15, fontWeight: FontWeight.w600),
                ),
                onTap: () {
                  Navigator.pop(c);
                  widget.onBlock();
                },
              ),
              if (widget.onSync != null)
                ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  ),
                  leading: Icon(Icons.sync_rounded, color: t.petrolTeal),
                  title: Text(
                    l10n.syncStats,
                    style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                  onTap: () {
                    Navigator.pop(c);
                    widget.onSync!();
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openChat(
    BuildContext context,
    Map<String, dynamic> userData,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final access = await ChatService().checkDirectMessageAccess(
      widget.currentUserId,
      widget.userId,
    );
    if (!context.mounted) return;
    if (access.reason != null) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Row(
            children: [
              const Icon(Icons.shield_outlined, color: Colors.white, size: 18),
              const SizedBox(width: 10),
              Expanded(child: Text(l10n.dmSafetyRestrictedNotice)),
            ],
          ),
        ),
      );
      return;
    }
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
