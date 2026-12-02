import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';

import '../../../utils/badge_helper.dart';
import '../../../utils/category_helper.dart';
import '../../../utils/web_url_helper.dart';
import '../../../services/xp_service.dart';

import '../../../theme/app_theme.dart';
import '../../../widgets/common/codex_cached_image.dart';
import '../../../widgets/profile/tabs/my_stories_tab.dart';
import '../../../widgets/profile/tabs/boards_tab.dart';
import '../../../widgets/profile/tabs/discussions_tab.dart';
import '../../../widgets/profile/tabs/reading_lists_tab.dart';
import '../../../widgets/profile/tabs/achievements_tab.dart';
import '../../../widgets/profile/story_dna_card.dart';
import '../../../widgets/profile/reader_level_badge.dart';
import '../../../widgets/author_avatar.dart';
import '../../../widgets/skeleton/skeleton_loaders.dart';
import '../../../widgets/user_badge_widget.dart';
import '../../../widgets/web/web_native_ad_widget.dart';
import 'web_settings_screen.dart';
import '../admin/web_admin_screen.dart';

class WebProfileScreen extends StatefulWidget {
  final VoidCallback toggleTheme;
  final bool isDarkMode;
  final void Function(int index, {String? category, String? query})? onNavigateTab;

  const WebProfileScreen({
    super.key,
    required this.toggleTheme,
    required this.isDarkMode,
    this.onNavigateTab,
  });

  @override
  State<WebProfileScreen> createState() => _WebProfileScreenState();
}

class _WebProfileScreenState extends State<WebProfileScreen> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";
  int _selectedTab = 0;
  bool _isUploadingBanner = false;
  bool _isUploadingAvatar = false;
  final ImagePicker _picker = ImagePicker();
  late final Stream<DocumentSnapshot>? _userStream = currentUserId.isNotEmpty
      ? FirebaseFirestore.instance.collection('users').doc(currentUserId).snapshots()
      : null;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    if (currentUserId.isEmpty) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.person_off_outlined, size: 64, color: Colors.grey.shade400),
              const SizedBox(height: 16),
              Text(l10n.loginRequired, style: GoogleFonts.outfit(fontSize: 18, color: Colors.grey.shade600)),
            ],
          ),
        ),
      );
    }

    return StreamBuilder<DocumentSnapshot>(
      stream: _userStream,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const SingleChildScrollView(child: StoryDetailSkeleton());
        }

        final userData = (snapshot.data?.data() as Map<String, dynamic>?) ?? {};
        final stats = (userData['stats'] as Map<String, dynamic>?) ?? {};
        final badges = BadgeHelper.calculateBadges(stats, l10n, userData);

        return SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1440),
              child: Column(
                children: [
                  // 1. Cinematic Profile Header
                  _buildCinematicHeader(context, userData, stats, isDark, l10n),

                  // 2. Main Content Grid (Left Sidebar + Right Tabs)
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final isWide = constraints.maxWidth >= 960;
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: isWide ? 40 : 16, vertical: 36),
                        child: isWide
                            ? Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildProfileLeftPanel(userData, stats, badges, isDark, l10n),
                                  const SizedBox(width: 36),
                                  Expanded(
                                    child: Column(
                                      children: [
                                        _buildWebTabs(l10n, isDark),
                                        const SizedBox(height: 24),
                                        _buildTabContent(stats, badges, userData),
                                      ],
                                    ),
                                  ),
                                ],
                              )
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  const SizedBox(height: 48),
                                  _buildWebTabs(l10n, isDark),
                                  const SizedBox(height: 24),
                                  _buildTabContent(stats, badges, userData),
                                  const SizedBox(height: 28),
                                  _buildProfileLeftPanel(userData, stats, badges, isDark, l10n),
                                ],
                              ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ==========================================
  // 1. CINEMATIC HEADER WITH PHOTO PICKERS
  // ==========================================
  Widget _buildCinematicHeader(
    BuildContext context,
    Map<String, dynamic> userData,
    Map<String, dynamic> stats,
    bool isDark,
    AppLocalizations l10n,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final tokens = CodexTokens.of(context);
    final String bannerUrl = userData['bannerUrl'] ??
        "https://images.unsplash.com/photo-1519681393784-d120267933ba?q=80&w=2070";

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Banner Image
        SizedBox(
          height: 340,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              CodexCachedImage(
                imageUrl: bannerUrl,
                fit: BoxFit.cover,
                memCacheWidth: 1400,
                errorWidget: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: isDark
                          ? [const Color(0xFF1E1B4B), tokens.bgCanvas]
                          : [Colors.indigo.shade100, tokens.bgCanvas],
                    ),
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.2),
                      tokens.bgCanvas,
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        // Banner Change Button
        Positioned(
          top: 24,
          right: 36,
          child: InkWell(
            onTap: _isUploadingBanner ? null : _updateBannerImage,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.55),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.white24),
              ),
              child: _isUploadingBanner
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                    )
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.camera_alt_outlined, color: Colors.white, size: 16),
                        const SizedBox(width: 8),
                        Text(l10n.kapagiDegistir, style: GoogleFonts.outfit(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
            ),
          ),
        ),

        // Profile Avatar & Identity Overlay
        Positioned(
          bottom: -50,
          left: 48,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Avatar with camera change button
              Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: tokens.bgCanvas,
                        width: 4,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.25),
                          blurRadius: 16,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: AuthorAvatar(
                      name: (userData['name'] != null && userData['name'].toString().trim().isNotEmpty)
                          ? userData['name'].toString().trim()
                          : (userData['displayName'] ?? userData['fullName'] ?? (FirebaseAuth.instance.currentUser?.email?.split('@').first) ?? l10n.profile),
                      imageUrl: (userData['profilePic'] ??
                              userData['photoURL'] ??
                              userData['photoUrl'] ??
                              userData['profileImageUrl'] ??
                              userData['avatarUrl'] ??
                              "")
                          .toString(),
                      radius: 72,
                      showName: false,
                    ),
                  ),
                  Positioned(
                    bottom: 4,
                    right: 4,
                    child: InkWell(
                      onTap: _isUploadingAvatar ? null : _updateProfileImage,
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF6C5CE7),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                          boxShadow: [
                            BoxShadow(color: Colors.black.withValues(alpha: 0.3), blurRadius: 6),
                          ],
                        ),
                        child: _isUploadingAvatar
                            ? const SizedBox(
                                width: 14,
                                height: 14,
                                child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                              )
                            : const Icon(Icons.camera_alt_rounded, color: Colors.white, size: 16),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 24),

              // Name & Username
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          (userData['name'] != null && userData['name'].toString().trim().isNotEmpty)
                              ? userData['name'].toString().trim()
                              : (userData['displayName'] ?? userData['fullName'] ?? (FirebaseAuth.instance.currentUser?.email?.split('@').first) ?? l10n.user),
                          style: GoogleFonts.outfit(
                            fontSize: 34,
                            fontWeight: FontWeight.w800,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                        const SizedBox(width: 10),
                        UserBadgeWidget(userData: userData, iconSize: 26),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      userData['username'] != null && userData['username'].toString().isNotEmpty && userData['username'] != '@new_user'
                          ? "@${userData['username'].toString().replaceAll('@', '')}"
                          : "@${((userData['name'] ?? userData['displayName'] ?? FirebaseAuth.instance.currentUser?.email?.split('@').first ?? 'user').toString()).toLowerCase().replaceAll(' ', '')}",
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: isDark ? Colors.white60 : Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Action Buttons Row (Top Right on Bottom Bar)
        Positioned(
          bottom: 16,
          right: 48,
          child: Row(
            children: [
              if (userData['role'] == 'admin') ...[
                ElevatedButton.icon(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (c) => const WebAdminScreen()),
                  ),
                  icon: const Icon(Icons.admin_panel_settings_rounded, size: 16),
                  label: Text(l10n.adminPanel),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange.shade700,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    textStyle: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 10),
              ],
              _buildHeaderActionButton(
                icon: Icons.settings_outlined,
                label: l10n.settings,
                isDark: isDark,
                onTap: () {
                  WebUrlHelper.setUrl('/settings');
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (c) => const WebSettingsScreen()),
                  ).then((res) {
                    if (res is int && mounted) {
                      widget.onNavigateTab?.call(res);
                    } else if (res is Map && mounted) {
                      widget.onNavigateTab?.call(res['tab'] ?? 0, query: res['query']);
                    } else {
                      final current = WebUrlHelper.getCurrentFullPath().toLowerCase();
                      if (current.startsWith('/settings')) {
                        WebUrlHelper.setUrl('/profile');
                      }
                    }
                  });
                },
              ),
              const SizedBox(width: 10),
              _buildHeaderActionButton(
                icon: Icons.edit_outlined,
                label: l10n.editProfile,
                isDark: isDark,
                onTap: () => _showWebEditProfileModal(context, userData),
              ),
              const SizedBox(width: 10),
              _buildHeaderActionButton(
                icon: Icons.share_outlined,
                label: l10n.share,
                isDark: isDark,
                onTap: _copyProfileLink,
              ),
              const SizedBox(width: 10),
              ElevatedButton.icon(
                onPressed: () => _confirmLogout(context, l10n),
                icon: const Icon(Icons.logout_rounded, size: 16),
                label: Text(l10n.logout),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.withValues(alpha: 0.12),
                  foregroundColor: Colors.redAccent,
                  elevation: 0,
                  side: BorderSide(color: Colors.red.withValues(alpha: 0.3)),
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  textStyle: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHeaderActionButton({
    required IconData icon,
    required String label,
    required bool isDark,
    required VoidCallback onTap,
  }) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 16),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.05),
        foregroundColor: isDark ? Colors.white : Colors.black87,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: isDark ? Colors.white12 : Colors.black12),
        ),
        textStyle: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.w600),
      ),
    );
  }

  // ==========================================
  // 2. LEFT SIDEBAR PANEL
  // ==========================================
  Widget _buildProfileLeftPanel(
    Map<String, dynamic> userData,
    Map<String, dynamic> stats,
    List<dynamic> badges,
    bool isDark,
    AppLocalizations l10n,
  ) {
    final int xp = ((stats['xp'] as num?) ?? 0).toInt();
    final readerLevel = ReaderLevel.fromXp(xp);
    final double progress = ReaderLevel.progressToNext(xp);
    final String levelTitle = l10n.localeName == 'tr' ? readerLevel.nameTr : readerLevel.name;
    final levelColor = Color(readerLevel.color);

    return SizedBox(
      width: 360,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 70), // Spacer for overlapping avatar

          // Reader Level & XP Progress Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? [const Color(0xFF1E1B4B), CodexTokens.of(context).surfaceCard]
                    : [const Color(0xFFEEF2FF), CodexTokens.of(context).surfaceCard],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: levelColor.withValues(alpha: 0.4),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    ReaderLevelBadge(
                      xp: xp,
                      size: 40,
                      showLabel: false,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: levelColor.withValues(alpha: 0.15),
                        ),
                        child: Icon(Icons.military_tech_rounded, color: levelColor, size: 22),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "$levelTitle (Lv. ${readerLevel.level})",
                            style: GoogleFonts.outfit(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : Colors.black87,
                            ),
                          ),
                          Text(
                            "$xp XP • Seviye ${readerLevel.level + 1}'e %${(progress * 100).toInt()}",
                            style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 6,
                    backgroundColor: isDark ? Colors.white12 : Colors.grey.shade200,
                    valueColor: AlwaysStoppedAnimation<Color>(levelColor),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // About Section
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: CodexTokens.of(context).surfaceCard,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: CodexTokens.of(context).borderSubtle,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.about,
                  style: GoogleFonts.outfit(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  (userData['bio'] != null && userData['bio'].toString().isNotEmpty)
                      ? userData['bio']
                      : l10n.noBioYet,
                  style: GoogleFonts.outfit(
                    fontSize: 13.5,
                    color: isDark ? Colors.white70 : Colors.black87,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 16),

                // Meta Attributes (Location, Writing Style, Genres)
                if (userData['location'] != null && userData['location'].toString().isNotEmpty) ...[
                  _buildMetaRow(Icons.location_on_outlined, userData['location'].toString(), isDark),
                  const SizedBox(height: 8),
                ],
                if (userData['writingStyle'] != null && userData['writingStyle'].toString().isNotEmpty) ...[
                  _buildMetaRow(Icons.edit_note_rounded, userData['writingStyle'].toString(), isDark),
                  const SizedBox(height: 8),
                ],
                if (userData['genres'] != null && (userData['genres'] as List).isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: (userData['genres'] as List).map((g) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFF6C5CE7).withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: const Color(0xFF6C5CE7).withValues(alpha: 0.25)),
                        ),
                        child: Text(
                          g.toString(),
                          style: GoogleFonts.outfit(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF6C5CE7),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 8),
                ],

                // Social Links
                if ((userData['instagram']?.toString().isNotEmpty ?? false) ||
                    (userData['twitter']?.toString().isNotEmpty ?? false) ||
                    (userData['tiktok']?.toString().isNotEmpty ?? false) ||
                    (userData['customUrl']?.toString().isNotEmpty ?? false)) ...[
                  const Divider(height: 24),
                  Row(
                    children: [
                      if (userData['instagram']?.toString().isNotEmpty ?? false)
                        _buildSocialPill(Icons.camera_alt_outlined, "Instagram", isDark),
                      if (userData['twitter']?.toString().isNotEmpty ?? false)
                        _buildSocialPill(Icons.alternate_email, "Twitter / X", isDark),
                      if (userData['tiktok']?.toString().isNotEmpty ?? false)
                        _buildSocialPill(Icons.music_note, "TikTok", isDark),
                      if (userData['customUrl']?.toString().isNotEmpty ?? false)
                        _buildSocialPill(
                          Icons.link,
                          userData['customUrlTitle']?.toString().isNotEmpty == true
                              ? userData['customUrlTitle']
                              : "Website",
                          isDark,
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Story DNA Affinity Radar (if available)
          if ((stats['genre_affinity'] as Map?)?.isNotEmpty ?? false) ...[
            StoryDnaCard(
              genreAffinity: Map<String, dynamic>.from(stats['genre_affinity'] as Map),
            ),
            const SizedBox(height: 20),
          ],

          // Stats Summary Box
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: CodexTokens.of(context).surfaceCard,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: CodexTokens.of(context).borderSubtle,
              ),
            ),
            child: Column(
              children: [
                _buildStatItemRow(l10n.followers, stats['followers'] ?? 0, Icons.people_outline, isDark),
                const Divider(height: 24),
                _buildStatItemRow(l10n.following, stats['following'] ?? 0, Icons.person_add_outlined, isDark),
                const Divider(height: 24),
                _buildStatItemRow(l10n.works, stats['works'] ?? 0, Icons.auto_stories_outlined, isDark),
                const Divider(height: 24),
                _buildStatItemRow(l10n.kelimeStat, stats['wordsRead'] ?? stats['words'] ?? 0, Icons.text_fields_rounded, isDark),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Badges Summary
          if (badges.isNotEmpty) ...[
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: CodexTokens.of(context).surfaceCard,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: CodexTokens.of(context).borderSubtle,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l10n.badgeCollection,
                        style: GoogleFonts.outfit(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      Text(
                        "${badges.where((b) => (b['level'] ?? 0) > 0).length}/${badges.length}",
                        style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: badges.map((b) {
                      final int lvl = b['level'] ?? 0;
                      final Color rankColor = BadgeHelper.getBorderColor(lvl);
                      return Tooltip(
                        message: "${b['name']} (${BadgeHelper.getLevelName(lvl, l10n)})",
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: lvl > 0 ? rankColor.withValues(alpha: 0.12) : (isDark ? Colors.white10 : Colors.grey.shade100),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: lvl > 0 ? rankColor : (isDark ? Colors.white12 : Colors.grey.shade300),
                              width: 1.5,
                            ),
                          ),
                          child: Icon(
                            lvl > 0 ? (b['icon'] as IconData?) : Icons.lock_outline_rounded,
                            color: lvl > 0 ? rankColor : Colors.grey,
                            size: 20,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 20),
          const WebNativeAdWidget.sidebar(),
        ],
      ),
    );
  }

  Widget _buildMetaRow(IconData icon, String text, bool isDark) {
    return Row(
      children: [
        Icon(icon, size: 15, color: Colors.grey),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.outfit(fontSize: 12.5, color: isDark ? Colors.white70 : Colors.black87),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildSocialPill(IconData icon, String tooltip, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Tooltip(
        message: tooltip,
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.04),
            shape: BoxShape.circle,
            border: Border.all(color: isDark ? Colors.white12 : Colors.black12),
          ),
          child: Icon(icon, size: 16, color: isDark ? Colors.white70 : Colors.black87),
        ),
      ),
    );
  }

  Widget _buildStatItemRow(String label, dynamic value, IconData icon, bool isDark) {
    String formattedValue = "$value";
    if (value is num) {
      if (value >= 1000000) {
        formattedValue = "${(value / 1000000).toStringAsFixed(1)}M";
      } else if (value >= 1000) {
        formattedValue = "${(value / 1000).toStringAsFixed(1)}K";
      }
    }

    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey),
        const SizedBox(width: 10),
        Text(label, style: GoogleFonts.outfit(color: isDark ? Colors.white70 : Colors.black54, fontSize: 13)),
        const Spacer(),
        Text(
          formattedValue,
          style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black87),
        ),
      ],
    );
  }

  // ==========================================
  // 3. TABS BAR & CONTENT
  // ==========================================
  Widget _buildWebTabs(AppLocalizations l10n, bool isDark) {
      final l10n = AppLocalizations.of(context)!;
    final tabs = [
      {"label": l10n.stories, "icon": Icons.auto_stories_rounded},
      {"label": l10n.boards, "icon": Icons.dashboard_outlined},
      {"label": l10n.discussionTitle, "icon": Icons.chat_bubble_outline_rounded},
      {"label": l10n.readingLists, "icon": Icons.collections_bookmark_outlined},
      {"label": l10n.achievements, "icon": Icons.emoji_events_outlined},
    ];

    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: CodexTokens.of(context).surfaceCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: CodexTokens.of(context).borderSubtle,
        ),
      ),
      child: Row(
        children: List.generate(tabs.length, (index) {
          final isSelected = _selectedTab == index;
          return Expanded(
            child: InkWell(
              onTap: () => setState(() => _selectedTab = index),
              borderRadius: BorderRadius.circular(10),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF6C5CE7) : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      tabs[index]["icon"] as IconData,
                      size: 16,
                      color: isSelected ? Colors.white : (isDark ? Colors.white60 : Colors.black54),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      tabs[index]["label"] as String,
                      style: GoogleFonts.outfit(
                        color: isSelected ? Colors.white : (isDark ? Colors.white70 : Colors.black87),
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                        fontSize: 13.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTabContent(
    Map<String, dynamic> stats,
    List<dynamic> badges,
    Map<String, dynamic> userData,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    switch (_selectedTab) {
      case 0:
        return MyStoriesTab(userId: currentUserId);
      case 1:
        return BoardsTab(userId: currentUserId, currentUserId: currentUserId);
      case 2:
        return DiscussionsTab(userId: currentUserId, currentUserId: currentUserId);
      case 3:
        return ReadingListsTab(
          userId: currentUserId,
          currentUserId: currentUserId,
          isDark: isDark,
          userData: userData,
        );
      case 4:
        return AchievementsTab(
          userId: currentUserId,
          isDark: isDark,
          stats: stats,
          badges: List<Map<String, dynamic>>.from(badges),
        );
      default:
        return const SizedBox.shrink();
    }
  }

  // ==========================================
  // 4. PHOTO PICKERS & FIRESTORE UPDATES
  // ==========================================
  Future<void> _updateBannerImage() async {
      final l10n = AppLocalizations.of(context)!;
    try {
      final XFile? file = await _picker.pickImage(source: ImageSource.gallery, maxWidth: 1920, imageQuality: 88);
      if (file == null) return;

      setState(() => _isUploadingBanner = true);

      final String path = "user_banners/${currentUserId}_${DateTime.now().millisecondsSinceEpoch}.jpg";
      final ref = FirebaseStorage.instance.ref().child(path);

      if (kIsWeb) {
        final bytes = await file.readAsBytes();
        await ref.putData(bytes, SettableMetadata(contentType: 'image/jpeg'));
      } else {
        await ref.putFile(File(file.path));
      }

      final String url = await ref.getDownloadURL();
      await FirebaseFirestore.instance.collection('users').doc(currentUserId).update({'bannerUrl': url});

      if (mounted) {
        setState(() => _isUploadingBanner = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.kapakFotografiGuncellendi), backgroundColor: Colors.green));
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isUploadingBanner = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.error(e.toString())), backgroundColor: Colors.red));
      }
    }
  }

  Future<void> _updateProfileImage() async {
      final l10n = AppLocalizations.of(context)!;
    try {
      final XFile? file = await _picker.pickImage(source: ImageSource.gallery, maxWidth: 600, imageQuality: 88);
      if (file == null) return;

      setState(() => _isUploadingAvatar = true);

      final String path = "user_profiles/${currentUserId}_${DateTime.now().millisecondsSinceEpoch}.jpg";
      final ref = FirebaseStorage.instance.ref().child(path);

      if (kIsWeb) {
        final bytes = await file.readAsBytes();
        await ref.putData(bytes, SettableMetadata(contentType: 'image/jpeg'));
      } else {
        await ref.putFile(File(file.path));
      }

      final String url = await ref.getDownloadURL();
      await FirebaseFirestore.instance.collection('users').doc(currentUserId).update({'profilePic': url});
      await FirebaseAuth.instance.currentUser?.updatePhotoURL(url);

      if (mounted) {
        setState(() => _isUploadingAvatar = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.profilFotografiGuncellendi), backgroundColor: Colors.green));
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isUploadingAvatar = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.error(e.toString())), backgroundColor: Colors.red));
      }
    }
  }

  void _copyProfileLink() {
    final l10n = AppLocalizations.of(context)!;
    final url = "https://codexstories.com/profile/$currentUserId";
    Clipboard.setData(ClipboardData(text: url));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.linkCopied)));
  }

  void _confirmLogout(BuildContext context, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.logout, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
        content: Text(l10n.hesabinizdanCikisYapmakIstediginize, style: GoogleFonts.outfit()),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel.toUpperCase()),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              FirebaseAuth.instance.signOut();
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, foregroundColor: Colors.white),
            child: Text(l10n.logout.toUpperCase()),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // 5. MODERN WEB EDIT PROFILE MODAL
  // ==========================================
  void _showWebEditProfileModal(BuildContext context, Map<String, dynamic> userData) {
      final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final nameCtrl = TextEditingController(text: userData['name'] ?? "");
    final usernameCtrl = TextEditingController(
      text: (userData['username'] ?? "").toString().replaceAll('@', ''),
    );
    final bioCtrl = TextEditingController(text: userData['bio'] ?? "");
    final locationCtrl = TextEditingController(text: userData['location'] ?? "");
    final writingStyleCtrl = TextEditingController(text: userData['writingStyle'] ?? "");
    final instagramCtrl = TextEditingController(text: userData['instagram'] ?? "");
    final twitterCtrl = TextEditingController(text: userData['twitter'] ?? "");
    final tiktokCtrl = TextEditingController(text: userData['tiktok'] ?? "");
    final customUrlCtrl = TextEditingController(text: userData['customUrl'] ?? "");
    final customUrlTitleCtrl = TextEditingController(text: userData['customUrlTitle'] ?? "");

    List<String> selectedGenres = List<String>.from(userData['genres'] ?? []);
    bool isSaving = false;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          return Dialog(
            backgroundColor: CodexTokens.of(context).surfaceCard,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 850, maxHeight: 780),
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Modal Title
                    Row(
                      children: [
                        Text(l10n.tutorialProfileEditTitle, style: GoogleFonts.outfit(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: () => Navigator.pop(ctx),
                          icon: const Icon(Icons.close_rounded),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Scrollable 2-Column Form
                    Expanded(
                      child: SingleChildScrollView(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Left Column (Identity & Bio)
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildModalField(l10n.displayName, nameCtrl, isDark),
                                  const SizedBox(height: 16),
                                  _buildModalField(l10n.kullaniciAdiHandle, usernameCtrl, isDark),
                                  const SizedBox(height: 16),
                                  _buildModalField(l10n.biyografiHakkimda, bioCtrl, isDark, maxLines: 4),
                                  const SizedBox(height: 16),
                                  _buildModalField(l10n.writingStyle, writingStyleCtrl, isDark),
                                  const SizedBox(height: 16),
                                  _buildModalField(l10n.konumSehir, locationCtrl, isDark),
                                ],
                              ),
                            ),
                            const SizedBox(width: 32),

                            // Right Column (Genres & Socials)
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(l10n.ilgiAlanlariTurler, style: GoogleFonts.outfit(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: isDark ? Colors.white70 : Colors.black54,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Wrap(
                                    spacing: 6,
                                    runSpacing: 6,
                                    children: CategoryHelper.allCategories.map((genre) {
                                      final isSelected = selectedGenres.contains(genre);
                                      return FilterChip(
                                        label: Text(CategoryHelper.getTranslatedCategoryWithL10n(l10n, genre)),
                                        selected: isSelected,
                                        onSelected: (selected) {
                                          setModalState(() {
                                            if (selected) {
                                              selectedGenres.add(genre);
                                            } else {
                                              selectedGenres.remove(genre);
                                            }
                                          });
                                        },
                                        backgroundColor: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey.shade100,
                                        selectedColor: const Color(0xFF6C5CE7).withValues(alpha: 0.2),
                                        checkmarkColor: const Color(0xFF6C5CE7),
                                        labelStyle: GoogleFonts.outfit(
                                          fontSize: 12,
                                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                          color: isSelected ? const Color(0xFF6C5CE7) : (isDark ? Colors.white70 : Colors.black87),
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(8),
                                          side: BorderSide(
                                            color: isSelected ? const Color(0xFF6C5CE7) : (isDark ? Colors.white12 : Colors.black12),
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                  const SizedBox(height: 20),

                                  // Social Media Inputs
                                  Text(l10n.sosyalMedyaBaglantilar, style: GoogleFonts.outfit(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: isDark ? Colors.white70 : Colors.black54,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  _buildModalField(l10n.instagramKullaniciAdi, instagramCtrl, isDark),
                                  const SizedBox(height: 12),
                                  _buildModalField(l10n.twitterXKullaniciAdi, twitterCtrl, isDark),
                                  const SizedBox(height: 12),
                                  _buildModalField(l10n.tiktokKullaniciAdi, tiktokCtrl, isDark),
                                  const SizedBox(height: 12),
                                  _buildModalField(l10n.ozelLinkUrlHttps, customUrlCtrl, isDark),
                                  const SizedBox(height: 12),
                                  _buildModalField(l10n.ozelLinkBasligi, customUrlTitleCtrl, isDark),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Actions
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => Navigator.pop(ctx),
                          child: Text(l10n.editorPicksCancel),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          onPressed: isSaving
                              ? null
                              : () async {
                                  final messenger = ScaffoldMessenger.of(context);
                                  final successText = l10n.profileUpdated;
                                  setModalState(() => isSaving = true);
                                  final name = nameCtrl.text.trim();
                                  final handle = usernameCtrl.text.trim().replaceAll('@', '');

                                  final updates = {
                                    'name': name,
                                    'name_lowercase': name.toLowerCase(),
                                    'username': handle.isNotEmpty ? "@$handle" : "",
                                    'bio': bioCtrl.text.trim(),
                                    'writingStyle': writingStyleCtrl.text.trim(),
                                    'location': locationCtrl.text.trim(),
                                    'genres': selectedGenres,
                                    'instagram': instagramCtrl.text.trim(),
                                    'twitter': twitterCtrl.text.trim(),
                                    'tiktok': tiktokCtrl.text.trim(),
                                    'customUrl': customUrlCtrl.text.trim(),
                                    'customUrlTitle': customUrlTitleCtrl.text.trim(),
                                  };

                                  try {
                                    await FirebaseFirestore.instance.collection('users').doc(currentUserId).update(updates);
                                    await FirebaseAuth.instance.currentUser?.updateDisplayName(name);

                                    if (ctx.mounted) {
                                      Navigator.pop(ctx);
                                    }
                                    messenger.showSnackBar(
                                      SnackBar(content: Text(successText), backgroundColor: Colors.green),
                                    );
                                  } catch (e) {
                                    if (ctx.mounted) {
                                      setModalState(() => isSaving = false);
                                    }
                                    messenger.showSnackBar(
                                      SnackBar(content: Text('${l10n.error}: $e'), backgroundColor: Colors.redAccent),
                                    );
                                  }
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6C5CE7),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            textStyle: GoogleFonts.outfit(fontWeight: FontWeight.bold),
                          ),
                          child: isSaving
                              ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                              : Text(l10n.editorPicksSave),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        nameCtrl.dispose();
        usernameCtrl.dispose();
        bioCtrl.dispose();
        locationCtrl.dispose();
        writingStyleCtrl.dispose();
        instagramCtrl.dispose();
        twitterCtrl.dispose();
        tiktokCtrl.dispose();
        customUrlCtrl.dispose();
        customUrlTitleCtrl.dispose();
      });
    });
  }

  Widget _buildModalField(String label, TextEditingController controller, bool isDark, {int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.outfit(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white70 : Colors.black54,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          maxLines: maxLines,
          style: GoogleFonts.outfit(color: isDark ? Colors.white : Colors.black87, fontSize: 13.5),
          decoration: InputDecoration(
            filled: true,
            fillColor: isDark ? Colors.black.withValues(alpha: 0.25) : Colors.grey.shade100,
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: isDark ? Colors.white10 : Colors.black12),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: isDark ? Colors.white10 : Colors.black12),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFF6C5CE7), width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
