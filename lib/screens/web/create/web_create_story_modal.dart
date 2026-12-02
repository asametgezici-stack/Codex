import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/utils/category_helper.dart';
import 'package:codex_app/data/global_data.dart';

class WebCreateStoryModal extends StatefulWidget {
  const WebCreateStoryModal({super.key});

  @override
  State<WebCreateStoryModal> createState() => _WebCreateStoryModalState();
}

class _WebCreateStoryModalState extends State<WebCreateStoryModal> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  final _titleController = TextEditingController();
  final _summaryController = TextEditingController();
  final _tagController = TextEditingController();
  final _characterController = TextEditingController();

  XFile? _selectedImageXFile;
  File? _selectedImageFile;
  Uint8List? _selectedImageBytes;
  final ImagePicker _picker = ImagePicker();

  String? _selectedCategory;
  final List<String> _tags = [];
  final List<String> _mainCharacters = [];
  String? _storyLanguage;
  String? _copyright;
  String? _targetAudience;
  bool _isMature = false;
  bool _isOriginal = false;
  int _freeChapters = 3;
  bool _copyrightAccepted = false;

  // Stepper
  int _currentStep = 0;

  bool get _canCreate =>
      _copyrightAccepted &&
      _titleController.text.isNotEmpty &&
      _selectedCategory != null &&
      _storyLanguage != null;

  @override
  void initState() {
    super.initState();
    _titleController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _titleController.dispose();
    _summaryController.dispose();
    _tagController.dispose();
    _characterController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery, maxWidth: 1920, imageQuality: 90);
    if (pickedFile != null) {
      final bytes = await pickedFile.readAsBytes();
      setState(() {
        _selectedImageXFile = pickedFile;
        _selectedImageBytes = bytes;
        if (!kIsWeb) _selectedImageFile = File(pickedFile.path);
      });
    }
  }

  void _addTag() {
    final tag = _tagController.text.trim();
    if (tag.isNotEmpty && !_tags.contains(tag)) {
      setState(() {
        _tags.add(tag);
        _tagController.clear();
      });
    }
  }

  void _addCharacter() {
    final name = _characterController.text.trim();
    if (name.isNotEmpty && !_mainCharacters.contains(name)) {
      setState(() {
        _mainCharacters.add(name);
        _characterController.clear();
      });
    }
  }

  void _submit() {
    Navigator.pop(context, {
      "title": _titleController.text,
      "summary": _summaryController.text,
      "img": _selectedImageXFile?.path,
      "selectedImageXFile": _selectedImageXFile,
      "selectedImageBytes": _selectedImageBytes,
      "selectedImageFile": _selectedImageFile,
      "categories": [_selectedCategory],
      "tags": _tags,
      "targetAudience": _targetAudience ?? "Genel",
      "isMature": _isMature,
      "isLocalImage": _selectedImageXFile != null,
      "isOriginal": _isOriginal,
      "freeChapters": _freeChapters,
      "copyright": _copyright,
      "mainCharacters": _mainCharacters,
      "language": _storyLanguage ?? 'tr',
      "isAudioStory": false,
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 1100,
        constraints:
            BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.9),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF141418) : Colors.white,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 60,
                offset: const Offset(0, 20)),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ═══════════════════════════════════════
              // HEADER
              // ═══════════════════════════════════════
              _buildHeader(isDark),

              // ═══════════════════════════════════════
              // STEP INDICATOR
              // ═══════════════════════════════════════
              _buildStepIndicator(isDark, l10n),

              // ═══════════════════════════════════════
              // CONTENT
              // ═══════════════════════════════════════
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(48, 24, 48, 32),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: _currentStep == 0
                        ? _buildStep1_BasicInfo(isDark, l10n)
                        : _currentStep == 1
                            ? _buildStep2_Details(isDark, l10n)
                            : _buildStep3_Settings(isDark, l10n),
                  ),
                ),
              ),

              // ═══════════════════════════════════════
              // FOOTER
              // ═══════════════════════════════════════
              _buildFooter(isDark, l10n),
            ],
          ),
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════
  // HEADER
  // ═══════════════════════════════════════════════════════════
  Widget _buildHeader(bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.fromLTRB(48, 32, 32, 0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.orange.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.auto_stories_rounded,
                color: Colors.orange, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.yeniHikayeOlustur,
                    style: GoogleFonts.outfit(
                        fontSize: 22, fontWeight: FontWeight.w800)),
                const SizedBox(height: 2),
                Text(l10n.hikayenizinTemelBilgileriniBelirleyin,
                    style:
                        GoogleFonts.outfit(fontSize: 13, color: Colors.grey)),
              ],
            ),
          ),
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close_rounded),
            style: IconButton.styleFrom(
              backgroundColor: isDark
                  ? Colors.white.withValues(alpha: 0.05)
                  : Colors.grey.shade100,
              padding: const EdgeInsets.all(12),
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════
  // STEP INDICATOR
  // ═══════════════════════════════════════════════════════════
  Widget _buildStepIndicator(bool isDark, AppLocalizations l10n) {
    final steps = [l10n.genel, l10n.detaylar, l10n.ayarlar];
    return Padding(
      padding: const EdgeInsets.fromLTRB(48, 24, 48, 0),
      child: Row(
        children: List.generate(steps.length, (i) {
          final isActive = i == _currentStep;
          final isCompleted = i < _currentStep;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _currentStep = i),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isCompleted
                              ? Colors.orange
                              : isActive
                                  ? Colors.orange.withValues(alpha: 0.15)
                                  : isDark
                                      ? Colors.white.withValues(alpha: 0.05)
                                      : Colors.grey.shade100,
                        ),
                        alignment: Alignment.center,
                        child: isCompleted
                            ? const Icon(Icons.check_rounded,
                                color: Colors.white, size: 16)
                            : Text("${i + 1}",
                                style: GoogleFonts.outfit(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: isActive
                                      ? Colors.orange
                                      : Colors.grey,
                                )),
                      ),
                      const SizedBox(width: 10),
                      Text(steps[i],
                          style: GoogleFonts.outfit(
                            fontSize: 13,
                            fontWeight:
                                isActive ? FontWeight.w700 : FontWeight.w500,
                            color: isActive
                                ? (isDark ? Colors.white : Colors.black87)
                                : Colors.grey,
                          )),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    height: 3,
                    decoration: BoxDecoration(
                      color: isCompleted
                          ? Colors.orange
                          : isActive
                              ? Colors.orange.withValues(alpha: 0.5)
                              : isDark
                                  ? Colors.white.withValues(alpha: 0.05)
                                  : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════
  // STEP 1: Basic Info (Title, Summary, Cover)
  // ═══════════════════════════════════════════════════════════
  Widget _buildStep1_BasicInfo(bool isDark, AppLocalizations l10n) {
    return Column(
      key: const ValueKey("step1"),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cover
            Column(
              children: [
                _buildSectionLabel(l10n.kapakResmiUst),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: _pickImage,
                  child: MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 220,
                      height: 330,
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.white.withValues(alpha: 0.03)
                            : Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: _selectedImageXFile != null
                              ? Colors.orange.withValues(alpha: 0.3)
                              : (isDark ? Colors.white10 : Colors.grey.shade300),
                          width: 2,
                        ),
                        image: _selectedImageBytes != null
                            ? DecorationImage(
                                image: MemoryImage(_selectedImageBytes!),
                                fit: BoxFit.cover)
                            : null,
                        boxShadow: _selectedImageBytes != null
                            ? [
                                BoxShadow(
                                    color: Colors.orange.withValues(alpha: 0.2),
                                    blurRadius: 30,
                                    offset: const Offset(0, 15)),
                              ]
                            : null,
                      ),
                      child: _selectedImageBytes == null
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: Colors.orange.withValues(alpha: 0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                      Icons.add_photo_alternate_rounded,
                                      size: 32,
                                      color: Colors.orange),
                                ),
                                const SizedBox(height: 16),
                                Text(l10n.kapakResmiSec,
                                    style: GoogleFonts.outfit(
                                        color: Colors.grey,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 13)),
                                Text(l10n.str10801620Onerilir,
                                    style: GoogleFonts.outfit(
                                        color: Colors.grey.shade400,
                                        fontSize: 11)),
                              ],
                            )
                          : Stack(
                              children: [
                                Positioned(
                                  bottom: 12,
                                  right: 12,
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: Colors.black.withValues(alpha: 0.6),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Icon(Icons.edit_rounded,
                                        color: Colors.white, size: 16),
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 48),
            // Title & Summary
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionLabel(l10n.baslikZorunlu),
                  const SizedBox(height: 8),
                  _buildStyledTextField(
                    _titleController,
                    isDark,
                    hint: l10n.hikayenizeCarpiciBirIsimVerin,
                    style: GoogleFonts.merriweather(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        height: 1.3),
                  ),
                  const SizedBox(height: 32),
                  _buildSectionLabel(l10n.ozetBlurb),
                  const SizedBox(height: 8),
                  _buildStyledTextField(
                    _summaryController,
                    isDark,
                    hint: l10n.okuyuculariCezbedecekKisaBirAciklamaYazin,
                    maxLines: 6,
                    style: GoogleFonts.outfit(fontSize: 15, height: 1.7),
                  ),
                  const SizedBox(height: 24),
                  // Quick info
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.orange.withValues(alpha: 0.04),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                          color: Colors.orange.withValues(alpha: 0.1)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.lightbulb_outline_rounded,
                            color: Colors.orange, size: 20),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            l10n.iyiBirBaslikVe,
                            style: GoogleFonts.outfit(
                                fontSize: 12,
                                color: Colors.grey,
                                height: 1.5),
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
    );
  }

  // ═══════════════════════════════════════════════════════════
  // STEP 2: Details (Category, Language, Tags, Characters)
  // ═══════════════════════════════════════════════════════════
  Widget _buildStep2_Details(bool isDark, AppLocalizations l10n) {
    final languages = _getLanguages(l10n);
    final audienceOptions = [
      l10n.youngAdult,
      l10n.newAdult,
      l10n.adult,
      l10n.general,
    ];

    return Column(
      key: const ValueKey("step2"),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Two columns row
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left: Category & Language
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionLabel(l10n.kategoriZorunlu),
                  const SizedBox(height: 8),
                  _buildDropdown<String>(
                    value: _selectedCategory,
                    hint: l10n.kategoriSecin,
                    icon: Icons.category_rounded,
                    isDark: isDark,
                    items: allAppCategories
                        .map((cat) => DropdownMenuItem(
                              value: cat,
                              child: Text(
                                  CategoryHelper.getTranslatedCategory(
                                      context, cat),
                                  style: GoogleFonts.outfit()),
                            ))
                        .toList(),
                    onChanged: (val) {
                      setState(() {
                        _selectedCategory = val;
                        if (val == 'Yetişkin') _isMature = true;
                      });
                    },
                  ),
                  const SizedBox(height: 28),
                  _buildSectionLabel(l10n.dilZorunlu),
                  const SizedBox(height: 8),
                  _buildDropdown<String>(
                    value: _storyLanguage,
                    hint: l10n.hikayeDiliniSecin,
                    icon: Icons.language_rounded,
                    isDark: isDark,
                    items: languages
                        .map((lang) => DropdownMenuItem(
                              value: lang['code'],
                              child: Row(
                                children: [
                                  Text(lang['flag']!,
                                      style: const TextStyle(fontSize: 18)),
                                  const SizedBox(width: 12),
                                  Text(lang['name']!,
                                      style: GoogleFonts.outfit()),
                                ],
                              ),
                            ))
                        .toList(),
                    onChanged: (val) => setState(() => _storyLanguage = val),
                  ),
                  const SizedBox(height: 28),
                  _buildSectionLabel(l10n.hedefKitle),
                  const SizedBox(height: 8),
                  _buildDropdown<String>(
                    value: _targetAudience,
                    hint: l10n.hedefKitleyiSecin,
                    icon: Icons.people_outline_rounded,
                    isDark: isDark,
                    items: audienceOptions
                        .map((a) => DropdownMenuItem(
                              value: a,
                              child: Text(a, style: GoogleFonts.outfit()),
                            ))
                        .toList(),
                    onChanged: (val) => setState(() => _targetAudience = val),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 48),
            // Right: Tags & Characters
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tags
                  _buildSectionLabel(l10n.etiketler),
                  const SizedBox(height: 8),
                  _buildChipInput(
                    controller: _tagController,
                    items: _tags,
                    hint: l10n.etiketYazipEnterBasin,
                    icon: Icons.tag_rounded,
                    onAdd: _addTag,
                    onRemove: (v) => setState(() => _tags.remove(v)),
                    isDark: isDark,
                    chipColor: Colors.orange,
                  ),
                  const SizedBox(height: 28),
                  // Characters
                  _buildSectionLabel(l10n.anaKarakterler),
                  const SizedBox(height: 8),
                  _buildChipInput(
                    controller: _characterController,
                    items: _mainCharacters,
                    hint: l10n.karakterAdiYazipEnterBasin,
                    icon: Icons.person_outline_rounded,
                    onAdd: _addCharacter,
                    onRemove: (v) => setState(() => _mainCharacters.remove(v)),
                    isDark: isDark,
                    chipColor: Colors.teal,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ═══════════════════════════════════════════════════════════
  // STEP 3: Settings (Copyright, Mature, Original, Free Chapters)
  // ═══════════════════════════════════════════════════════════
  Widget _buildStep3_Settings(bool isDark, AppLocalizations l10n) {
    final copyrightOptions = [
      l10n.allRightsReserved,
      l10n.creativeCommonsAttribution,
      l10n.creativeCommonsNonCommercial,
      l10n.publicDomain
    ];

    return Column(
      key: const ValueKey("step3"),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left: Copyright & Mature
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionLabel(l10n.telifHakki),
                  const SizedBox(height: 8),
                  _buildDropdown<String>(
                    value: copyrightOptions.contains(_copyright)
                        ? _copyright
                        : null,
                    hint: l10n.telifSecin,
                    icon: Icons.copyright_rounded,
                    isDark: isDark,
                    items: copyrightOptions
                        .map((c) => DropdownMenuItem<String>(
                              value: c,
                              child: Text(c, style: GoogleFonts.outfit()),
                            ))
                        .toList(),
                    onChanged: (val) =>
                        setState(() => _copyright = val ?? _copyright),
                  ),
                  const SizedBox(height: 20),
                  // Copyright Accept
                  _buildToggleCard(
                    icon: Icons.verified_user_rounded,
                    color: Colors.green,
                    title: l10n.copyrightAcceptLabel,
                    subtitle: l10n.buHikayeninTelifHaklariBanaAittir,
                    value: _copyrightAccepted,
                    onChanged: (v) => setState(() => _copyrightAccepted = v),
                    isDark: isDark,
                  ),
                  const SizedBox(height: 16),
                  // Mature
                  _buildToggleCard(
                    icon: Icons.eighteen_up_rating_rounded,
                    color: Colors.red,
                    title: l10n.yetiskinIcerik18,
                    subtitle: l10n.buHikayeYetiskinIcerikBarindirir,
                    value: _isMature,
                    onChanged: (v) => setState(() => _isMature = v),
                    isDark: isDark,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 48),
            // Right: Codex Originals
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionLabel(l10n.codexOrijinal),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: isDark
                          ? Colors.orange.withValues(alpha: 0.08)
                          : Colors.orange.withValues(alpha: 0.04),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: Colors.orange.withValues(alpha: 0.15)),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.orange.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(Icons.diamond_outlined,
                                  color: Colors.orange, size: 22),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(l10n.codexOriginals1,
                                      style: GoogleFonts.outfit(
                                          fontWeight: FontWeight.w800,
                                          fontSize: 16)),
                                  const SizedBox(height: 2),
                                  Text(l10n.ucretliHikayeOlarakYayinlayin, style: GoogleFonts.outfit(
                                          fontSize: 12, color: Colors.grey)),
                                ],
                              ),
                            ),
                            Switch(
                              value: _isOriginal,
                              activeThumbColor: Colors.orange,
                              onChanged: (v) => setState(() => _isOriginal = v),
                            ),
                          ],
                        ),
                        if (_isOriginal) ...[
                          const SizedBox(height: 20),
                          Divider(color: Colors.orange.withValues(alpha: 0.1)),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(l10n.freeChaptersCountLabel, style: GoogleFonts.outfit(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600)),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.orange.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text("$_freeChapters",
                                    style: GoogleFonts.outfit(
                                        fontWeight: FontWeight.w800,
                                        color: Colors.orange)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              activeTrackColor: Colors.orange,
                              inactiveTrackColor:
                                  Colors.orange.withValues(alpha: 0.1),
                              thumbColor: Colors.orange,
                              overlayColor: Colors.orange.withValues(alpha: 0.1),
                            ),
                            child: Slider(
                              value: _freeChapters.toDouble(),
                              min: 1,
                              max: 10,
                              divisions: 9,
                              onChanged: (v) =>
                                  setState(() => _freeChapters = v.toInt()),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.blue.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.blue.withValues(alpha: 0.3)),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.info_outline, color: Colors.blue, size: 20),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    l10n.codexOriginalsFreeChaptersInfo,
                                    style: GoogleFonts.outfit(
                                      fontSize: 12,
                                      color: Colors.blue,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(l10n.str1Bolum, style: GoogleFonts.outfit(
                                      fontSize: 11, color: Colors.grey)),
                              Text(l10n.str10Bolum, style: GoogleFonts.outfit(
                                      fontSize: 11, color: Colors.grey)),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Summary preview
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: isDark
                          ? Colors.white.withValues(alpha: 0.03)
                          : Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                          color:
                              isDark ? Colors.white10 : Colors.grey.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.dashboard, style: GoogleFonts.outfit(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                color: Colors.grey,
                                letterSpacing: 1.5)),
                        const SizedBox(height: 12),
                        _summaryRow(
                            l10n.baslik,
                            _titleController.text.isEmpty
                                ? "—"
                                : _titleController.text),
                        _summaryRow(
                            l10n.kategori,
                            _selectedCategory != null
                                ? CategoryHelper.getTranslatedCategory(
                                    context, _selectedCategory!)
                                : "—"),
                        _summaryRow(l10n.dil, _storyLanguage ?? "—"),
                        _summaryRow(l10n.etiketler,
                            _tags.isEmpty ? "—" : _tags.join(", ")),
                        _summaryRow(
                            l10n.karakterler,
                            _mainCharacters.isEmpty
                                ? "—"
                                : _mainCharacters.join(", ")),
                        _summaryRow(l10n.yetiskin, _isMature ? l10n.evet : l10n.hayir),
                        _summaryRow(l10n.orijinal, _isOriginal ? l10n.evet : l10n.hayir),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ═══════════════════════════════════════════════════════════
  // FOOTER
  // ═══════════════════════════════════════════════════════════
  Widget _buildFooter(bool isDark, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.fromLTRB(48, 16, 48, 24),
      decoration: BoxDecoration(
        border: Border(
            top: BorderSide(
                color: isDark ? Colors.white10 : Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          // Progress
          Text(l10n.adimcurrentstep13(_currentStep + 1), style: GoogleFonts.outfit(
                fontSize: 13, color: Colors.grey, fontWeight: FontWeight.w600),
          ),
          const Spacer(),
          if (_currentStep > 0)
            TextButton.icon(
              onPressed: () => setState(() => _currentStep--),
              icon: const Icon(Icons.arrow_back_rounded, size: 18),
              label: Text(l10n.geri,
                  style: GoogleFonts.outfit(fontWeight: FontWeight.w600)),
              style: TextButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                foregroundColor: Colors.grey,
              ),
            ),
          const SizedBox(width: 12),
          if (_currentStep < 2)
            ElevatedButton.icon(
              onPressed: () => setState(() => _currentStep++),
              icon: Text(l10n.ileri, style: GoogleFonts.outfit(fontWeight: FontWeight.w700)),
              label: const Icon(Icons.arrow_forward_rounded, size: 18),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
            )
          else
            ElevatedButton.icon(
              onPressed: _canCreate ? _submit : null,
              icon: const Icon(Icons.check_rounded, size: 20),
              label: Text(l10n.createStoryTitle, style: GoogleFonts.outfit(
                      fontWeight: FontWeight.w800, fontSize: 15)),
              style: ElevatedButton.styleFrom(
                backgroundColor: _canCreate ? Colors.orange : Colors.grey,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 36, vertical: 18),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
            ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════
  // REUSABLE WIDGETS
  // ═══════════════════════════════════════════════════════════
  Widget _buildSectionLabel(String text) {
    return Text(text,
        style: GoogleFonts.outfit(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            color: Colors.grey,
            letterSpacing: 1.5));
  }

  Widget _buildStyledTextField(TextEditingController controller, bool isDark,
      {String? hint, int maxLines = 1, TextStyle? style}) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      style: style ??
          GoogleFonts.outfit(color: isDark ? Colors.white : Colors.black87),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.outfit(color: Colors.grey.shade400),
        filled: true,
        fillColor:
            isDark ? Colors.white.withValues(alpha: 0.04) : Colors.grey.shade50,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide:
              BorderSide(color: isDark ? Colors.white10 : Colors.grey.shade200),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide:
              BorderSide(color: isDark ? Colors.white10 : Colors.grey.shade200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.orange, width: 2),
        ),
        contentPadding: const EdgeInsets.all(20),
      ),
    );
  }

  Widget _buildDropdown<T>(
      {T? value,
      required String hint,
      required IconData icon,
      required bool isDark,
      required List<DropdownMenuItem<T>> items,
      required ValueChanged<T?> onChanged}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(16),
        border:
            Border.all(color: isDark ? Colors.white10 : Colors.grey.shade200),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          hint: Row(
            children: [
              Icon(icon, size: 18, color: Colors.grey),
              const SizedBox(width: 12),
              Text(hint, style: GoogleFonts.outfit(color: Colors.grey)),
            ],
          ),
          isExpanded: true,
          dropdownColor: isDark ? const Color(0xFF1E1E24) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          items: items,
          onChanged: onChanged,
          icon: const Icon(Icons.keyboard_arrow_down_rounded),
          padding: const EdgeInsets.symmetric(vertical: 4),
        ),
      ),
    );
  }

  Widget _buildChipInput({
    required TextEditingController controller,
    required List<String> items,
    required String hint,
    required IconData icon,
    required VoidCallback onAdd,
    required Function(String) onRemove,
    required bool isDark,
    required Color chipColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller,
          style: GoogleFonts.outfit(),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.outfit(color: Colors.grey.shade400),
            prefixIcon: Icon(icon, size: 18, color: Colors.grey),
            suffixIcon: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: chipColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Icon(Icons.add_rounded, size: 18, color: chipColor),
              ),
              onPressed: onAdd,
            ),
            filled: true,
            fillColor:
                isDark ? Colors.white.withValues(alpha: 0.04) : Colors.grey.shade50,
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(
                    color: isDark ? Colors.white10 : Colors.grey.shade200)),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(
                    color: isDark ? Colors.white10 : Colors.grey.shade200)),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: chipColor, width: 2)),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          ),
          onSubmitted: (_) => onAdd(),
        ),
        if (items.isNotEmpty) ...[
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: items
                .map((item) => Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: chipColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: chipColor.withValues(alpha: 0.2)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(item,
                              style: GoogleFonts.outfit(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: chipColor)),
                          const SizedBox(width: 6),
                          InkWell(
                            onTap: () => onRemove(item),
                            child: Icon(Icons.close_rounded,
                                size: 14, color: chipColor),
                          ),
                        ],
                      ),
                    ))
                .toList(),
          ),
        ],
      ],
    );
  }

  Widget _buildToggleCard(
      {required IconData icon,
      required Color color,
      required String title,
      required String subtitle,
      required bool value,
      required ValueChanged<bool> onChanged,
      required bool isDark}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.03) : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: value
                ? color.withValues(alpha: 0.3)
                : (isDark ? Colors.white10 : Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: GoogleFonts.outfit(
                        fontWeight: FontWeight.w700, fontSize: 14)),
                Text(subtitle,
                    style:
                        GoogleFonts.outfit(fontSize: 11, color: Colors.grey)),
              ],
            ),
          ),
          Switch(value: value, activeThumbColor: color, onChanged: onChanged),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey)),
          Flexible(
              child: Text(value,
                  style: GoogleFonts.outfit(
                      fontSize: 12, fontWeight: FontWeight.w600),
                  textAlign: TextAlign.end)),
        ],
      ),
    );
  }

  List<Map<String, String>> _getLanguages(AppLocalizations l10n) {
    return [
      {'code': 'tr', 'flag': '🇹🇷', 'name': l10n.turkish},
      {'code': 'en', 'flag': '🇬🇧', 'name': l10n.english},
      {'code': 'hi', 'flag': '🇮🇳', 'name': l10n.hindi},
      {'code': 'ja', 'flag': '🇯🇵', 'name': l10n.japanese},
      {'code': 'ko', 'flag': '🇰🇷', 'name': l10n.korean},
      {'code': 'pt', 'flag': '🇵🇹', 'name': l10n.portuguese},
      {'code': 'zh', 'flag': '🇨🇳', 'name': l10n.chinese},
      {'code': 'ar', 'flag': '🇸🇦', 'name': l10n.arabic},
      {'code': 'ru', 'flag': '🇷🇺', 'name': l10n.russian},
      {'code': 'de', 'flag': '🇩🇪', 'name': l10n.german},
      {'code': 'fr', 'flag': '🇫🇷', 'name': l10n.french},
      {'code': 'es', 'flag': '🇪🇸', 'name': l10n.spanish},
      {'code': 'it', 'flag': '🇮🇹', 'name': l10n.italian},
    ];
  }
}
