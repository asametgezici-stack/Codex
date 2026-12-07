import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/services/app_config_service.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../skeleton/skeleton_loaders.dart';

class AdminConfigTab extends StatelessWidget {
  final bool isUploadingLogo;
  final VoidCallback onPickLogo;
  final VoidCallback onResetLogo;
  final Function(String, dynamic) onUpdateGeneral;

  const AdminConfigTab({
    super.key,
    required this.isUploadingLogo,
    required this.onPickLogo,
    required this.onResetLogo,
    required this.onUpdateGeneral,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance.collection('app_config').doc('general').snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const SearchResultSkeleton();
        Map<String, dynamic> data = snapshot.data!.exists ? (snapshot.data!.data() as Map<String, dynamic>) : {};
        double currentLogoSize = (data['logoSize'] as num?)?.toDouble().clamp(24.0, 56.0) ?? 40.0;
        Color currentPrimary = AppConfig.hexToColor(data['primaryColor'] ?? "#FFA500");
        String? currentLogoUrl = data['logoUrl'];

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(l10n.appearanceLogo, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Container(
                          padding: const EdgeInsets.all(4),
                          color: Colors.grey.withValues(alpha: 0.1),
                          child: currentLogoUrl != null
                              ? Image.network(currentLogoUrl, height: 50)
                              : Image.asset('assets/images/logo.png', height: 50)),
                      const SizedBox(width: 20),
                      Text(l10n.currentLogo),
                    ]),
                    const SizedBox(height: 10),
                    Row(children: [
                      ElevatedButton.icon(
                          onPressed: isUploadingLogo ? null : onPickLogo,
                          icon: const Icon(Icons.upload),
                          label: Text(l10n.uploadLogo)),
                      const SizedBox(width: 10),
                      TextButton(onPressed: onResetLogo, child: Text(l10n.varsayilan, style: const TextStyle(color: Colors.red))),
                    ]),
                    const Divider(),
                    Text(l10n.logoBoyutu(currentLogoSize.toInt())),
                    Slider(
                        value: currentLogoSize,
                        min: 24,
                        max: 56,
                        activeColor: currentPrimary,
                        onChanged: (val) => onUpdateGeneral('logoSize', val)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            _AdminPlatformControlsCard(
              data: data,
              primaryColor: currentPrimary,
              onUpdateGeneral: onUpdateGeneral,
            ),
            const SizedBox(height: 10),
            _AdminHomeSectionsCard(primaryColor: currentPrimary),
            const SizedBox(height: 10),
            _AdminAdConfigCard(
              data: data,
              primaryColor: currentPrimary,
              onUpdateGeneral: onUpdateGeneral,
            ),
            const SizedBox(height: 50),
          ],
        );
      },
    );
  }
}

class _AdminPlatformControlsCard extends StatefulWidget {
  final Map<String, dynamic> data;
  final Color primaryColor;
  final Function(String, dynamic) onUpdateGeneral;

  const _AdminPlatformControlsCard({
    required this.data,
    required this.primaryColor,
    required this.onUpdateGeneral,
  });

  @override
  State<_AdminPlatformControlsCard> createState() =>
      _AdminPlatformControlsCardState();
}

class _AdminPlatformControlsCardState extends State<_AdminPlatformControlsCard> {
  late final TextEditingController _maintenanceMsgController;
  bool _savingMaint = false;

  @override
  void initState() {
    super.initState();
    _maintenanceMsgController = TextEditingController(
      text: (widget.data['maintenanceMessage'] ?? '').toString(),
    );
  }

  @override
  void didUpdateWidget(covariant _AdminPlatformControlsCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.data['maintenanceMessage'] !=
            widget.data['maintenanceMessage'] &&
        !_maintenanceMsgController.selection.isValid) {
      _maintenanceMsgController.text =
          (widget.data['maintenanceMessage'] ?? '').toString();
    }
  }

  @override
  void dispose() {
    _maintenanceMsgController.dispose();
    super.dispose();
  }

  Future<void> _saveMaintenanceMessage() async {
    setState(() => _savingMaint = true);
    try {
      await FirebaseFirestore.instance
          .collection('app_config')
          .doc('general')
          .set(
        {'maintenanceMessage': _maintenanceMsgController.text.trim()},
        SetOptions(merge: true),
      );
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.ayarlarBasariylaKaydedildi),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${l10n.birHataOlustu}: $e'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _savingMaint = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bool maintenanceEnabled = widget.data['maintenanceMode'] == true;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.gelismisOzellikler,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.appleSignInAdminTitle),
              subtitle: Text(l10n.appleSignInAdminSubtitle),
              value: widget.data['isAppleAuthEnabled'] ?? false,
              activeThumbColor: widget.primaryColor,
              onChanged: (val) => widget.onUpdateGeneral('isAppleAuthEnabled', val),
            ),
            const Divider(),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                l10n.webAdminConfigMaintenanceMode,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: maintenanceEnabled ? Colors.redAccent : null,
                ),
              ),
              value: maintenanceEnabled,
              activeThumbColor: Colors.redAccent,
              onChanged: (val) => widget.onUpdateGeneral('maintenanceMode', val),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _maintenanceMsgController,
                    decoration: InputDecoration(
                      hintText: l10n.webAdminMaintenanceMsgPlaceholder,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _savingMaint ? null : _saveMaintenanceMessage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: widget.primaryColor,
                    foregroundColor: Colors.white,
                  ),
                  child: _savingMaint
                      ? const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: Colors.white),
                        )
                      : Text(l10n.editorPicksSave),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AdminAdConfigCard extends StatefulWidget {
  final Map<String, dynamic> data;
  final Color primaryColor;
  final Function(String, dynamic) onUpdateGeneral;

  const _AdminAdConfigCard({
    required this.data,
    required this.primaryColor,
    required this.onUpdateGeneral,
  });

  @override
  State<_AdminAdConfigCard> createState() => _AdminAdConfigCardState();
}

class _AdminAdConfigCardState extends State<_AdminAdConfigCard> {
  late final TextEditingController _titleController;
  late final TextEditingController _descController;
  late final TextEditingController _imgUrlController;
  late final TextEditingController _targetUrlController;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.data['adBannerTitle'] ?? '');
    _descController = TextEditingController(text: widget.data['adBannerDescription'] ?? '');
    _imgUrlController = TextEditingController(text: widget.data['adBannerImageUrl'] ?? '');
    _targetUrlController = TextEditingController(text: widget.data['adBannerTargetUrl'] ?? '');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _imgUrlController.dispose();
    _targetUrlController.dispose();
    super.dispose();
  }

  Future<void> _saveAdSettings() async {
    setState(() => _isSaving = true);
    try {
      await FirebaseFirestore.instance.collection('app_config').doc('general').set({
        'adBannerTitle': _titleController.text.trim(),
        'adBannerDescription': _descController.text.trim(),
        'adBannerImageUrl': _imgUrlController.text.trim(),
        'adBannerTargetUrl': _targetUrlController.text.trim(),
      }, SetOptions(merge: true));

      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.ayarlarBasariylaKaydedildi),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${l10n.birHataOlustu}: $e'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bool adsEnabled = widget.data['adsEnabled'] ?? true;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.orange.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.campaign_rounded, color: Colors.orange, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.reklamYonetimi,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      Text(
                        l10n.reklamYonetimiAciklama,
                        style: TextStyle(fontSize: 12, color: isDark ? Colors.grey[400] : Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.reklamlariEtkinlestir, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(l10n.reklamlariEtkinlestirAciklama),
              value: adsEnabled,
              activeThumbColor: widget.primaryColor,
              onChanged: (val) => widget.onUpdateGeneral('adsEnabled', val),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.ozelSponsorBannerAyarlari,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: l10n.bannerBaslik,
                hintText: l10n.ornekBannerBaslik,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                prefixIcon: const Icon(Icons.title, size: 20),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _descController,
              decoration: InputDecoration(
                labelText: l10n.bannerAciklama,
                hintText: l10n.ornekBannerAciklama,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                prefixIcon: const Icon(Icons.notes, size: 20),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _imgUrlController,
              decoration: InputDecoration(
                labelText: l10n.bannerGorselUrl,
                hintText: 'https://...',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                prefixIcon: const Icon(Icons.image_outlined, size: 20),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _targetUrlController,
              decoration: InputDecoration(
                labelText: l10n.bannerHedefBaglanti,
                hintText: 'https://...',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                prefixIcon: const Icon(Icons.link, size: 20),
              ),
            ),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton.icon(
                onPressed: _isSaving ? null : _saveAdSettings,
                icon: _isSaving
                    ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : const Icon(Icons.save_rounded, size: 18),
                label: Text(l10n.reklamAyarlariniKaydet),
                style: ElevatedButton.styleFrom(
                  backgroundColor: widget.primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AdminHomeSectionsCard extends StatelessWidget {
  final Color primaryColor;

  const _AdminHomeSectionsCard({required this.primaryColor});

  Future<void> _updateSection(BuildContext context, String key, bool value) async {
    try {
      await FirebaseFirestore.instance
          .collection('app_config')
          .doc('home_sections')
          .set({key: value}, SetOptions(merge: true));
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(AppLocalizations.of(context)!.error(e.toString())),
              backgroundColor: Colors.red),
        );
      }
    }
  }

  Future<void> _setAll(BuildContext context, bool value) async {
    try {
      final Map<String, bool> allSections = {
        'hero_slider': value,
        'genre_chips': value,
        'reading_streak': value,
        'writers_of_the_day': value,
        'continue_reading': value,
        'cody_button': value,
        'interactive_duet': value,
        'daily_quote': value,
        'featured_playlists': value,
        'numbered_ranking': value,
        'staggered_duo': value,
        'banner_ad_1': value,
        'stories_of_the_day': value,
        'completed_stories': value,
        'codex_picks': value,
        'fresh_authors': value,
        'banner_ad_2': value,
      };
      await FirebaseFirestore.instance
          .collection('app_config')
          .doc('home_sections')
          .set(allSections, SetOptions(merge: true));
      if (context.mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(value
                ? l10n.adminConfigHomeSectionsEnabled
                : l10n.adminConfigHomeSectionsPaused),
            backgroundColor: value ? Colors.green : Colors.orange,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(AppLocalizations.of(context)!.error(e.toString())),
              backgroundColor: Colors.red),
        );
      }
    }
  }

  Widget _buildSwitchItem(
    BuildContext context,
    String key,
    String title,
    String subtitle,
    IconData icon,
    Map<String, dynamic> config,
  ) {
    final bool isEnabled = (config[key] as bool?) ?? true;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Container(
        decoration: BoxDecoration(
          color: isDark
              ? (isEnabled ? Colors.white.withValues(alpha: 0.03) : Colors.black12)
              : (isEnabled ? Colors.grey.shade50 : Colors.grey.shade100),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isEnabled
                ? primaryColor.withValues(alpha: 0.25)
                : (isDark ? Colors.white10 : Colors.black12),
          ),
        ),
        child: SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
          secondary: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: (isEnabled ? primaryColor : Colors.grey).withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: isEnabled ? primaryColor : Colors.grey,
              size: 20,
            ),
          ),
          title: Text(
            title,
            style: GoogleFonts.outfit(
              fontWeight: isEnabled ? FontWeight.w700 : FontWeight.w500,
              fontSize: 13.5,
              color: isEnabled
                  ? (isDark ? Colors.white : Colors.black87)
                  : Colors.grey,
            ),
          ),
          subtitle: Text(
            subtitle,
            style: GoogleFonts.outfit(
              fontSize: 11.5,
              color: Colors.grey,
            ),
          ),
          value: isEnabled,
          activeThumbColor: primaryColor,
          onChanged: (val) => _updateSection(context, key, val),
        ),
      ),
    );
  }

  Widget _buildCategoryGroup(String groupTitle, IconData groupIcon, List<Widget> children, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 14, bottom: 8),
          child: Row(
            children: [
              Icon(groupIcon, size: 16, color: primaryColor),
              const SizedBox(width: 8),
              Text(
                groupTitle,
                style: GoogleFonts.outfit(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.5,
                  color: isDark ? Colors.white70 : Colors.black87,
                ),
              ),
            ],
          ),
        ),
        ...children,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance.collection('app_config').doc('home_sections').snapshots(),
      builder: (context, snapshot) {
        final config = snapshot.data?.data() as Map<String, dynamic>? ?? {};

        return Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: primaryColor.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(Icons.dashboard_customize_rounded, color: primaryColor, size: 22),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.adminConfigHomeManagerTitle,
                                  style: GoogleFonts.outfit(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 14,
                                    letterSpacing: 0.6,
                                  ),
                                ),
                                Text(
                                  l10n.adminConfigHomeManagerSubtitle,
                                  style: GoogleFonts.outfit(fontSize: 11.5, color: Colors.grey),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    OutlinedButton.icon(
                      onPressed: () => _setAll(context, true),
                      icon: const Icon(Icons.check_circle_outline_rounded, size: 14),
                      label: Text(l10n.adminConfigEnableAllBtn, style: GoogleFonts.outfit(fontSize: 11.5, fontWeight: FontWeight.w700)),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.green,
                        side: const BorderSide(color: Colors.green),
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton.icon(
                      onPressed: () => _setAll(context, false),
                      icon: const Icon(Icons.visibility_off_outlined, size: 14),
                      label: Text(l10n.adminConfigDisableAllBtn, style: GoogleFonts.outfit(fontSize: 11.5, fontWeight: FontWeight.w700)),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.redAccent,
                        side: const BorderSide(color: Colors.redAccent),
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                  ],
                ),
                const Divider(height: 20),

                // Grup 1: Üst Vitrin & Canlı Akış
                _buildCategoryGroup(
                  l10n.adminConfigGrpTopHero,
                  Icons.view_carousel_rounded,
                  [
                    _buildSwitchItem(context, 'hero_slider', l10n.adminConfigModHeroTitle, l10n.adminConfigModHeroDesc, Icons.slideshow_rounded, config),
                    _buildSwitchItem(context, 'genre_chips', l10n.adminConfigModGenresTitle, l10n.adminConfigModGenresDesc, Icons.label_rounded, config),
                    _buildSwitchItem(context, 'reading_streak', l10n.adminConfigModStreakTitle, l10n.adminConfigModStreakDesc, Icons.local_fire_department_rounded, config),
                    _buildSwitchItem(context, 'writers_of_the_day', l10n.adminConfigModWritersTitle, l10n.adminConfigModWritersDesc, Icons.people_outline_rounded, config),
                    _buildSwitchItem(context, 'continue_reading', l10n.adminConfigModContinueTitle, l10n.adminConfigModContinueDesc, Icons.bookmark_added_rounded, config),
                    _buildSwitchItem(context, 'cody_button', l10n.adminConfigModCodyTitle, l10n.adminConfigModCodyDesc, Icons.smart_toy_rounded, config),
                  ],
                  isDark,
                ),

                // Grup 2: Özel Vitrinler & Alıntılar
                _buildCategoryGroup(
                  l10n.adminConfigGrpSpecial,
                  Icons.auto_awesome_rounded,
                  [
                    _buildSwitchItem(context, 'interactive_duet', l10n.adminConfigModDuetTitle, l10n.adminConfigModDuetDesc, Icons.alt_route_rounded, config),
                    _buildSwitchItem(context, 'daily_quote', l10n.adminConfigModQuoteTitle, l10n.adminConfigModQuoteDesc, Icons.format_quote_rounded, config),
                    _buildSwitchItem(context, 'featured_playlists', l10n.adminConfigModPlaylistsTitle, l10n.adminConfigModPlaylistsDesc, Icons.playlist_play_rounded, config),
                    _buildSwitchItem(context, 'numbered_ranking', l10n.adminConfigModTop10Title, l10n.adminConfigModTop10Desc, Icons.format_list_numbered_rounded, config),
                    _buildSwitchItem(context, 'staggered_duo', l10n.adminConfigModStaggeredTitle, l10n.adminConfigModStaggeredDesc, Icons.explore_rounded, config),
                  ],
                  isDark,
                ),

                // Grup 3: Keşif Rafları & İçerik
                _buildCategoryGroup(
                  l10n.adminConfigGrpShelves,
                  Icons.menu_book_rounded,
                  [
                    _buildSwitchItem(context, 'stories_of_the_day', l10n.adminConfigModDailyStoriesTitle, l10n.adminConfigModDailyStoriesDesc, Icons.local_library_rounded, config),
                    _buildSwitchItem(context, 'completed_stories', l10n.adminConfigModCompletedTitle, l10n.adminConfigModCompletedDesc, Icons.check_circle_rounded, config),
                    _buildSwitchItem(context, 'codex_picks', l10n.adminConfigModPicksTitle, l10n.adminConfigModPicksDesc, Icons.recommend_rounded, config),
                    _buildSwitchItem(context, 'fresh_authors', l10n.adminConfigModFreshTitle, l10n.adminConfigModFreshDesc, Icons.person_add_rounded, config),
                  ],
                  isDark,
                ),

                // Grup 4: Reklam Alanları
                _buildCategoryGroup(
                  l10n.adminConfigGrpGenresAds,
                  Icons.ad_units_rounded,
                  [
                    _buildSwitchItem(context, 'banner_ad_1', l10n.adminConfigModBanner1Title, l10n.adminConfigModBanner1Desc, Icons.ad_units_rounded, config),
                    _buildSwitchItem(context, 'banner_ad_2', l10n.adminConfigModBanner2Title, l10n.adminConfigModBanner2Desc, Icons.ad_units_rounded, config),
                  ],
                  isDark,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}


