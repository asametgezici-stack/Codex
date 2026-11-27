import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/utils/category_helper.dart';
import 'package:codex_app/data/global_data.dart';
import 'package:codex_app/services/app_config_service.dart';

import '../widgets/writer/cover_picker.dart';
import '../widgets/writer/story_settings_section.dart';
import '../widgets/writer/tag_and_character_input.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CreateStoryScreen extends ConsumerStatefulWidget {
  const CreateStoryScreen({super.key});

  @override
  ConsumerState<CreateStoryScreen> createState() => _CreateStoryScreenState();
}

class _CreateStoryScreenState extends ConsumerState<CreateStoryScreen> {
  final _titleController = TextEditingController();
  final _summaryController = TextEditingController();
  final _tagController = TextEditingController();
  final _charactersController = TextEditingController();

  File? _selectedImage;
  bool _copyrightAccepted = false;
  final ImagePicker _picker = ImagePicker();

  final List<String> _selectedCategories = [];
  final List<String> _tags = [];
  final List<String> _mainCharacters = [];
  String? _targetAudience;
  bool _isMature = false;
  bool _isOriginal = false;
  int _freeChapters = 3;
  String? _copyrightType;
  String? _storyLanguage; // Null initially to enforce selection

  String _storyFormat = 'text'; // 'text', 'audio', or 'interactive'
  bool _isFanfic = false;
  String? _originalStoryId;
  String? _originalStoryTitle;

  bool get _canCreate =>
      _copyrightAccepted &&
      _titleController.text.isNotEmpty &&
      _selectedCategories.isNotEmpty &&
      _storyLanguage != null;

  @override
  void initState() {
    super.initState();
    _titleController.addListener(() => setState(() {}));
  }

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery, maxWidth: 1920, imageQuality: 90);
    if (pickedFile != null) {
      setState(() => _selectedImage = File(pickedFile.path));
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
    final charName = _charactersController.text.trim();
    if (charName.isNotEmpty && !_mainCharacters.contains(charName)) {
      setState(() {
        _mainCharacters.add(charName);
        _charactersController.clear();
      });
    }
  }

  void _showCategoryPicker(AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (modalContext) => StatefulBuilder(
        builder: (sheetContext, setSheetState) => Container(
          height: 550,
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Text(l10n.categorySelectLabel,
                  style: GoogleFonts.montserrat(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.builder(
                  itemCount: allAppCategories.length,
                  itemBuilder: (ctx, index) {
                    final cat = allAppCategories[index];
                    return CheckboxListTile(
                      title: Text(
                          CategoryHelper.getTranslatedCategory(context, cat)),
                      value: _selectedCategories.contains(cat),
                      activeColor: Colors.orange,
                      onChanged: (val) {
                        setSheetState(() {
                          _selectedCategories.clear();
                          if (val == true) {
                            _selectedCategories.add(cat);
                          }
                        });

                        // Auto-set mature flag for Adult category
                        if (cat == 'Yetişkin') {
                          setState(() => _isMature = val == true);
                        } else if (_isMature && val == true) {
                          // If switching TO another category, turn off mature (optional, depends on if multiple cats allowed)
                          // Since we clear list above, we are switching.
                          setState(() => _isMature = false);
                        }

                        setState(() {});
                      },
                    );
                  },
                ),
              ),
              ElevatedButton(
                  onPressed: () => Navigator.pop(modalContext),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12))),
                  child: Text(l10n.ok,
                      style: const TextStyle(color: Colors.white))),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final primaryColor = AppConfig.primaryColor;

    final audienceOptions = [l10n.youngAdult, l10n.newAdult, l10n.adult];

    final copyrightTypes = [
      {
        'id': 'allRightsReserved',
        'title': l10n.allRightsReserved,
        'desc': l10n.allRightsReservedDesc,
        'icon': Icons.copyright,
      },
      {
        'id': 'publicDomain',
        'title': l10n.publicDomain,
        'desc': l10n.publicDomainDesc,
        'icon': Icons.public,
      },
      {
        'id': 'creativeCommonsAttribution',
        'title': l10n.creativeCommonsAttribution,
        'desc': l10n.creativeCommonsAttributionDesc,
        'icon': Icons.copyright,
      },
      {
        'id': 'creativeCommonsNonCommercial',
        'title': l10n.creativeCommonsNonCommercial,
        'desc': l10n.creativeCommonsNonCommercialDesc,
        'icon': Icons.copyright,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.createStoryTitle,
            style: GoogleFonts.montserrat(
                fontWeight: FontWeight.bold, fontSize: 18)),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        iconTheme: IconThemeData(color: theme.colorScheme.onSurface),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _canCreate
            ? () {
                Navigator.pop(context, {
                  "title": _titleController.text,
                  "summary": _summaryController.text,
                  "img": _selectedImage?.path,
                  "categories": _selectedCategories,
                  "tags": _tags,
                  "targetAudience": _targetAudience,
                  "isMature": _isMature,
                  "isLocalImage": _selectedImage != null,
                  "isOriginal": _isOriginal,
                  "freeChapters": _freeChapters,
                  "copyright": _copyrightType ?? 'allRightsReserved',
                  "mainCharacters": _mainCharacters,
                  "language": _storyLanguage ?? 'tr',
                  "isAudioStory":
                      _storyFormat == 'audio', // For backwards compatibility
                  "storyFormat": _storyFormat,
                  "isFanfic": _isFanfic,
                  "originalStoryId": _originalStoryId,
                });
              }
            : null,
        label: Text(l10n.createButton,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold)),
        icon: const Icon(Icons.check, color: Colors.white),
        backgroundColor: _canCreate ? primaryColor : Colors.grey,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 840),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 80),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CoverPicker(
                  selectedImage: _selectedImage,
                  onPick: _pickImage,
                ),
                const SizedBox(height: 32),
                _buildTitleAndSummary(l10n),
                const SizedBox(height: 24),
                StorySettingsSection(
                  isOriginal: _isOriginal,
                  isMature: _isMature,
                  freeChapters: _freeChapters,
                  primaryColor: primaryColor,
                  onOriginalChanged: (v) => setState(() => _isOriginal = v),
                  onMatureChanged: (v) => setState(() => _isMature = v),
                  onFreeChaptersChanged: (v) => setState(() => _freeChapters = v),
                ),
                const SizedBox(height: 24),
                _buildFanficToggle(l10n),
                const SizedBox(height: 32),
                _buildStoryFormatSelector(l10n),
                const SizedBox(height: 32),
                _buildSectionTitle(l10n.storyLanguage),
                _buildLanguageSelector(l10n, theme),
                const SizedBox(height: 32),
                _buildSectionTitle(l10n.categorySelectLabel),
                _buildCategorySelector(l10n, theme),
                const SizedBox(height: 32),
                _buildSectionTitle(l10n.charactersLabel),
                TagAndCharacterInput(
                  controller: _charactersController,
                  items: _mainCharacters,
                  hintText: l10n.addCharacterLabel,
                  icon: Icons.person_outline,
                  onAdd: _addCharacter,
                  onDelete: (v) => setState(() => _mainCharacters.remove(v)),
                ),
                const SizedBox(height: 32),
                _buildSectionTitle(l10n.addTagLabel),
                TagAndCharacterInput(
                  controller: _tagController,
                  items: _tags,
                  hintText: l10n.addTagHint,
                  icon: Icons.tag,
                  onAdd: _addTag,
                  onDelete: (v) => setState(() => _tags.remove(v)),
                  isTag: true,
                ),
                const SizedBox(height: 32),
                const Divider(thickness: 1),
                const SizedBox(height: 16),
                _buildSectionTitle(l10n.copyrightsLabel),
                _buildCopyrightSelector(l10n, copyrightTypes),
                const SizedBox(height: 12),
                CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    value: _copyrightAccepted,
                    activeColor: Colors.green,
                    onChanged: (v) => setState(() => _copyrightAccepted = v!),
                    title: Text(l10n.copyrightAcceptLabel,
                        style: const TextStyle(fontSize: 12)),
                    controlAffinity: ListTileControlAffinity.leading),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategorySelector(AppLocalizations l10n, ThemeData theme) {
      final l10n = AppLocalizations.of(context)!;
    return InkWell(
      onTap: () => _showCategoryPicker(l10n),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          border: Border.all(color: theme.colorScheme.outline.withValues(alpha: 0.5)),
          borderRadius: BorderRadius.circular(12),
          color: theme.colorScheme.surface,
        ),
        child: Row(children: [
          Icon(Icons.category_outlined, color: theme.colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              _selectedCategories.isEmpty
                  ? l10n.pickCategory
                  : _selectedCategories
                      .map((c) =>
                          CategoryHelper.getTranslatedCategory(context, c))
                      .join(", "),
              style: GoogleFonts.lato(
                  fontSize: 16,
                  fontWeight: _selectedCategories.isEmpty
                      ? FontWeight.normal
                      : FontWeight.bold),
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: Colors.grey)
        ]),
      ),
    );
  }

  Widget _buildTitleAndSummary(AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: _titleController,
          style:
              GoogleFonts.montserrat(fontSize: 24, fontWeight: FontWeight.bold),
          decoration: InputDecoration(
            labelText: l10n.storyTitleLabel,
            labelStyle: GoogleFonts.montserrat(
                color: Theme.of(context).colorScheme.primary),
            hintText: l10n.storyTitleHint,
            border: InputBorder.none,
            floatingLabelBehavior: FloatingLabelBehavior.always,
          ),
        ),
        const Divider(thickness: 1.5),
        const SizedBox(height: 16),
        TextFormField(
          controller: _summaryController,
          maxLines: 5,
          style: GoogleFonts.lato(fontSize: 16, height: 1.5),
          decoration: InputDecoration(
            labelText: l10n.descriptionIntroLabel,
            hintText: l10n.storySummaryHint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                  color:
                      Theme.of(context).colorScheme.outline.withValues(alpha: 0.5)),
            ),
            floatingLabelBehavior: FloatingLabelBehavior.always,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(title.toUpperCase(),
            style: GoogleFonts.montserrat(
                fontWeight: FontWeight.bold,
                fontSize: 12,
                color: Colors.blueGrey[600],
                letterSpacing: 1.1)));
  }

  Widget _buildLanguageSelector(AppLocalizations l10n, ThemeData theme) {
      final l10n = AppLocalizations.of(context)!;
    final List<Map<String, String>> languages = [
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

    return DropdownButtonFormField<String>(
      isExpanded: true,
      value: _storyLanguage,
      decoration: InputDecoration(
        hintText: l10n
            .pickCategory, // Generic hint if language pick hint doesn't exist
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        prefixIcon: const Icon(Icons.language),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      items: languages
          .map((lang) => DropdownMenuItem(
                value: lang['code'],
                child: Row(
                  children: [
                    Text(lang['flag']!, style: const TextStyle(fontSize: 18)),
                    const SizedBox(width: 12),
                    Text(lang['name']!),
                  ],
                ),
              ))
          .toList(),
      onChanged: (val) => setState(() => _storyLanguage = val),
      validator: (value) => value == null ? l10n.pickCategory : null,
    );
  }

  Widget _buildStoryFormatSelector(AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(
            l10n.storyFormat ?? "Hikaye Formatı"), // Fallback if l10n missing
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: isDark ? Colors.grey[850] : Colors.grey[200],
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              // Written Story Option
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _storyFormat = 'text'),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: _storyFormat == 'text'
                          ? (isDark ? Colors.grey[800] : Colors.white)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: _storyFormat == 'text'
                          ? [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 8,
                              )
                            ]
                          : null,
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.menu_book_rounded,
                          size: 32,
                          color: _storyFormat == 'text'
                              ? Colors.orange
                              : Colors.grey[500],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n.writtenStory ?? "Yazılı",
                          style: GoogleFonts.montserrat(
                            fontWeight: _storyFormat == 'text'
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: _storyFormat == 'text'
                                ? (isDark ? Colors.white : Colors.black87)
                                : Colors.grey[500],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n.writeText ?? "Bölümler halinde",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Audio Story Option
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _storyFormat = 'audio'),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: _storyFormat == 'audio'
                          ? (isDark ? Colors.grey[800] : Colors.white)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: _storyFormat == 'audio'
                          ? [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 8,
                              )
                            ]
                          : null,
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.mic_rounded,
                          size: 32,
                          color: _storyFormat == 'audio'
                              ? Colors.orange
                              : Colors.grey[500],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n.audioStory ?? "Sesli",
                          style: GoogleFonts.montserrat(
                            fontWeight: _storyFormat == 'audio'
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: _storyFormat == 'audio'
                                ? (isDark ? Colors.white : Colors.black87)
                                : Colors.grey[500],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n.recordAudio ?? "Podcast tarzı",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Interactive Story Option
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _storyFormat = 'interactive'),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: _storyFormat == 'interactive'
                          ? (isDark ? Colors.grey[800] : Colors.white)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: _storyFormat == 'interactive'
                          ? [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 8,
                              )
                            ]
                          : null,
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.call_split_rounded, // or alt_route
                          size: 32,
                          color: _storyFormat == 'interactive'
                              ? Colors.orange
                              : Colors.grey[500],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n.formatInteractive,
                          style: GoogleFonts.montserrat(
                            fontWeight: _storyFormat == 'interactive'
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: _storyFormat == 'interactive'
                                ? (isDark ? Colors.white : Colors.black87)
                                : Colors.grey[500],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n.interactiveStoryDesc.substring(0, 15) + "...",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // Info text for audio story
        if (_storyFormat == 'audio')
          Container(
            margin: const EdgeInsets.only(top: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.orange.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.orange.withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline, color: Colors.orange[700], size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.audioStoryInfo ?? "Sesli kitap bilgisi",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.orange[700],
                    ),
                  ),
                ),
              ],
            ),
          ),

        // Info text for interactive story
        if (_storyFormat == 'interactive')
          Container(
            margin: const EdgeInsets.only(top: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.orange.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.orange.withValues(alpha: 0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.route_outlined,
                        color: Colors.orange[700], size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(l10n.interaktifHikayelerdeOkurlarYaptiklari, style: TextStyle(
                          fontSize: 12,
                          color: Colors.orange[700],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.warning_amber_rounded,
                        color: Colors.orange, size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(l10n.uyariDallananHikayelerYazmak, style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange[800],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildCopyrightSelector(
      AppLocalizations l10n, List<Map<String, dynamic>> types) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Column(
      children: types.map((type) {
        final isSelected = _copyrightType == type['id'];
        return GestureDetector(
          onTap: () => setState(() => _copyrightType = type['id']),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isSelected
                  ? Colors.blue.withValues(alpha: 0.1)
                  : (isDark ? Colors.grey[850] : Colors.grey[100]),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected ? Colors.blue : Colors.transparent,
                width: 2,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  type['icon'] as IconData,
                  color: isSelected ? Colors.blue : Colors.grey,
                  size: 28,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        type['title'] as String,
                        style: GoogleFonts.montserrat(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: isSelected
                              ? Colors.blue
                              : (isDark ? Colors.white : Colors.black87),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        type['desc'] as String,
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark ? Colors.white70 : Colors.black54,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                if (isSelected)
                  const Icon(Icons.check_circle, color: Colors.blue, size: 20),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildFanficToggle(AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: _isFanfic
                ? Colors.teal.withValues(alpha: 0.08)
                : (isDark ? Colors.grey[850] : Colors.grey[100]),
            borderRadius: BorderRadius.circular(16),
            border: _isFanfic
                ? Border.all(color: Colors.teal.withValues(alpha: 0.4))
                : null,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Icon(Icons.auto_stories,
                      color: _isFanfic ? Colors.teal : Colors.grey, size: 24),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.fanficCreateLabel,
                            style: GoogleFonts.montserrat(
                                fontWeight: FontWeight.w600, fontSize: 14)),
                        Text(l10n.baskaBirHikayedenIlham, style: TextStyle(
                                fontSize: 11,
                                color:
                                    isDark ? Colors.white38 : Colors.grey)),
                      ],
                    ),
                  ),
                  Switch(
                    value: _isFanfic,
                    activeColor: Colors.teal,
                    onChanged: (v) => setState(() {
                      _isFanfic = v;
                      if (!v) {
                        _originalStoryId = null;
                        _originalStoryTitle = null;
                      }
                    }),
                  ),
                ],
              ),
              if (_isFanfic) ...[
                const SizedBox(height: 12),
                TextFormField(
                  decoration: InputDecoration(
                    hintText: l10n.fanficSelectOriginal,
                    prefixIcon:
                        const Icon(Icons.search, color: Colors.teal, size: 20),
                    filled: true,
                    fillColor: isDark
                        ? Colors.white.withValues(alpha: 0.05)
                        : Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                  ),
                  onChanged: (val) {
                    // In a full implementation, this would search stories
                    setState(() => _originalStoryTitle = val);
                  },
                ),
                if (_originalStoryTitle != null &&
                    _originalStoryTitle!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.teal.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(l10n.fanficBadge,
                              style: GoogleFonts.outfit(
                                  color: Colors.teal,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
