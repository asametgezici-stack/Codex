import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import '../../../theme/mobile_folio_theme.dart';
import '../../mobile/folio_bento.dart';
import '../../skeleton/skeleton_loaders.dart';

/// Clean, 100% live Platform Settings Tab (zero dead controls, zero live `.snapshots()` billing leaks).
/// Supports full mode (`super_admin`) and `homeSectionsOnly: true` (`editorial_admin`) for the 19-section
/// Homepage Feed parity toggles (`app_config/home_sections`).
class AdminConfigTab extends StatefulWidget {
  final bool isUploadingLogo;
  final VoidCallback onPickLogo;
  final VoidCallback onResetLogo;
  final Future<void> Function(String, dynamic) onUpdateGeneral;
  final bool homeSectionsOnly;

  const AdminConfigTab({
    super.key,
    required this.isUploadingLogo,
    required this.onPickLogo,
    required this.onResetLogo,
    required this.onUpdateGeneral,
    this.homeSectionsOnly = false,
  });

  @override
  State<AdminConfigTab> createState() => _AdminConfigTabState();
}

class _AdminConfigTabState extends State<AdminConfigTab> {
  final _db = FirebaseFirestore.instance;
  final _maintenanceMsgCtrl = TextEditingController();
  final _versionCtrl = TextEditingController();
  final _iosUrlCtrl = TextEditingController();
  final _androidUrlCtrl = TextEditingController();

  bool _loading = true;
  bool _savingMaint = false;
  bool _savingVersion = false;
  Map<String, dynamic> _general = {};
  Map<String, dynamic> _homeSections = {};

  /// 19 Home Feed Sections — 100% parity with Web Admin `HOME_SECTION_KEYS`.
  static const _allSectionKeys = <String>[
    'hero_slider',
    'genre_chips',
    'reading_streak',
    'writers_of_the_day',
    'continue_reading',
    'cody_button',
    'interactive_duet',
    'daily_quote',
    'featured_playlists',
    'numbered_ranking',
    'staggered_duo',
    'banner_ad_1',
    'stories_of_the_day',
    'completed_stories',
    'codex_picks',
    'fresh_authors',
    'banner_ad_2',
    'banner_ad_3',
    'banner_ad_4',
  ];

  @override
  void initState() {
    super.initState();
    _loadConfigs();
  }

  @override
  void dispose() {
    _maintenanceMsgCtrl.dispose();
    _versionCtrl.dispose();
    _iosUrlCtrl.dispose();
    _androidUrlCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadConfigs() async {
    if (mounted) setState(() => _loading = true);
    try {
      if (widget.homeSectionsOnly) {
        final hSnap =
            await _db.collection('app_config').doc('home_sections').get();
        if (!mounted) return;
        setState(() {
          _homeSections = Map<String, dynamic>.from(hSnap.data() ?? const {});
          _loading = false;
        });
        return;
      }

      final results = await Future.wait([
        _db.collection('app_config').doc('general').get(),
        _db.collection('app_config').doc('home_sections').get(),
      ]);
      final g = results[0].data() ?? <String, dynamic>{};
      final h = results[1].data() ?? <String, dynamic>{};
      if (!mounted) return;
      _maintenanceMsgCtrl.text = (g['maintenanceMessage'] ?? '').toString();
      _versionCtrl.text = (g['latestVersion'] ?? '').toString();
      _iosUrlCtrl.text = (g['iosUpdateUrl'] ?? '').toString();
      _androidUrlCtrl.text = (g['androidUpdateUrl'] ?? '').toString();
      setState(() {
        _general = Map<String, dynamic>.from(g);
        _homeSections = Map<String, dynamic>.from(h);
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _toggleGeneralBool(String key, bool val) async {
    final prev = _general[key];
    setState(() => _general[key] = val);
    try {
      await widget.onUpdateGeneral(key, val);
    } catch (e) {
      if (mounted) {
        setState(() => _general[key] = prev);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  Future<void> _saveMaintenanceMessage() async {
    if (_savingMaint) return;
    setState(() => _savingMaint = true);
    try {
      final msg = _maintenanceMsgCtrl.text.trim();
      await _db
          .collection('app_config')
          .doc('general')
          .set({'maintenanceMessage': msg}, SetOptions(merge: true));
      _general['maintenanceMessage'] = msg;
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.ayarlarBasariylaKaydedildi),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _savingMaint = false);
    }
  }

  Future<void> _saveVersionRelease() async {
    final version = _versionCtrl.text.trim();
    if (version.isEmpty || _savingVersion) return;
    setState(() => _savingVersion = true);
    try {
      final buildNum =
          version.contains('+') ? version.split('+').last.trim() : '';
      final iosUrl = _iosUrlCtrl.text.trim();
      final androidUrl = _androidUrlCtrl.text.trim();
      final mustUpdate = _general['mustUpdate'] == true;
      await _db.collection('app_config').doc('general').set({
        'latestVersion': version,
        'latestBuildNumber': buildNum,
        'iosUpdateUrl': iosUrl,
        'androidUpdateUrl': androidUrl,
        'mustUpdate': mustUpdate,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.ayarlarBasariylaKaydedildi),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _savingVersion = false);
    }
  }

  Future<void> _toggleHomeSection(String key, bool val) async {
    final prev = _homeSections[key];
    setState(() => _homeSections[key] = val);
    try {
      await _db
          .collection('app_config')
          .doc('home_sections')
          .set({key: val}, SetOptions(merge: true));
    } catch (e) {
      if (mounted) {
        setState(() => _homeSections[key] = prev);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  Future<void> _setAllHomeSections(bool val) async {
    final next = {for (final k in _allSectionKeys) k: val};
    setState(() => _homeSections.addAll(next));
    try {
      await _db
          .collection('app_config')
          .doc('home_sections')
          .set(next, SetOptions(merge: true));
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              val
                  ? l10n.adminConfigHomeSectionsEnabled
                  : l10n.adminConfigHomeSectionsPaused,
            ),
            backgroundColor: val ? Colors.green : Colors.orange,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  Widget _sectionSwitch(
    String key,
    String title,
    String subtitle,
    IconData icon,
  ) {
    final t = context.folio;
    final enabled = (_homeSections[key] as bool?) ?? true;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Container(
        decoration: BoxDecoration(
          color: enabled
              ? t.surfaceElevated
              : t.surfaceCard.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: enabled
                ? t.signalCoral.withValues(alpha: 0.28)
                : t.borderSubtle,
          ),
        ),
        child: SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 12),
          secondary: Icon(
            icon,
            size: 19,
            color: enabled ? t.signalCoral : t.inkMuted,
          ),
          title: Text(
            title,
            style: FolioTypography.body(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: enabled ? t.inkPrimary : t.inkMuted,
            ),
          ),
          subtitle: Text(
            subtitle,
            style: FolioTypography.body(fontSize: 11, color: t.inkMuted),
          ),
          value: enabled,
          activeThumbColor: t.signalCoral,
          onChanged: (v) => _toggleHomeSection(key, v),
        ),
      ),
    );
  }

  Widget _groupHeader(String title, IconData icon) {
    final t = context.folio;
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 15, color: t.signalCoral),
          const SizedBox(width: 7),
          Expanded(
            child: Text(
              title,
              style: FolioTypography.mono(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: t.inkSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeSectionsCard(AppLocalizations l10n, FolioTokens t) {
    return FolioBentoCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.adminConfigHomeManagerTitle,
            style: FolioTypography.display(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: t.inkPrimary,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            l10n.adminConfigHomeManagerSubtitle,
            style: FolioTypography.body(
              fontSize: 12,
              color: t.inkSecondary,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              OutlinedButton.icon(
                onPressed: () => _setAllHomeSections(true),
                icon:
                    const Icon(Icons.check_circle_outline_rounded, size: 14),
                label: Text(l10n.adminConfigEnableAllBtn),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.green,
                  side: const BorderSide(color: Colors.green),
                  visualDensity: VisualDensity.compact,
                ),
              ),
              OutlinedButton.icon(
                onPressed: () => _setAllHomeSections(false),
                icon: const Icon(Icons.visibility_off_outlined, size: 14),
                label: Text(l10n.adminConfigDisableAllBtn),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.redAccent,
                  side: const BorderSide(color: Colors.redAccent),
                  visualDensity: VisualDensity.compact,
                ),
              ),
            ],
          ),
          const Divider(height: 20),
          _groupHeader(
              l10n.adminConfigGrpTopHero, Icons.view_carousel_rounded),
          _sectionSwitch('hero_slider', l10n.adminConfigModHeroTitle,
              l10n.adminConfigModHeroDesc, Icons.slideshow_rounded),
          _sectionSwitch('genre_chips', l10n.adminConfigModGenresTitle,
              l10n.adminConfigModGenresDesc, Icons.label_rounded),
          _sectionSwitch(
            'reading_streak',
            l10n.adminConfigModStreakTitle,
            l10n.adminConfigModStreakDesc,
            Icons.local_fire_department_rounded,
          ),
          _sectionSwitch(
            'writers_of_the_day',
            l10n.adminConfigModWritersTitle,
            l10n.adminConfigModWritersDesc,
            Icons.people_outline_rounded,
          ),
          _sectionSwitch(
            'continue_reading',
            l10n.adminConfigModContinueTitle,
            l10n.adminConfigModContinueDesc,
            Icons.bookmark_added_rounded,
          ),
          _sectionSwitch('cody_button', l10n.adminConfigModCodyTitle,
              l10n.adminConfigModCodyDesc, Icons.smart_toy_rounded),
          _groupHeader(
              l10n.adminConfigGrpSpecial, Icons.auto_awesome_rounded),
          _sectionSwitch(
            'interactive_duet',
            l10n.adminConfigModDuetTitle,
            l10n.adminConfigModDuetDesc,
            Icons.alt_route_rounded,
          ),
          _sectionSwitch('daily_quote', l10n.adminConfigModQuoteTitle,
              l10n.adminConfigModQuoteDesc, Icons.format_quote_rounded),
          _sectionSwitch(
            'featured_playlists',
            l10n.adminConfigModPlaylistsTitle,
            l10n.adminConfigModPlaylistsDesc,
            Icons.playlist_play_rounded,
          ),
          _sectionSwitch(
            'numbered_ranking',
            l10n.adminConfigModTop10Title,
            l10n.adminConfigModTop10Desc,
            Icons.format_list_numbered_rounded,
          ),
          _sectionSwitch(
            'staggered_duo',
            l10n.adminConfigModStaggeredTitle,
            l10n.adminConfigModStaggeredDesc,
            Icons.explore_rounded,
          ),
          _groupHeader(l10n.adminConfigGrpShelves, Icons.menu_book_rounded),
          _sectionSwitch(
            'stories_of_the_day',
            l10n.adminConfigModDailyStoriesTitle,
            l10n.adminConfigModDailyStoriesDesc,
            Icons.local_library_rounded,
          ),
          _sectionSwitch(
            'completed_stories',
            l10n.adminConfigModCompletedTitle,
            l10n.adminConfigModCompletedDesc,
            Icons.check_circle_rounded,
          ),
          _sectionSwitch('codex_picks', l10n.adminConfigModPicksTitle,
              l10n.adminConfigModPicksDesc, Icons.recommend_rounded),
          _sectionSwitch('fresh_authors', l10n.adminConfigModFreshTitle,
              l10n.adminConfigModFreshDesc, Icons.person_add_rounded),
          _groupHeader(l10n.adminConfigGrpGenresAds, Icons.ad_units_rounded),
          _sectionSwitch('banner_ad_1', l10n.adminConfigModBanner1Title,
              l10n.adminConfigModBanner1Desc, Icons.ad_units_rounded),
          _sectionSwitch('banner_ad_2', l10n.adminConfigModBanner2Title,
              l10n.adminConfigModBanner2Desc, Icons.ad_units_rounded),
          _sectionSwitch(
            'banner_ad_3',
            '${l10n.adminConfigModBanner2Title} (#3)',
            l10n.adminConfigModBanner2Desc,
            Icons.ad_units_rounded,
          ),
          _sectionSwitch(
            'banner_ad_4',
            '${l10n.adminConfigModBanner2Title} (#4)',
            l10n.adminConfigModBanner2Desc,
            Icons.ad_units_rounded,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    if (_loading) {
      return const SearchResultSkeleton(count: 5);
    }

    if (widget.homeSectionsOnly) {
      return RefreshIndicator(
        color: t.signalCoral,
        onRefresh: _loadConfigs,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 48),
          children: [_buildHomeSectionsCard(l10n, t)],
        ),
      );
    }

    final logoUrl = (_general['logoUrl'] ?? '').toString().trim();
    final maintenanceEnabled = _general['maintenanceMode'] == true;
    final adsEnabled = _general['adsEnabled'] != false;
    final mustUpdate = _general['mustUpdate'] == true;

    return RefreshIndicator(
      color: t.signalCoral,
      onRefresh: _loadConfigs,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 48),
        children: [
          // 1. Platform Controls (Maintenance & Global Ads Kill-Switch)
          FolioBentoCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.gelismisOzellikler,
                  style: FolioTypography.display(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: t.inkPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    l10n.webAdminConfigMaintenanceMode,
                    style: FolioTypography.body(
                      fontWeight: FontWeight.w700,
                      color:
                          maintenanceEnabled ? t.statusDanger : t.inkPrimary,
                    ),
                  ),
                  value: maintenanceEnabled,
                  activeThumbColor: t.statusDanger,
                  onChanged: (val) =>
                      _toggleGeneralBool('maintenanceMode', val),
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _maintenanceMsgCtrl,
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
                      onPressed:
                          _savingMaint ? null : _saveMaintenanceMessage,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: t.signalCoral,
                        foregroundColor: Colors.white,
                      ),
                      child: _savingMaint
                          ? const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(l10n.save),
                    ),
                  ],
                ),
                const Divider(height: 24),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    l10n.reklamlariEtkinlestir,
                    style: FolioTypography.body(
                      fontWeight: FontWeight.w700,
                      color: t.inkPrimary,
                    ),
                  ),
                  subtitle: Text(
                    l10n.reklamlariEtkinlestirAciklama,
                    style: FolioTypography.body(
                      fontSize: 12,
                      color: t.inkSecondary,
                    ),
                  ),
                  value: adsEnabled,
                  activeThumbColor: t.signalCoral,
                  onChanged: (val) => _toggleGeneralBool('adsEnabled', val),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // 2. Mandatory App Version Release (Mobile VersionService + `mustUpdate`)
          FolioBentoCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.updateAvailableTitle,
                  style: FolioTypography.display(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: t.inkPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    l10n.adminPopupForceUpdateLabel,
                    style: FolioTypography.body(
                      fontWeight: FontWeight.w700,
                      color: mustUpdate ? t.statusDanger : t.inkPrimary,
                    ),
                  ),
                  subtitle: Text(
                    mustUpdate
                        ? l10n.adminPopupForceUpdateDesc
                        : l10n.adminPopupOptionalUpdateDesc,
                    style: FolioTypography.body(
                      fontSize: 12,
                      color: t.inkSecondary,
                    ),
                  ),
                  value: mustUpdate,
                  activeThumbColor: t.statusDanger,
                  onChanged: (val) => _toggleGeneralBool('mustUpdate', val),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _versionCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.versionLatest,
                    hintText: '3.2.11+79',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _iosUrlCtrl,
                  keyboardType: TextInputType.url,
                  decoration: InputDecoration(
                    labelText: '${l10n.appStoreUzerinden} · URL',
                    hintText: 'https://apps.apple.com/app/id…',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _androidUrlCtrl,
                  keyboardType: TextInputType.url,
                  decoration: InputDecoration(
                    labelText: '${l10n.googlePlayUzerinden} · URL',
                    hintText:
                        'https://play.google.com/store/apps/details?id=com.codex.story.official',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton.icon(
                    onPressed: _savingVersion ? null : _saveVersionRelease,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: t.signalCoral,
                      foregroundColor: Colors.white,
                    ),
                    icon: _savingVersion
                        ? const SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.system_update_alt_rounded, size: 17),
                    label: Text(l10n.save),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // 3. Brand Logo (Live on Mobile AppBar & Web Navbar)
          FolioBentoCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.appearanceLogo,
                  style: FolioTypography.display(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: t.inkPrimary,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: t.surfaceElevated,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: t.borderSubtle),
                      ),
                      child: logoUrl.startsWith('http')
                          ? Image.network(logoUrl, height: 42)
                          : Image.asset('assets/images/logo.png', height: 42),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          ElevatedButton.icon(
                            onPressed: widget.isUploadingLogo
                                ? null
                                : () {
                                    widget.onPickLogo();
                                    Future.delayed(
                                      const Duration(seconds: 2),
                                      _loadConfigs,
                                    );
                                  },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: t.signalCoral,
                              foregroundColor: Colors.white,
                            ),
                            icon: const Icon(Icons.upload_rounded, size: 16),
                            label: Text(l10n.uploadLogo),
                          ),
                          OutlinedButton(
                            onPressed: () {
                              widget.onResetLogo();
                              setState(() => _general['logoUrl'] = null);
                            },
                            child: Text(
                              l10n.varsayilan,
                              style: TextStyle(color: t.statusDanger),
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
          const SizedBox(height: 12),

          // 4. 19 Home Screen Sections Visibility
          _buildHomeSectionsCard(l10n, t),
        ],
      ),
    );
  }
}
