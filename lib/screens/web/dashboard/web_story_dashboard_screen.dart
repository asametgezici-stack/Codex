import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'dart:io';

import '../../../services/firestore_helper.dart';
import '../../../services/hive_cache_service.dart';
import '../../../services/notification_service.dart';
import '../../../services/community_poll_service.dart';
import '../../../services/chapter_version_service.dart';
import '../../../services/story_service.dart';
import '../../../theme/app_theme.dart';
import '../../../utils/category_helper.dart';
import '../../../utils/web_url_helper.dart';
import '../../../widgets/common/codex_cached_image.dart';
import '../../../widgets/skeleton/skeleton_loaders.dart';

import '../../../widgets/dashboard/analytics_card.dart';
import '../../../widgets/dashboard/edit_story_modal.dart';
import '../../../widgets/dashboard/collaborators_section.dart';
import '../../../widgets/story_world/characters_tab.dart';
import '../../../widgets/story_world/glossary_tab.dart';
import '../../../widgets/story_world/timeline_tab.dart';
import '../../../widgets/story_world/factions_tab.dart';
import '../../../widgets/story_world/world_map_tab.dart';
import '../../../widgets/story_world/character_relation_map.dart';

import '../story_detail/web_story_detail_screen.dart';
import '../write/web_story_editor_screen.dart';

class WebStoryDashboardScreen extends StatefulWidget {
  final Map<String, dynamic> storyData;
  final String storyId;
  final bool isPublished;

  const WebStoryDashboardScreen({
    super.key,
    required this.storyData,
    required this.storyId,
    required this.isPublished,
  });

  @override
  State<WebStoryDashboardScreen> createState() => _WebStoryDashboardScreenState();
}

class _WebStoryDashboardScreenState extends State<WebStoryDashboardScreen> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  String _currentTab = 'overview'; // overview, chapters, world, collaborators, analytics, settings
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";
  final ImagePicker _picker = ImagePicker();
  bool _isUploadingCover = false;
  bool _isSavingSettings = false;
  late final TextEditingController _settingsTitleController;
  late final TextEditingController _settingsBlurbController;

  // Local Drafts
  List<Map<String, dynamic>> _drafts = [];
  bool _isDraftsExpanded = true;
  late final Stream<DocumentSnapshot> _storyStream =
      FirebaseFirestore.instance.collection('stories').doc(widget.storyId).snapshots();

  @override
  void initState() {
    super.initState();
    _drafts = [];
    _settingsTitleController =
        TextEditingController(text: widget.storyData['title'] ?? "");
    _settingsBlurbController = TextEditingController(
        text: widget.storyData['blurb'] ?? widget.storyData['summary'] ?? "");
    final title = widget.storyData['title'] ?? 'Hikaye';
    WebUrlHelper.setTitle('$title - Yönet - Codex');
    _loadDrafts();
  }

  @override
  void dispose() {
    _settingsTitleController.dispose();
    _settingsBlurbController.dispose();
    super.dispose();
  }

  Future<void> _loadDrafts() async {
    try {
      final drafts = await HiveCacheService.getAllDraftsForStory(widget.storyId);
      if (mounted) {
        setState(() {
          _drafts = drafts;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _drafts = [];
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return StreamBuilder<DocumentSnapshot>(
      stream: _storyStream,
      builder: (context, snapshot) {
        Map<String, dynamic> story = widget.storyData;
        if (snapshot.hasData && snapshot.data!.exists) {
          story = snapshot.data!.data() as Map<String, dynamic>;
        }

        final bool isPublished = story['isPublished'] == true;
        final String title = story['title'] ?? l10n.untitled;
        final String? coverUrl = story['coverUrl'] ?? story['img'];

        final tokens = CodexTokens.of(context);

        return LayoutBuilder(
          builder: (context, constraints) {
            final bool showPermanentSidebar = constraints.maxWidth >= 960;
            return Scaffold(
              backgroundColor: tokens.bgCanvas,
              drawer: showPermanentSidebar
                  ? null
                  : Drawer(
                      width: 270,
                      backgroundColor: tokens.surfaceCard,
                      child: SafeArea(
                        child: _buildSidebar(context, story, isDark, l10n),
                      ),
                    ),
              body: Row(
                children: [
                  if (showPermanentSidebar)
                    _buildSidebar(context, story, isDark, l10n),

                  // 2. Main Studio Content Area
                  Expanded(
                    child: Column(
                      children: [
                        // 2.1 Studio Topbar (No back buttons, web actions only)
                        _buildTopbar(
                          context,
                          story,
                          title,
                          coverUrl,
                          isPublished,
                          isDark,
                          l10n,
                          showMenuButton: !showPermanentSidebar,
                        ),

                        // 2.2 Studio Content Body
                        Expanded(
                          child: SelectionArea(
                            child: _buildContentBody(context, story, isPublished, isDark, l10n),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // --- 1. Left Sidebar ---
  Widget _buildSidebar(BuildContext context, Map<String, dynamic> story, bool isDark, AppLocalizations l10n) {
    final l10n = AppLocalizations.of(context)!;
    final tokens = CodexTokens.of(context);
    final String? coverUrl = story['coverUrl'] ?? story['img'];
    final String title = story['title'] ?? l10n.untitled;

    return Container(
      width: 270,
      decoration: BoxDecoration(
        color: tokens.surfaceCard,
        border: Border(
          right: BorderSide(color: tokens.borderSubtle),
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 24),
          // Studio Story Badge Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: CodexCachedImage.isValidUrl(coverUrl)
                      ? CodexCachedImage(
                          imageUrl: coverUrl!,
                          width: 42,
                          height: 42,
                          fit: BoxFit.cover,
                          memCacheWidth: 120,
                          errorWidget: Container(
                            width: 42,
                            height: 42,
                            color: tokens.accentPrimary.withValues(alpha: 0.2),
                            child: Icon(Icons.book_rounded, color: tokens.accentText, size: 20),
                          ),
                        )
                      : Container(
                          width: 42,
                          height: 42,
                          color: tokens.accentPrimary.withValues(alpha: 0.2),
                          child: Icon(Icons.book_rounded, color: tokens.accentText, size: 20),
                        ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.outfit(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: story['isPublished'] == true ? Colors.greenAccent : Colors.orangeAccent,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            story['isPublished'] == true ? l10n.published : l10n.draft,
                            style: GoogleFonts.outfit(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: story['isPublished'] == true ? Colors.greenAccent : Colors.orangeAccent,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(l10n.yonetimMenusu, style: GoogleFonts.outfit(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  color: isDark ? Colors.white38 : Colors.black38,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Nav Items
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildSidebarItem("Genel Bakış", Icons.dashboard_outlined, Icons.dashboard_rounded, 'overview', isDark),
                  _buildSidebarItem("Bölümler", Icons.auto_stories_outlined, Icons.auto_stories_rounded, 'chapters', isDark),
                  _buildSidebarItem("Hikaye Dünyası", Icons.public_outlined, Icons.public_rounded, 'world', isDark),
                  _buildSidebarItem("Ortaklar", Icons.people_outline_rounded, Icons.people_rounded, 'collaborators', isDark),
                  _buildSidebarItem("Analiz", Icons.analytics_outlined, Icons.analytics_rounded, 'analytics', isDark),
                  _buildSidebarItem("Ayarlar", Icons.settings_outlined, Icons.settings_rounded, 'settings', isDark),
                ],
              ),
            ),
          ),

          // Bottom Quick Preview Link
          Padding(
            padding: const EdgeInsets.all(16),
            child: InkWell(
              onTap: () => _previewStory(story),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.black.withValues(alpha: 0.03),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.06),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.open_in_new_rounded, size: 16, color: isDark ? Colors.white70 : Colors.black54),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(l10n.okuyucuSayfasi, style: GoogleFonts.outfit(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: isDark ? Colors.white70 : Colors.black54,
                        ),
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios_rounded, size: 12, color: Colors.grey),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebarItem(String title, IconData icon, IconData activeIcon, String tabId, bool isDark) {
    final isSelected = _currentTab == tabId;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
      child: InkWell(
        onTap: () => setState(() => _currentTab = tabId),
        borderRadius: BorderRadius.circular(10),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          decoration: BoxDecoration(
            color: isSelected
                ? (isDark ? const Color(0xFF6C5CE7).withValues(alpha: 0.18) : const Color(0xFF6C5CE7).withValues(alpha: 0.1))
                : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: isSelected
                ? Border.all(color: const Color(0xFF6C5CE7).withValues(alpha: 0.4), width: 1)
                : Border.all(color: Colors.transparent, width: 1),
          ),
          child: Row(
            children: [
              Icon(
                isSelected ? activeIcon : icon,
                size: 19,
                color: isSelected
                    ? const Color(0xFF8C7CFF)
                    : (isDark ? Colors.white54 : Colors.black54),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: GoogleFonts.outfit(
                  fontSize: 13.5,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected
                      ? (isDark ? Colors.white : const Color(0xFF5A4AD1))
                      : (isDark ? Colors.white70 : Colors.black87),
                ),
              ),
              const Spacer(),
              if (isSelected)
                Container(
                  width: 5,
                  height: 5,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF8C7CFF),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // --- 2. Topbar ---
  Widget _buildTopbar(
    BuildContext context,
    Map<String, dynamic> story,
    String title,
    String? coverUrl,
    bool isPublished,
    bool isDark,
    AppLocalizations l10n, {
    bool showMenuButton = false,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final tokens = CodexTokens.of(context);
    final bool isTr = l10n.localeName == 'tr';

    return Container(
      constraints: const BoxConstraints(minHeight: 72),
      padding: EdgeInsets.symmetric(horizontal: showMenuButton ? 16 : 32, vertical: 12),
      decoration: BoxDecoration(
        color: tokens.surfaceCard,
        border: Border(
          bottom: BorderSide(color: tokens.borderSubtle),
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool isCompact = constraints.maxWidth < 760;

          final leading = Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (showMenuButton)
                Builder(
                  builder: (bCtx) => IconButton(
                    onPressed: () => Scaffold.of(bCtx).openDrawer(),
                    icon: Icon(Icons.menu_rounded, color: tokens.textPrimary),
                    tooltip: isTr ? 'Menü' : 'Menu',
                  ),
                ),
              if (!isCompact) ...[
                Text(
                  l10n.yazarStudyosu,
                  style: GoogleFonts.outfit(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: tokens.textMuted,
                  ),
                ),
                const SizedBox(width: 8),
                Icon(Icons.chevron_right_rounded, size: 18, color: tokens.textMuted),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: isCompact ? 180 : 350),
                  child: Text(
                    title,
                    style: GoogleFonts.outfit(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: tokens.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: (isPublished ? tokens.statusSuccess : tokens.statusWarning).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: (isPublished ? tokens.statusSuccess : tokens.statusWarning).withValues(alpha: 0.4),
                    width: 0.8,
                  ),
                ),
                child: Text(
                  isPublished ? l10n.published : l10n.draft,
                  style: GoogleFonts.outfit(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.6,
                    color: isPublished ? tokens.statusSuccess : tokens.statusWarning,
                  ),
                ),
              ),
            ],
          );

          final actions = Wrap(
            spacing: 10,
            runSpacing: 8,
            alignment: WrapAlignment.end,
            children: [
              // Action 1: Story Preview
              OutlinedButton.icon(
                onPressed: () => _previewStory(story),
                icon: const Icon(Icons.remove_red_eye_outlined, size: 16),
                label: Text(l10n.previewAction),
                style: OutlinedButton.styleFrom(
                  foregroundColor: tokens.textPrimary,
                  side: BorderSide(color: tokens.borderSubtle),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  textStyle: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.w600),
                ),
              ),

              // Action 2: Publish / Unpublish Toggle
              ElevatedButton.icon(
                onPressed: () => _togglePublishStatus(isPublished),
                icon: Icon(
                  isPublished ? Icons.check_circle_outline_rounded : Icons.rocket_launch_rounded,
                  size: 16,
                ),
                label: Text(
                  isPublished
                      ? (isTr ? "Yayından Al" : "Unpublish")
                      : (isTr ? "Hikayeyi Yayınla" : "Publish Story"),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isPublished ? tokens.surfaceElevated : tokens.statusSuccess,
                  foregroundColor: isPublished ? tokens.textSecondary : Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  textStyle: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.bold),
                ),
              ),

              // Action 3: New Chapter CTA
              ElevatedButton.icon(
                onPressed: () => _goToTextEditor(story, null, null),
                icon: const Icon(Icons.add_rounded, size: 18),
                label: Text(l10n.newChapter),
                style: ElevatedButton.styleFrom(
                  backgroundColor: tokens.accentSecondary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  textStyle: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          );

          if (isCompact) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                leading,
                const SizedBox(height: 10),
                actions,
              ],
            );
          }

          return Row(
            children: [
              Expanded(child: leading),
              const SizedBox(width: 12),
              actions,
            ],
          );
        },
      ),
    );
  }

  // --- 3. Content Body Router ---
  Widget _buildContentBody(
    BuildContext context,
    Map<String, dynamic> story,
    bool isPublished,
    bool isDark,
    AppLocalizations l10n,
  ) {
    final l10n = AppLocalizations.of(context)!;
    switch (_currentTab) {
      case 'overview':
        return _buildOverviewTab(context, story, isPublished, isDark, l10n);
      case 'chapters':
        return _buildChaptersTab(context, story, isDark, l10n);
      case 'world':
        return _buildWorldTab(context, story, isDark, l10n);
      case 'collaborators':
        return _buildCollaboratorsTab(context, story, isDark, l10n);
      case 'analytics':
        return _buildAnalyticsTab(context, story, isDark, l10n);
      case 'settings':
        return _buildSettingsTab(context, story, isDark, l10n);
      default:
        return _buildOverviewTab(context, story, isPublished, isDark, l10n);
    }
  }

  // ==========================================
  // TAB 1: OVERVIEW
  // ==========================================
  Widget _buildOverviewTab(
    BuildContext context,
    Map<String, dynamic> story,
    bool isPublished,
    bool isDark,
    AppLocalizations l10n,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final stats = story['stats'] as Map<String, dynamic>? ?? {};
    final String title = story['title'] ?? l10n.untitled;
    final String blurb = story['blurb'] ?? story['summary'] ?? "Hikaye açıklaması henüz eklenmemiş.";
    final rawCover = (story['coverUrl'] ?? story['img']) as String?;
    final String coverUrl = (rawCover != null &&
            rawCover.isNotEmpty &&
            rawCover.startsWith('http') &&
            !rawCover.contains('picsum.photos'))
        ? rawCover
        : "";
    final List<dynamic> categories = story['categories'] as List<dynamic>? ?? [story['category'] ?? "Genel"];

    final tokens = CodexTokens.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 36),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Hero Card
              Container(
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: tokens.surfaceCard,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: tokens.borderSubtle),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.04),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Cover with Upload Overlay
                    GestureDetector(
                      onTap: _updateCoverImage,
                      child: MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: Stack(
                          children: [
                            Container(
                              width: 170,
                              height: 250,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.35),
                                    blurRadius: 16,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(14),
                                child: CodexCachedImage.isValidUrl(coverUrl)
                                    ? CodexCachedImage(
                                        imageUrl: coverUrl,
                                        fit: BoxFit.cover,
                                        memCacheWidth: 340,
                                        errorWidget: Container(
                                          color: tokens.surfaceElevated,
                                          child: Center(
                                            child: Icon(Icons.broken_image_rounded, color: tokens.textMuted, size: 36),
                                          ),
                                        ),
                                      )
                                    : Container(
                                        color: tokens.surfaceElevated,
                                        child: Center(
                                          child: Icon(Icons.menu_book_rounded, color: tokens.textMuted, size: 36),
                                        ),
                                      ),
                              ),
                            ),
                            Positioned.fill(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Colors.black.withValues(alpha: 0.7),
                                    ],
                                  ),
                                ),
                                child: Align(
                                  alignment: Alignment.bottomCenter,
                                  child: Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(Icons.camera_alt_rounded, size: 14, color: Colors.white),
                                        const SizedBox(width: 6),
                                        Text(l10n.kapagiDegistir, style: GoogleFonts.outfit(
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            if (_isUploadingCover)
                              Positioned.fill(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.black54,
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: const Center(
                                    child: CircularProgressIndicator(color: Colors.white),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(width: 36),

                    // Info Details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: isPublished
                                      ? Colors.green.withValues(alpha: 0.15)
                                      : Colors.orange.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  isPublished ? l10n.published : l10n.draft,
                                  style: GoogleFonts.outfit(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    color: isPublished ? Colors.greenAccent : Colors.orangeAccent,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              if (story['isCompleted'] == true)
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.teal.withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(l10n.completed, style: GoogleFonts.outfit(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.tealAccent,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            title,
                            style: GoogleFonts.outfit(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : Colors.black87,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            blurb,
                            style: GoogleFonts.outfit(
                              fontSize: 14.5,
                              color: isDark ? Colors.white70 : Colors.black54,
                              height: 1.6,
                            ),
                            maxLines: 4,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 20),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: categories
                                .where((c) => c.toString() != 'Genel' && c.toString() != 'General')
                                .map((cat) => Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF6C5CE7).withValues(alpha: 0.12),
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(
                                          color: const Color(0xFF6C5CE7).withValues(alpha: 0.3),
                                        ),
                                      ),
                                      child: Text(
                                        CategoryHelper.getTranslatedCategory(context, cat.toString()),
                                        style: GoogleFonts.outfit(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: isDark ? const Color(0xFF9D8FFF) : const Color(0xFF5A4AD1),
                                        ),
                                      ),
                                    ))
                                .toList(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 36),

              // 2. Metrics & Analytics Grid
              Text(l10n.istatistiklerPerformans, style: GoogleFonts.outfit(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              const SizedBox(height: 16),
              LayoutBuilder(
                builder: (context, constraints) {
                  final crossAxisCount = constraints.maxWidth > 900 ? 6 : (constraints.maxWidth > 600 ? 3 : 2);
                  return GridView.count(
                    crossAxisCount: crossAxisCount,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: 1.35,
                    children: [
                      _buildMetricCard("Okunma", "${stats['views'] ?? 0}", Icons.visibility_rounded, const Color(0xFF00D2D3), isDark),
                      _buildMetricCard("Beğeni", "${stats['likes'] ?? 0}", Icons.favorite_rounded, const Color(0xFFFF6B6B), isDark),
                      _buildMetricCard("Kütüphane", "${stats['library'] ?? 0}", Icons.bookmark_rounded, const Color(0xFF54A0FF), isDark),
                      _buildMetricCard("Yorum", "${stats['comments'] ?? 0}", Icons.chat_bubble_rounded, const Color(0xFFFECA57), isDark),
                      _buildMetricCard("Kelime", "${stats['totalWords'] ?? 0}", Icons.text_fields_rounded, const Color(0xFF5F27CD), isDark),
                      _buildMetricCard("Bölüm", "${stats['chapters'] ?? 0}", Icons.layers_rounded, const Color(0xFF1DD1A1), isDark),
                    ],
                  );
                },
              ),

              const SizedBox(height: 36),

              // 3. Tip & Copyright Badges
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Author Tip Banner
                  Expanded(
                    flex: 3,
                    child: Container(
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: isDark
                              ? [const Color(0xFF6C5CE7).withValues(alpha: 0.18), const Color(0xFF0984E3).withValues(alpha: 0.15)]
                              : [const Color(0xFF6C5CE7).withValues(alpha: 0.08), const Color(0xFF0984E3).withValues(alpha: 0.06)],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: const Color(0xFF6C5CE7).withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFF6C5CE7).withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.lightbulb_rounded, color: Color(0xFF8C7CFF), size: 24),
                          ),
                          const SizedBox(width: 18),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(l10n.yazarTavsiyesi, style: GoogleFonts.outfit(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: isDark ? Colors.white : Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(l10n.bolumleriniziDuzenliAraliklarlaYayinlamak, style: GoogleFonts.outfit(
                                    fontSize: 13,
                                    color: isDark ? Colors.white70 : Colors.black54,
                                    height: 1.4,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: 20),

                  // Copyright Info
                  Expanded(
                    flex: 2,
                    child: Container(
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
                          Text(l10n.copyrightsLabel, style: GoogleFonts.outfit(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: CodexTokens.of(context).textPrimary,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildCopyrightBadge(story['copyright'], isDark, l10n),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricCard(String label, String value, IconData icon, Color color, bool isDark) {
    final tokens = CodexTokens.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: tokens.surfaceCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: tokens.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 16),
              ),
              const Spacer(),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: GoogleFonts.outfit(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: GoogleFonts.outfit(
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
              color: isDark ? Colors.white38 : Colors.black45,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCopyrightBadge(String? copyrightId, bool isDark, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    final normId = _normalizeCopyright(copyrightId);
    String label = l10n.allRightsReserved;
    IconData icon = Icons.copyright_rounded;
    Color color = const Color(0xFF54A0FF);

    if (normId == 'publicDomain') {
      label = l10n.publicDomain;
      icon = Icons.public_rounded;
      color = const Color(0xFF1DD1A1);
    } else if (normId == 'creativeCommonsAttribution') {
      label = l10n.creativeCommonsAttribution;
      icon = Icons.copyright_rounded;
      color = const Color(0xFFFECA57);
    } else if (normId == 'creativeCommonsNonCommercial') {
      label = l10n.creativeCommonsNonCommercial;
      icon = Icons.copyright_rounded;
      color = const Color(0xFFFF6B6B);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: GoogleFonts.outfit(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: isDark ? color.withValues(alpha: 0.95) : color,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // TAB 2: CHAPTERS
  // ==========================================
  Widget _buildChaptersTab(
    BuildContext context,
    Map<String, dynamic> story,
    bool isDark,
    AppLocalizations l10n,
  ) {
    final l10n = AppLocalizations.of(context)!;
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('chapters')
          .orderBy('publishedDate', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        final tokens = CodexTokens.of(context);
        if (!snapshot.hasData) {
          return const Padding(
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 36),
            child: ChapterListSkeleton(count: 6),
          );
        }

        final chapters = snapshot.data!.docs;
        final currentDrafts = _drafts;

        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 36),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1180),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Title & Add Button
                  Row(
                    children: [
                      Text(l10n.bolumlerChapterslength(chapters.length), style: GoogleFonts.outfit(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      const Spacer(),
                      ElevatedButton.icon(
                        onPressed: () => _goToTextEditor(story, null, null),
                        icon: const Icon(Icons.add_rounded, size: 18),
                        label: Text(l10n.yeniBolumYaz),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6C5CE7),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          textStyle: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Local Drafts Section (if any)
                  if (currentDrafts.isNotEmpty) ...[
                    _buildLocalDraftsCard(story, isDark, l10n),
                    const SizedBox(height: 24),
                  ],

                  // Chapter Table or Empty State
                  if (chapters.isEmpty && currentDrafts.isEmpty)
                    Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 80),
                        child: Column(
                          children: [
                            Icon(Icons.auto_stories_outlined, size: 64, color: isDark ? Colors.white24 : Colors.black26),
                            const SizedBox(height: 16),
                            Text(l10n.henuzYayinlanmisVeyaKayitli, style: GoogleFonts.outfit(
                                fontSize: 16,
                                color: isDark ? Colors.white54 : Colors.black54,
                              ),
                            ),
                            const SizedBox(height: 20),
                            ElevatedButton.icon(
                              onPressed: () => _goToTextEditor(story, null, null),
                              icon: const Icon(Icons.edit_note_rounded),
                              label: Text(l10n.ilkBolumuYaz),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF6C5CE7),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    Container(
                      decoration: BoxDecoration(
                        color: tokens.surfaceCard,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: tokens.borderSubtle),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.03),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Table(
                          columnWidths: const {
                            0: FixedColumnWidth(60),
                            1: FlexColumnWidth(4),
                            2: FixedColumnWidth(120),
                            3: FixedColumnWidth(110),
                            4: FixedColumnWidth(100),
                            5: FixedColumnWidth(120),
                          },
                          children: [
                            // Table Header
                            TableRow(
                              decoration: BoxDecoration(
                                color: isDark ? Colors.white.withValues(alpha: 0.03) : Colors.grey.shade50,
                                border: Border(
                                  bottom: BorderSide(
                                    color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.06),
                                  ),
                                ),
                              ),
                              children: [
                                _buildTableHeaderCell("#", isDark),
                                _buildTableHeaderCell("Bölüm Başlığı", isDark),
                                _buildTableHeaderCell("Durum", isDark),
                                _buildTableHeaderCell("Kelime", isDark),
                                _buildTableHeaderCell("Okunma", isDark),
                                _buildTableHeaderCell("İşlemler", isDark),
                              ],
                            ),
                            // Table Rows
                            ...List.generate(chapters.length, (index) {
                              final doc = chapters[index];
                              final data = doc.data() as Map<String, dynamic>;
                              final chapterNumber = chapters.length - index;
                              final isLast = index == chapters.length - 1;

                              return TableRow(
                                decoration: BoxDecoration(
                                  border: isLast
                                      ? null
                                      : Border(
                                          bottom: BorderSide(
                                            color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.black.withValues(alpha: 0.04),
                                          ),
                                        ),
                                ),
                                children: [
                                  _buildTableCell(Text("$chapterNumber", style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: Colors.grey))),
                                  _buildTableCell(
                                    Row(
                                      children: [
                                        if (data['audioUrl'] != null)
                                          Padding(
                                            padding: const EdgeInsets.only(right: 8),
                                            child: Container(
                                              padding: const EdgeInsets.all(4),
                                              decoration: BoxDecoration(
                                                color: Colors.blue.withValues(alpha: 0.15),
                                                borderRadius: BorderRadius.circular(6),
                                              ),
                                              child: const Icon(Icons.mic_rounded, size: 14, color: Colors.blueAccent),
                                            ),
                                          ),
                                        Expanded(
                                          child: Text(
                                            data['title'] ?? "Başlıksız",
                                            style: GoogleFonts.outfit(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14,
                                              color: isDark ? Colors.white : Colors.black87,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  _buildTableCell(_buildChapterStatusBadge(data['status'] ?? "draft", isDark)),
                                  _buildTableCell(Text("${data['wordCount'] ?? 0} kelime", style: GoogleFonts.outfit(fontSize: 13, color: Colors.grey))),
                                  _buildTableCell(Text("${data['views'] ?? 0}", style: GoogleFonts.outfit(fontSize: 13, color: Colors.grey))),
                                  _buildTableCell(
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          icon: const Icon(Icons.edit_outlined, size: 18, color: Color(0xFF6C5CE7)),
                                          tooltip: l10n.editAudioChapter,
                                          onPressed: () => _goToTextEditor(story, data, doc.id),
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.delete_outline_rounded, size: 18, color: Colors.redAccent),
                                          tooltip: l10n.deleteChapter,
                                          onPressed: () => _deleteChapter(doc.id, data['wordCount'] ?? 0),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              );
                            }),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTableHeaderCell(String text, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Text(
        text,
        style: GoogleFonts.outfit(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: isDark ? Colors.white54 : Colors.black54,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildTableCell(Widget child) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Align(alignment: Alignment.centerLeft, child: child),
    );
  }

  Widget _buildChapterStatusBadge(String status, bool isDark) {
    final isPublished = status == 'published';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isPublished ? Colors.green.withValues(alpha: 0.12) : Colors.orange.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: isPublished ? Colors.greenAccent.withValues(alpha: 0.4) : Colors.orangeAccent.withValues(alpha: 0.4),
          width: 0.8,
        ),
      ),
      child: Text(
        isPublished ? l10n.published : l10n.draft,
        style: GoogleFonts.outfit(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: isPublished ? Colors.greenAccent : Colors.orangeAccent,
        ),
      ),
    );
  }

  Widget _buildLocalDraftsCard(Map<String, dynamic> story, bool isDark, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1B28) : const Color(0xFFFFF9E6),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.amber.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () => setState(() => _isDraftsExpanded = !_isDraftsExpanded),
            borderRadius: BorderRadius.circular(14),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              child: Row(
                children: [
                  const Icon(Icons.edit_note_rounded, color: Colors.amber, size: 20),
                  const SizedBox(width: 12),
                  Text(
                    "Yerel Taslaklar (${_drafts.length})",
                    style: GoogleFonts.outfit(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    _isDraftsExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                    color: Colors.grey,
                  ),
                ],
              ),
            ),
          ),
          if (_isDraftsExpanded)
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              itemCount: _drafts.length,
              separatorBuilder: (_, __) => Divider(height: 1, color: Colors.amber.withValues(alpha: 0.2)),
              itemBuilder: (context, index) {
                final draft = _drafts[index];
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    (draft['title'] as String?)?.isNotEmpty == true ? draft['title'] : "Başlıksız Taslak",
                    style: GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 13.5),
                  ),
                  subtitle: Text(l10n.yazmayaDevamEtmekIcin, style: GoogleFonts.outfit(fontSize: 11.5, color: Colors.grey),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, size: 16, color: Colors.amber),
                        onPressed: () => _goToTextEditor(story, null, draft['chapterId']),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline, size: 16, color: Colors.redAccent),
                        onPressed: () async {
                          await HiveCacheService.deleteChapterDraft(widget.storyId, draft['chapterId']);
                          _loadDrafts();
                        },
                      ),
                    ],
                  ),
                  onTap: () => _goToTextEditor(story, null, draft['chapterId']),
                );
              },
            ),
        ],
      ),
    );
  }

  // ==========================================
  // TAB 3: STORY WORLD
  // ==========================================
  Widget _buildWorldTab(
    BuildContext context,
    Map<String, dynamic> story,
    bool isDark,
    AppLocalizations l10n,
  ) {
    final l10n = AppLocalizations.of(context)!;
    return DefaultTabController(
      length: 6,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            decoration: BoxDecoration(
              color: CodexTokens.of(context).surfaceCard,
              border: Border(
                bottom: BorderSide(color: CodexTokens.of(context).borderSubtle),
              ),
            ),
            child: TabBar(
              isScrollable: true,
              dividerColor: Colors.transparent,
              indicatorColor: const Color(0xFF6C5CE7),
              labelColor: isDark ? Colors.white : Colors.black87,
              unselectedLabelColor: Colors.grey,
              labelStyle: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 13),
              tabs: [
                Tab(text: l10n.charactersTab),
                Tab(text: l10n.glossaryTab),
                Tab(text: l10n.timelineTab),
                Tab(text: l10n.factionsTab),
                Tab(text: l10n.mapTab),
                Tab(text: l10n.relationsTab),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                CharactersTab(storyId: widget.storyId, isAuthor: true, searchQuery: ""),
                GlossaryTab(storyId: widget.storyId, isAuthor: true, searchQuery: ""),
                TimelineTab(storyId: widget.storyId, isAuthor: true, searchQuery: ""),
                FactionsTab(storyId: widget.storyId, isAuthor: true, searchQuery: ""),
                WorldMapTab(storyId: widget.storyId, isAuthor: true),
                CharacterRelationMap(storyId: widget.storyId, isAuthor: true),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // TAB 4: COLLABORATORS
  // ==========================================
  Widget _buildCollaboratorsTab(
    BuildContext context,
    Map<String, dynamic> story,
    bool isDark,
    AppLocalizations l10n,
  ) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 36),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: CollaboratorsSection(
            storyId: widget.storyId,
            coAuthorIds: List<String>.from(story['coAuthorIds'] ?? []),
            authorId: story['authorId'] ?? '',
            currentUserId: currentUserId,
          ),
        ),
      ),
    );
  }

  // ==========================================
  // TAB 5: ANALYTICS
  // ==========================================
  Widget _buildAnalyticsTab(
    BuildContext context,
    Map<String, dynamic> story,
    bool isDark,
    AppLocalizations l10n,
  ) {
    final l10n = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 36),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Derinlemesine Analiz",
                style: GoogleFonts.outfit(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              const SizedBox(height: 6),
              Text(l10n.okuyucuKitleniziEtkilesimleriVe, style: GoogleFonts.outfit(
                  fontSize: 14,
                  color: isDark ? Colors.white54 : Colors.black54,
                ),
              ),
              const SizedBox(height: 28),
              AnalyticsCard(
                storyId: widget.storyId,
                storyStats: () {
                  final stats = Map<String, dynamic>.from(story['stats'] as Map? ?? {});
                  for (final k in const ['isOriginal', 'isPaid', 'customChapterPrice', 'freeChapters', 'coinsEarned', 'unlockedCount']) {
                    if (story.containsKey(k)) stats[k] = story[k];
                  }
                  return stats;
                }(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _normalizeCopyright(dynamic value) {
    if (value == null) return 'allRightsReserved';
    final s = value.toString().trim().toLowerCase();
    if (s == 'publicdomain' || s.contains('kamu malı') || s.contains('public domain')) return 'publicDomain';
    if (s == 'creativecommonsattribution' || s.contains('cc-by') || s.contains('attribution')) return 'creativeCommonsAttribution';
    if (s == 'creativecommonsnoncommercial' || s.contains('cc-nc') || s.contains('gayri ticari') || s.contains('non-commercial') || s.contains('noncommercial')) return 'creativeCommonsNonCommercial';
    return 'allRightsReserved';
  }

  // ==========================================
  // TAB 6: SETTINGS
  // ==========================================
  Widget _buildSettingsTab(
    BuildContext context,
    Map<String, dynamic> story,
    bool isDark,
    AppLocalizations l10n,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final titleController = _settingsTitleController;
    final blurbController = _settingsBlurbController;
    String selectedCategory = story['category'] ?? "Genel";
    String selectedCopyright = _normalizeCopyright(story['copyright']);
    bool isCompleted = story['isCompleted'] == true;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 36),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(l10n.hikayeAyarlariMetaVerileri, style: GoogleFonts.outfit(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  const Spacer(),
                  OutlinedButton.icon(
                    onPressed: () => _showFullEditModal(story),
                    icon: const Icon(Icons.tune_rounded, size: 16),
                    label: Text(l10n.gelismisDuzenleyici),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF6C5CE7),
                      side: const BorderSide(color: Color(0xFF6C5CE7)),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      textStyle: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),

              // Form Container
              Container(
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: CodexTokens.of(context).surfaceCard,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: CodexTokens.of(context).borderSubtle),
                ),
                child: StatefulBuilder(
                  builder: (context, setFormState) {
                    final List<String> categories = [
                      "Genel", "Bilim Kurgu", "Fantastik", "Romantik", "Korku",
                      "Macera", "Polisiye", "Mizah", "Şiir", "Dram", "Tarih",
                      "Aksiyon", "Gerilim", "Genç Kurgu", "Gizem", "Paranormal",
                      "Hayran Kurgu", "Klasik"
                    ];
                    if (selectedCategory.isNotEmpty && !categories.contains(selectedCategory)) {
                      categories.add(selectedCategory);
                    }
                    final currentCategory = categories.contains(selectedCategory) ? selectedCategory : categories.first;

                    final validCopyrights = ['allRightsReserved', 'publicDomain', 'creativeCommonsAttribution', 'creativeCommonsNonCommercial'];
                    final currentCopyright = validCopyrights.contains(selectedCopyright) ? selectedCopyright : 'allRightsReserved';

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.basicInfo, style: GoogleFonts.outfit(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Title
                        _buildFormTextField("Hikaye Başlığı", titleController, isDark),
                        const SizedBox(height: 20),

                        // Blurb
                        _buildFormTextField("Kısa Açıklama (Sinopsis / Blurb)", blurbController, isDark, maxLines: 4),
                        const SizedBox(height: 20),

                        // Category Dropdown
                        Text(l10n.anaKategori, style: GoogleFonts.outfit(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white60 : Colors.black54,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            color: isDark ? Colors.black.withValues(alpha: 0.25) : Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: isDark ? Colors.white10 : Colors.black12,
                            ),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: currentCategory,
                              isExpanded: true,
                              dropdownColor: isDark ? const Color(0xFF1A1B28) : Colors.white,
                              items: categories.map((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(value, style: GoogleFonts.outfit(color: isDark ? Colors.white : Colors.black87)),
                                );
                              }).toList(),
                              onChanged: (newValue) {
                                if (newValue != null) {
                                  setFormState(() => selectedCategory = newValue);
                                }
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Copyright Dropdown
                        Text(l10n.telifHakkiLisansi, style: GoogleFonts.outfit(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white60 : Colors.black54,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            color: isDark ? Colors.black.withValues(alpha: 0.25) : Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: isDark ? Colors.white10 : Colors.black12,
                            ),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: currentCopyright,
                              isExpanded: true,
                              dropdownColor: isDark ? const Color(0xFF1A1B28) : Colors.white,
                              items: [
                                DropdownMenuItem(value: 'allRightsReserved', child: Text(l10n.allRightsReserved, style: GoogleFonts.outfit(color: isDark ? Colors.white : Colors.black87))),
                                DropdownMenuItem(value: 'publicDomain', child: Text(l10n.publicDomain, style: GoogleFonts.outfit(color: isDark ? Colors.white : Colors.black87))),
                                DropdownMenuItem(value: 'creativeCommonsAttribution', child: Text(l10n.creativeCommonsAttribution, style: GoogleFonts.outfit(color: isDark ? Colors.white : Colors.black87))),
                                DropdownMenuItem(value: 'creativeCommonsNonCommercial', child: Text(l10n.creativeCommonsNonCommercial, style: GoogleFonts.outfit(color: isDark ? Colors.white : Colors.black87))),
                              ],
                              onChanged: (newValue) {
                                if (newValue != null) {
                                  setFormState(() => selectedCopyright = newValue);
                                }
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Completion Switch
                        SwitchListTile(
                          title: Text(l10n.hikayeTamamlandiMi, style: GoogleFonts.outfit(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: isDark ? Colors.white : Colors.black87,
                            ),
                          ),
                          subtitle: Text(l10n.hikayenizTamamlandiysaBuSecenegi, style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey),
                          ),
                          value: isCompleted,
                          activeThumbColor: const Color(0xFF10B981),
                          contentPadding: EdgeInsets.zero,
                          onChanged: (val) => setFormState(() => isCompleted = val),
                        ),
                        const SizedBox(height: 28),

                        // Save Button
                        Align(
                          alignment: Alignment.centerRight,
                          child: ElevatedButton(
                            onPressed: _isSavingSettings
                                ? null
                                : () async {
                                    setFormState(() => _isSavingSettings = true);
                                    await _updateStoryDetailsInFirestore({
                                      'title': titleController.text.trim(),
                                      'blurb': blurbController.text.trim(),
                                      'category': selectedCategory,
                                      'copyright': selectedCopyright,
                                      'isCompleted': isCompleted,
                                    });
                                    setFormState(() => _isSavingSettings = false);
                                  },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF6C5CE7),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              textStyle: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 13.5),
                            ),
                            child: _isSavingSettings
                                ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                                : Text(l10n.saveChanges),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              const SizedBox(height: 36),

              // Danger Zone
              Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.04),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.red.withValues(alpha: 0.2)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.warning_amber_rounded, color: Colors.redAccent, size: 30),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l10n.deleteStoryPermanently, style: GoogleFonts.outfit(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.redAccent,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(l10n.deleteStoryPermanentlyDesc, style: GoogleFonts.outfit(
                              fontSize: 13,
                              color: Colors.redAccent.withValues(alpha: 0.8),
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: _deleteEntireStory,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        textStyle: GoogleFonts.outfit(fontWeight: FontWeight.bold),
                      ),
                      child: Text(l10n.hikayeyiSil1),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFormTextField(String label, TextEditingController controller, bool isDark, {int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.outfit(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white60 : Colors.black54,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          maxLines: maxLines,
          style: GoogleFonts.outfit(color: isDark ? Colors.white : Colors.black87, fontSize: 14),
          decoration: InputDecoration(
            filled: true,
            fillColor: isDark ? Colors.black.withValues(alpha: 0.25) : Colors.grey.shade100,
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
            contentPadding: const EdgeInsets.all(14),
          ),
        ),
      ],
    );
  }

  // ==========================================
  // ACTION HANDLERS
  // ==========================================
  void _previewStory(Map<String, dynamic> story) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (c) => WebStoryDetailScreen(
          storyId: widget.storyId,
          storyTitle: story['title'] ?? "",
          imageUrl: story['coverUrl'] ?? story['img'] ?? "",
        ),
      ),
    );
  }

  Future<void> _togglePublishStatus(bool currentStatus) async {
      final l10n = AppLocalizations.of(context)!;
    if (!currentStatus) {
      final confirm = await showDialog<bool>(
            context: context,
            builder: (c) => AlertDialog(
              title: Text(l10n.hikayeYayinlansinMi),
              content: Text(l10n.hikayenizOkuyucularaGorunurHale),
              actions: [
                TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l10n.editorPicksCancel)),
                ElevatedButton(
                  onPressed: () => Navigator.pop(c, true),
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF10B981), foregroundColor: Colors.white),
                  child: const Text("YAYINLA"),
                ),
              ],
            ),
          ) ??
          false;
      if (!confirm) return;
    }

    try {
      await FirebaseFirestore.instance.collection('stories').doc(widget.storyId).update({
        'isPublished': !currentStatus,
        if (!currentStatus) 'publishedDate': FieldValue.serverTimestamp(),
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(currentStatus ? "Hikaye taslağa alındı" : "Hikaye başarıyla yayınlandı!"),
            backgroundColor: currentStatus ? Colors.orange : Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.error(e.toString()))));
    }
  }

  Future<void> _updateCoverImage() async {
    try {
      final XFile? file = await _picker.pickImage(source: ImageSource.gallery, maxWidth: 1000, imageQuality: 88);
      if (file == null) return;

      setState(() => _isUploadingCover = true);

      String path = "story_covers/${widget.storyId}_${DateTime.now().millisecondsSinceEpoch}.jpg";
      final ref = FirebaseStorage.instance.ref().child(path);

      if (kIsWeb) {
        final bytes = await file.readAsBytes();
        await ref.putData(bytes, SettableMetadata(contentType: 'image/jpeg'));
      } else {
        await ref.putFile(File(file.path));
      }

      String url = await ref.getDownloadURL();

      await FirebaseFirestore.instance.collection('stories').doc(widget.storyId).update({
        'coverUrl': url,
        'img': url,
      });

      if (mounted) {
          final l10n = AppLocalizations.of(context)!;
        setState(() => _isUploadingCover = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.updated), backgroundColor: Colors.green));
      }
    } catch (e) {
      debugPrint("Cover upload error: $e");
      if (mounted) {
          final l10n = AppLocalizations.of(context)!;
        setState(() => _isUploadingCover = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.error(e.toString())), backgroundColor: Colors.red));
      }
    }
  }

  void _goToTextEditor(Map<String, dynamic> story, Map<String, dynamic>? chapter, String? chapterId) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (c) => WebStoryEditorScreen(
          storyData: story,
          chapterData: chapter ?? {"title": "", "content": ""},
          isEditing: chapterId != null,
          storyId: widget.storyId,
          chapterId: chapterId,
        ),
      ),
    );

    _loadDrafts();

    if (result != null && result is Map) {
      if (result['action'] == 'save') {
        _saveChapter(result as Map<String, dynamic>, chapterId);
      }
    }
  }

  Future<void> _saveChapter(Map<String, dynamic> data, String? id) async {
    final String content = data["content"] ?? "";
    int wc = content.trim().isEmpty ? 0 : content.trim().split(RegExp(r'\s+')).length;

    final chapterRef = FirebaseFirestore.instance.collection('stories').doc(widget.storyId).collection('chapters');

    final Map<String, dynamic> chapterData = {
      "title": data["title"],
      "content": content,
      "wordCount": wc,
      "status": data["status"],
      if (data.containsKey('audioUrl')) "audioUrl": data['audioUrl'],
      if (data.containsKey('hasPoll')) "hasPoll": data['hasPoll'],
      if (data.containsKey('pollQuestion')) "pollQuestion": data['pollQuestion'],
      if (data.containsKey('pollOptions')) "pollOptions": data['pollOptions'],
    };

    String targetChapterId;
    if (id != null) {
      targetChapterId = id;
      // Update
      final old = await chapterRef.doc(id).get();
      int diff = wc - ((old.data()?['wordCount'] as num?)?.toInt() ?? 0);

      await chapterRef.doc(id).update(chapterData);

      if (diff != 0) {
        await FirebaseFirestore.instance.collection('stories').doc(widget.storyId).update({
          'stats.totalWords': FieldValue.increment(diff),
        });
      }
    } else {
      // Create
      chapterData["publishedDate"] = Timestamp.now();
      chapterData["likes"] = 0;
      chapterData["comments"] = 0;
      chapterData["views"] = 0;

      final newDoc = await chapterRef.add(chapterData);
      targetChapterId = newDoc.id;

      await FirebaseFirestore.instance.collection('stories').doc(widget.storyId).update({
        'stats.chapters': FieldValue.increment(1),
        'stats.totalWords': FieldValue.increment(wc),
      });

      // Aggregation for user stats
      await FirebaseFirestore.instance.collection('users').doc(currentUserId).update({
        'stats.chapters': FieldValue.increment(1),
      });

      // Notify readers if published
      if (widget.isPublished) {
        final user = FirebaseAuth.instance.currentUser;
        NotificationService.notifySubscribersOfNewChapter(
          storyId: widget.storyId,
          storyTitle: widget.storyData['title'] ?? "Hikaye",
          chapterId: newDoc.id,
          chapterTitle: data["title"] ?? "Yeni Bölüm",
          authorName: user?.displayName ?? "Yazar",
          authorImg: user?.photoURL,
        );
      }
    }

    // Sürüm geçmişi: kaydedilen her hâl otomatik olarak saklanır.
    await ChapterVersionService.instance.snapshot(
      storyId: widget.storyId,
      chapterId: targetChapterId,
      title: (data["title"] as String?) ?? '',
      content: content,
      status: (data["status"] as String?) ?? '',
      baseContent: id != null ? data['originalContent'] as String? : null,
      baseTitle: data['originalTitle'] as String?,
      source: (data['versionSource'] as String?) ?? 'save',
    );

    // Karar / Tahmin Anketi Senkronizasyonu
    if (data['hasPoll'] == true && (data['pollQuestion'] as String?)?.trim().isNotEmpty == true) {
      await CommunityPollService.instance.createOrUpdatePoll(
        storyId: widget.storyId,
        chapterId: targetChapterId,
        question: data['pollQuestion'],
        options: List<String>.from(data['pollOptions'] ?? []),
      );
    } else if (data['hasPoll'] == false && id != null) {
      await CommunityPollService.instance.deletePoll(
        storyId: widget.storyId,
        chapterId: id,
      );
    }

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.bolumKaydedildi), backgroundColor: Colors.green));
    }
  }

  Future<void> _deleteChapter(String chapterId, int wordCount) async {
      final l10n = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
          context: context,
          builder: (c) => AlertDialog(
            title: Text(l10n.deleteChapter),
            content: Text(l10n.buBolumuSilmekIstediginize),
            actions: [
              TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l10n.editorPicksCancel)),
              ElevatedButton(
                onPressed: () => Navigator.pop(c, true),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, foregroundColor: Colors.white),
                child: Text(l10n.editorPicksDeleteButton),
              ),
            ],
          ),
        ) ??
        false;

    if (!confirm) return;

    try {
      await FirebaseFirestore.instance.collection('stories').doc(widget.storyId).collection('chapters').doc(chapterId).delete();

      await FirebaseFirestore.instance.collection('stories').doc(widget.storyId).update({
        'stats.chapters': FieldValue.increment(-1),
        'stats.totalWords': FieldValue.increment(-wordCount),
      });

      await FirebaseFirestore.instance.collection('users').doc(currentUserId).update({
        'stats.chapters': FieldValue.increment(-1),
      });

      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.bolumSilindi)));
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.error(e.toString()))));
    }
  }

  void _showFullEditModal(Map<String, dynamic> story) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => EditStoryModal(
        storyData: story,
        storyId: widget.storyId,
        onUpdate: (updates) async {
          Navigator.pop(ctx);
          await _updateStoryDetailsInFirestore(updates);
        },
      ),
    );
  }

  Future<void> _updateStoryDetailsInFirestore(Map<String, dynamic> updates) async {
    final l10n = AppLocalizations.of(context)!;
    if (updates.containsKey('title')) {
      updates["title_lowercase"] = updates["title"].toString().toLowerCase();
      updates["keywords"] = FirestoreHelper.generateKeywords(updates["title"]);
    }

    try {
      await FirebaseFirestore.instance.collection('stories').doc(widget.storyId).update(updates);
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.updated), backgroundColor: Colors.green));
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.error(e.toString())), backgroundColor: Colors.red));
    }
  }

  Future<void> _deleteEntireStory() async {
    final l10n = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
          context: context,
          builder: (ctx) {
            final tokens = CodexTokens.of(ctx);
            return AlertDialog(
              backgroundColor: tokens.surfaceCard,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: tokens.borderSubtle),
              ),
              title: Text(
                l10n.deleteStoryQuestion,
                style: GoogleFonts.outfit(color: tokens.statusDanger, fontWeight: FontWeight.bold),
              ),
              content: Text(
                l10n.deleteStoryWarning,
                style: GoogleFonts.outfit(color: tokens.textSecondary),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: Text(l10n.cancel.toUpperCase(), style: GoogleFonts.outfit(color: tokens.textSecondary)),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.pop(ctx, true),
                  style: ElevatedButton.styleFrom(backgroundColor: tokens.statusDanger, foregroundColor: Colors.white),
                  child: Text(l10n.yesDelete),
                ),
              ],
            );
          },
        ) ??
        false;

    if (!confirm) return;

    try {
      await StoryService.instance.deleteStory(widget.storyId);
      if (mounted) {
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.error(e.toString()))));
    }
  }
}
