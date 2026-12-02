import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:codex_app/services/app_config_service.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../skeleton/skeleton_loaders.dart';

class AdminConfigTab extends StatelessWidget {
  final bool isUploadingLogo;
  final VoidCallback onPickLogo;
  final VoidCallback onResetLogo;
  final Function(String, dynamic) onUpdateGeneral;
  final Function(String, Color) onUpdateColor;

  const AdminConfigTab({
    super.key,
    required this.isUploadingLogo,
    required this.onPickLogo,
    required this.onResetLogo,
    required this.onUpdateGeneral,
    required this.onUpdateColor,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance.collection('app_config').doc('general').snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const SearchResultSkeleton();
        Map<String, dynamic> data = snapshot.data!.exists ? (snapshot.data!.data() as Map<String, dynamic>) : {};
        double currentLogoSize = (data['logoSize'] as num?)?.toDouble() ?? 40.0;
        Color currentPrimary = AppConfig.hexToColor(data['primaryColor'] ?? "#FFA500");
        Color currentScaffold = AppConfig.hexToColor(data['scaffoldColor'] ?? "#FFFFFF");
        String? currentLogoUrl = data['logoUrl'];

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(l10n.appearanceLogo, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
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
                        min: 20,
                        max: 150,
                        activeColor: currentPrimary,
                        onChanged: (val) => onUpdateGeneral('logoSize', val)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.themeColors, style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 15),
                    _buildColorPickerRow(context, "ANA RENK", currentPrimary, (color) => onUpdateColor('primaryColor', color)),
                    const Divider(),
                    _buildColorPickerRow(context, "ARKAPLAN RENGİ", currentScaffold, (color) => onUpdateColor('scaffoldColor', color)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.gelismisOzellikler, style: const TextStyle(fontWeight: FontWeight.bold)),
                    SwitchListTile(
                      title: Text(l10n.codexAiEnabled),
                      subtitle: Text(l10n.yapayZekaOzellikleriniTum),
                      value: data['isCodexAiEnabled'] ?? true,
                      activeThumbColor: currentPrimary,
                      onChanged: (val) => onUpdateGeneral('isCodexAiEnabled', val),
                    ),
                    const Divider(),
                    SwitchListTile(
                      title: Text(l10n.appleSignInAdminTitle),
                      subtitle: Text(l10n.appleSignInAdminSubtitle),
                      value: data['isAppleAuthEnabled'] ?? false,
                      activeThumbColor: currentPrimary,
                      onChanged: (val) => onUpdateGeneral('isAppleAuthEnabled', val),
                    ),
                  ],
                ),
              ),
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

  Widget _buildColorPickerRow(BuildContext context, String label, Color currentColor, Function(Color) onColorChanged) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label),
      GestureDetector(
          onTap: () => _openBlockColorPicker(context, currentColor, onColorChanged),
          child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                  color: currentColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 5)]))),
    ]);
  }

  void _openBlockColorPicker(BuildContext context, Color currentColor, Function(Color) onSave) {
      final l10n = AppLocalizations.of(context)!;
    showDialog(
        context: context,
        builder: (ctx) {
          Color tempColor = currentColor;
          return AlertDialog(
            title: Text(l10n.pickColor),
            content: SingleChildScrollView(
                child: BlockPicker(
                    pickerColor: currentColor,
                    availableColors: const [
                      Colors.white,
                      Colors.red,
                      Colors.pink,
                      Colors.purple,
                      Colors.deepPurple,
                      Colors.indigo,
                      Colors.blue,
                      Colors.lightBlue,
                      Colors.cyan,
                      Colors.teal,
                      Colors.green,
                      Colors.lightGreen,
                      Colors.lime,
                      Colors.yellow,
                      Colors.amber,
                      Colors.orange,
                      Colors.deepOrange,
                      Colors.brown,
                      Colors.grey,
                      Colors.blueGrey,
                      Colors.black,
                    ],
                    onColorChanged: (color) => tempColor = color)),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.editorPicksCancel)),
              ElevatedButton(
                  onPressed: () {
                    onSave(tempColor);
                    Navigator.pop(ctx);
                  },
                  child: Text(l10n.editorPicksSave))
            ],
          );
        });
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
  late final TextEditingController _scriptController;
  late final TextEditingController _titleController;
  late final TextEditingController _descController;
  late final TextEditingController _imgUrlController;
  late final TextEditingController _targetUrlController;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _scriptController = TextEditingController(text: widget.data['adScriptCode'] ?? '');
    _titleController = TextEditingController(text: widget.data['adBannerTitle'] ?? '');
    _descController = TextEditingController(text: widget.data['adBannerDescription'] ?? '');
    _imgUrlController = TextEditingController(text: widget.data['adBannerImageUrl'] ?? '');
    _targetUrlController = TextEditingController(text: widget.data['adBannerTargetUrl'] ?? '');
  }

  @override
  void didUpdateWidget(covariant _AdminAdConfigCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.data['adScriptCode'] != widget.data['adScriptCode'] && !_scriptController.selection.isValid) {
      _scriptController.text = widget.data['adScriptCode'] ?? '';
    }
  }

  @override
  void dispose() {
    _scriptController.dispose();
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
        'adScriptCode': _scriptController.text.trim(),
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
              l10n.reklamKoduHtmlScript,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _scriptController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: l10n.reklamKoduHint,
                hintStyle: const TextStyle(fontSize: 12),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: isDark ? Colors.black26 : Colors.grey[100],
              ),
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
          SnackBar(content: Text('Hata: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  Future<void> _setAll(BuildContext context, bool value) async {
    try {
      final Map<String, bool> allSections = {
        'hero_slider': value,
        'community_ticker': value,
        'genre_chips': value,
        'reading_streak': value,
        'writers_of_the_day': value,
        'continue_reading': value,
        'spotlight_story': value,
        'cody_button': value,
        'interactive_duet': value,
        'daily_quote': value,
        'featured_playlists': value,
        'numbered_ranking': value,
        'staggered_duo': value,
        'banner_ad_1': value,
        'stories_of_the_day': value,
        'category_browser': value,
        'completed_stories': value,
        'codex_picks': value,
        'narrated_stories': value,
        'fresh_authors': value,
        'random_stories': value,
        'codex_originals': value,
        'banner_ad_2': value,
        'young_adult': value,
        'new_adult': value,
        'adult_stories': value,
      };
      await FirebaseFirestore.instance
          .collection('app_config')
          .doc('home_sections')
          .set(allSections, SetOptions(merge: true));
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(value
                ? '✅ Tüm ana sayfa bölümleri aktif edildi.'
                : '⏸️ Tüm ana sayfa bölümleri pasife alındı.'),
            backgroundColor: value ? Colors.green : Colors.orange,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Hata: $e'), backgroundColor: Colors.red),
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
                                  'ANA SAYFA BÖLÜM VE MODÜL YÖNETİMİ',
                                  style: GoogleFonts.outfit(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 14,
                                    letterSpacing: 0.6,
                                  ),
                                ),
                                Text(
                                  'Ana sayfadaki vitrin ve rafları anlık olarak açıp kapatın',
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
                      label: Text('Tümünü Aç', style: GoogleFonts.outfit(fontSize: 11.5, fontWeight: FontWeight.w700)),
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
                      label: Text('Tümünü Kapat', style: GoogleFonts.outfit(fontSize: 11.5, fontWeight: FontWeight.w700)),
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
                  'ÜST VİTRİN & CANLI AKIŞ',
                  Icons.view_carousel_rounded,
                  [
                    _buildSwitchItem(context, 'hero_slider', 'Hero Slider Vitrini', 'Sinematik büyük kapak kaydırıcısı', Icons.slideshow_rounded, config),
                    _buildSwitchItem(context, 'community_ticker', 'Canlı Topluluk Akışı', 'Okuyucu hareketleri ve anlık ticker bandı', Icons.trending_up_rounded, config),
                    _buildSwitchItem(context, 'genre_chips', 'Kategori & Tür Filtre Butonları', 'Yatay kaydırılabilir tür ve ruh hali çipleri', Icons.label_rounded, config),
                    _buildSwitchItem(context, 'reading_streak', 'Günlük Okuma Serisi', 'Hedef ve streak durum kartı', Icons.local_fire_department_rounded, config),
                    _buildSwitchItem(context, 'writers_of_the_day', 'Günün Yazarları', 'Instagram hikaye stili yazar halkaları', Icons.people_outline_rounded, config),
                    _buildSwitchItem(context, 'continue_reading', 'Okumaya Devam Et', 'Kullanıcının yarım kalan kitap rafı', Icons.bookmark_added_rounded, config),
                    _buildSwitchItem(context, 'spotlight_story', 'Spotlight (Günün Manşeti)', 'Büyük editoryal manşet kitap kartı', Icons.stars_rounded, config),
                    _buildSwitchItem(context, 'cody_button', 'Cody AI Keşfet Butonu', 'Yapay zeka asistanı ve keşif akışı butonu', Icons.smart_toy_rounded, config),
                  ],
                  isDark,
                ),

                // Grup 2: Özel Vitrinler & Alıntılar
                _buildCategoryGroup(
                  'ÖZEL VİTRİNLER & EDEBİ ALINTI',
                  Icons.auto_awesome_rounded,
                  [
                    _buildSwitchItem(context, 'interactive_duet', 'İnteraktif & Düet Vitrini', 'Bento kutusu stili dallanan ve ortak hikayeler', Icons.alt_route_rounded, config),
                    _buildSwitchItem(context, 'daily_quote', 'Günün Edebi Alıntısı', 'Cihaz diline duyarlı magazin stili alıntı kartı', Icons.format_quote_rounded, config),
                    _buildSwitchItem(context, 'featured_playlists', 'Editör Seçkisi & Listeler', 'Küratörlü editoryal çalma listeleri', Icons.playlist_play_rounded, config),
                    _buildSwitchItem(context, 'numbered_ranking', 'Popüler İlk 10 Sıralama', 'Numaralandırılmış trend hikayeler listesi', Icons.format_list_numbered_rounded, config),
                    _buildSwitchItem(context, 'staggered_duo', 'Keşfedilmeyi Bekleyenler', 'İkili kademeli gizli cevherler vitrini', Icons.explore_rounded, config),
                  ],
                  isDark,
                ),

                // Grup 3: Keşif Rafları & İçerik
                _buildCategoryGroup(
                  'KEŞİF RAFLARI & İÇERİK',
                  Icons.menu_book_rounded,
                  [
                    _buildSwitchItem(context, 'stories_of_the_day', 'Günün Hikayeleri', 'Yatay afiş poster rafı', Icons.local_library_rounded, config),
                    _buildSwitchItem(context, 'category_browser', 'Kategori & Tür Izgarası', 'Orta sayfa tür keşif kartları', Icons.grid_view_rounded, config),
                    _buildSwitchItem(context, 'completed_stories', 'Tamamlanan Hikayeler', 'Final yapmış eserler rafı', Icons.check_circle_rounded, config),
                    _buildSwitchItem(context, 'codex_picks', 'Codex Seçimleri', 'Kişiselleştirilmiş akıllı öneriler', Icons.recommend_rounded, config),
                    _buildSwitchItem(context, 'narrated_stories', 'Sesli Hikayeler', 'Sesinden dinle sesli anlatım listesi', Icons.headset_rounded, config),
                    _buildSwitchItem(context, 'fresh_authors', 'Yeni Yetenekler', 'Topluluğa yeni katılan yazarlar', Icons.person_add_rounded, config),
                    _buildSwitchItem(context, 'random_stories', 'Rastgele Keşifler', 'Sürpriz eserler rafı', Icons.shuffle_rounded, config),
                    _buildSwitchItem(context, 'codex_originals', 'Codex Orijinalleri', 'Özel orijinal yapımlar', Icons.shield_rounded, config),
                  ],
                  isDark,
                ),

                // Grup 4: Tür Vitrinleri & Reklamlar
                _buildCategoryGroup(
                  'TÜR VİTRİNLERİ & REKLAMLAR',
                  Icons.category_rounded,
                  [
                    _buildSwitchItem(context, 'young_adult', 'Genç Yetişkin Tür Vitrini', 'Genç yetişkin kategorisi rafı', Icons.school_rounded, config),
                    _buildSwitchItem(context, 'new_adult', 'Yeni Yetişkin Tür Vitrini', 'Yeni yetişkin kategorisi rafı', Icons.apartment_rounded, config),
                    _buildSwitchItem(context, 'adult_stories', 'Yetişkin Tür Vitrini (+18)', 'Yaş kısıtlamalı yetişkin hikayeleri', Icons.warning_amber_rounded, config),
                    _buildSwitchItem(context, 'banner_ad_1', '1. Reklam Banner Alanı', 'İlk ara banner reklamı', Icons.ad_units_rounded, config),
                    _buildSwitchItem(context, 'banner_ad_2', '2. Reklam Banner Alanı', 'İkinci ara banner reklamı', Icons.ad_units_rounded, config),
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


