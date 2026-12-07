import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/utils/category_helper.dart';
import 'package:codex_app/data/global_data.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';

import '../widgets/writer/cover_picker.dart';
import '../widgets/writer/story_settings_section.dart';
import '../widgets/writer/tag_and_character_input.dart';
import '../services/user_session_stream.dart';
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

  bool get _isAdmin {
    final u = UserSessionStream.instance.latestData;
    return u?['isAdmin'] == true || u?['role'] == 'admin';
  }

  String _storyFormat = 'text'; // 'text', 'audio', or 'interactive'
  bool _isFanfic = false;
  String? _originalStoryId;
  String? _originalStoryTitle;
  bool _schedulePublish = false;
  DateTime? _scheduledPublishAt;

  bool get _canCreate =>
      _copyrightAccepted &&
      _titleController.text.isNotEmpty &&
      _selectedCategories.isNotEmpty &&
      _storyLanguage != null;

  @override
  void initState() {
    super.initState();
    _titleController.addListener(_onTitleChanged);
  }

  void _onTitleChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _titleController.removeListener(_onTitleChanged);
    _titleController.dispose();
    _summaryController.dispose();
    _tagController.dispose();
    _charactersController.dispose();
    super.dispose();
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

  String _formatScheduleDateTime(DateTime dt) {
    final d = dt.day.toString().padLeft(2, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final h = dt.hour.toString().padLeft(2, '0');
    final min = dt.minute.toString().padLeft(2, '0');
    return '$d.$m.${dt.year} $h:$min';
  }

  Future<void> _pickScheduleDateTime() async {
    final l10n = AppLocalizations.of(context)!;
    final now = DateTime.now();
    final initial = (_scheduledPublishAt != null &&
            _scheduledPublishAt!.isAfter(now))
        ? _scheduledPublishAt!
        : now.add(const Duration(days: 1));
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (pickedDate == null || !mounted) return;
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    if (pickedTime == null || !mounted) return;
    final selected = DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );
    if (!selected.isAfter(DateTime.now())) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.studioScheduleMustBeFuture),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }
    setState(() {
      _schedulePublish = true;
      _scheduledPublishAt = selected;
    });
  }

  void _showCategoryPicker(AppLocalizations l10n) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (modalContext) => StatefulBuilder(
        builder: (sheetContext, setSheetState) {
          final t = sheetContext.folio;
          return Container(
            height: 560,
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
            decoration: BoxDecoration(
              color: t.surfaceCard,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(FolioMetrics.outerRadius),
              ),
              border: Border.all(
                color: t.borderSubtle,
                width: FolioMetrics.hairline,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: t.inkMuted.withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Flexible(
                      child: FolioMonoBadge(
                        label: folioUpper(context, l10n.categorySelectLabel),
                        backgroundColor: t.signalCoral.withValues(alpha: 0.12),
                        textColor: t.signalCoral,
                        borderColor: t.signalCoral.withValues(alpha: 0.3),
                        fontSize: 12,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 5,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Expanded(
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: allAppCategories.length,
                    itemBuilder: (ctx, index) {
                      final cat = allAppCategories[index];
                      return CheckboxListTile(
                        title: Text(
                          CategoryHelper.getTranslatedCategory(context, cat),
                          style: FolioTypography.body(
                            color: t.inkPrimary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        value: _selectedCategories.contains(cat),
                        activeColor: t.signalCoral,
                        checkColor: Colors.white,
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
                            setState(() => _isMature = false);
                          }

                          setState(() {});
                        },
                      );
                    },
                  ),
                ),
                const SizedBox(height: 12),
                FolioTactileButton(
                  label: l10n.ok,
                  variant: FolioButtonVariant.primaryCoral,
                  expanded: true,
                  onPressed: () => Navigator.pop(modalContext),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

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

    final List<String> missingFields = [
      if (_titleController.text.trim().isEmpty) l10n.editorPicksTitleLabel,
      if (_storyLanguage == null) l10n.dilLanguage,
      if (_selectedCategories.isEmpty) l10n.kategori,
      if (!_copyrightAccepted) l10n.webFieldCopyrightAccept,
    ];

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Center(
            child: FolioIconButton(
              icon: Icons.arrow_back_rounded,
              size: 40,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ),
        title: Row(
          children: [
            Flexible(
              child: FolioMonoBadge(
                label: folioUpper(context, l10n.createStoryTitle),
                backgroundColor: t.signalCoral.withValues(alpha: 0.12),
                textColor: t.signalCoral,
                borderColor: t.signalCoral.withValues(alpha: 0.3),
                fontSize: 12,
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 5,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: t.borderSubtle),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: t.surfaceCard,
          border: Border(
            top: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
          ),
        ),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        child: SafeArea(
          top: false,
          child: FolioTactileButton(
            label: l10n.createButton,
            leadingIcon: Icons.check_rounded,
            trailingArrow: true,
            expanded: true,
            height: 50,
            variant: _canCreate
                ? FolioButtonVariant.primaryCoral
                : FolioButtonVariant.tonalSurface,
            onPressed: _canCreate
                ? () {
                    if (_schedulePublish &&
                        (_scheduledPublishAt == null ||
                            !_scheduledPublishAt!.isAfter(DateTime.now()))) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(l10n.studioScheduleMustBeFuture),
                          backgroundColor: Colors.redAccent,
                        ),
                      );
                      return;
                    }
                    Navigator.pop(context, {
                      "title": _titleController.text,
                      "summary": _summaryController.text,
                      "img": _selectedImage?.path,
                      "categories": _selectedCategories,
                      "tags": _tags,
                      "targetAudience": _targetAudience,
                      "isMature": _isMature,
                      "isLocalImage": _selectedImage != null,
                      "isOriginal": _isAdmin ? _isOriginal : false,
                      "freeChapters": _freeChapters.clamp(0, 50),
                      "copyright": _copyrightType ?? 'allRightsReserved',
                      "mainCharacters": _mainCharacters,
                      "language": _storyLanguage ?? 'tr',
                      "isAudioStory": _storyFormat == 'audio',
                      "storyFormat": _storyFormat,
                      "isFanfic": _isFanfic,
                      "originalStoryId": _originalStoryId,
                      "isScheduled":
                          _schedulePublish && _scheduledPublishAt != null,
                      if (_schedulePublish && _scheduledPublishAt != null)
                        "scheduledPublishAt": _scheduledPublishAt,
                    });
                  }
                : () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          l10n.missingFieldsListMsg(missingFields.join(", ")),
                        ),
                        backgroundColor: t.signalCoral,
                      ),
                    );
                  },
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 840),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CoverPicker(
                  selectedImage: _selectedImage,
                  onPick: _pickImage,
                ),
                const SizedBox(height: 24),
                _buildTitleAndSummary(l10n),
                const SizedBox(height: 20),
                StorySettingsSection(
                  isOriginal: _isOriginal,
                  isMature: _isMature,
                  freeChapters: _freeChapters,
                  canEditOriginal: _isAdmin,
                  primaryColor: t.signalCoral,
                  onOriginalChanged: (v) => setState(() => _isOriginal = v),
                  onMatureChanged: (v) => setState(() => _isMature = v),
                  onFreeChaptersChanged: (v) => setState(() => _freeChapters = v),
                ),
                const SizedBox(height: 20),
                _buildFanficToggle(l10n),
                const SizedBox(height: 24),
                _buildStoryFormatSelector(l10n),
                const SizedBox(height: 24),
                _buildSectionTitle(l10n.storyLanguage),
                _buildLanguageSelector(l10n),
                const SizedBox(height: 24),
                _buildSectionTitle(l10n.categorySelectLabel),
                _buildCategorySelector(l10n),
                const SizedBox(height: 24),
                _buildSectionTitle(l10n.charactersLabel),
                TagAndCharacterInput(
                  controller: _charactersController,
                  items: _mainCharacters,
                  hintText: l10n.addCharacterLabel,
                  icon: Icons.person_outline,
                  onAdd: _addCharacter,
                  onDelete: (v) => setState(() => _mainCharacters.remove(v)),
                ),
                const SizedBox(height: 24),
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
                const SizedBox(height: 24),
                _buildPublishScheduleSection(l10n),
                const SizedBox(height: 24),
                Divider(thickness: FolioMetrics.hairline, color: t.borderSubtle),
                const SizedBox(height: 16),
                _buildSectionTitle(l10n.copyrightsLabel),
                _buildCopyrightSelector(l10n, copyrightTypes),
                const SizedBox(height: 10),
                FolioBentoCard(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  borderRadius: FolioMetrics.midRadius,
                  child: CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    value: _copyrightAccepted,
                    activeColor: t.signalCoral,
                    checkColor: Colors.white,
                    onChanged: (v) => setState(() => _copyrightAccepted = v!),
                    title: Text(
                      l10n.copyrightAcceptLabel,
                      style: FolioTypography.body(
                        fontSize: 12.5,
                        color: t.inkPrimary,
                      ),
                    ),
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                ),
                if (missingFields.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  FolioBentoCard(
                    backgroundColor: t.signalCoral.withValues(alpha: 0.08),
                    borderColor: t.signalCoral.withValues(alpha: 0.3),
                    borderRadius: FolioMetrics.midRadius,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          size: 16,
                          color: t.signalCoral,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            l10n.webMissingFieldsToContinue(missingFields.join(" · ")),
                            style: FolioTypography.mono(
                              fontSize: 11.5,
                              color: t.signalCoral,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategorySelector(AppLocalizations l10n) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    return FolioBentoCard(
      onTap: () => _showCategoryPicker(l10n),
      borderRadius: FolioMetrics.midRadius,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        children: [
          Icon(Icons.category_outlined, color: t.signalCoral, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              _selectedCategories.isEmpty
                  ? l10n.pickCategory
                  : _selectedCategories
                      .map((c) =>
                          CategoryHelper.getTranslatedCategory(context, c))
                      .join(", "),
              style: FolioTypography.body(
                fontSize: 15,
                fontWeight: _selectedCategories.isEmpty
                    ? FontWeight.w400
                    : FontWeight.w700,
                color: _selectedCategories.isEmpty
                    ? t.inkMuted
                    : t.inkPrimary,
              ),
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: t.inkMuted),
        ],
      ),
    );
  }

  Widget _buildTitleAndSummary(AppLocalizations l10n) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    return FolioBentoCard(
      padding: const EdgeInsets.all(16),
      borderRadius: FolioMetrics.outerRadius,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              FolioMonoBadge(
                label: folioUpper(context, l10n.storyTitleLabel),
                icon: Icons.title_rounded,
                backgroundColor: t.signalCoral.withValues(alpha: 0.12),
                textColor: t.signalCoral,
                borderColor: t.signalCoral.withValues(alpha: 0.34),
                fontSize: 11,
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              ),
              const Spacer(),
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: _titleController,
                builder: (context, val, _) {
                  final len = val.text.length;
                  return FolioMonoBadge(
                    label: '$len/80',
                    backgroundColor: t.surfaceElevated,
                    textColor: len >= 75 ? t.signalCoral : t.inkMuted,
                    borderColor: t.borderSubtle,
                    fontSize: 10,
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 10),
          TextFormField(
            controller: _titleController,
            maxLength: 80,
            inputFormatters: [LengthLimitingTextInputFormatter(80)],
            buildCounter: (
              context, {
              required currentLength,
              required isFocused,
              required maxLength,
            }) =>
                const SizedBox.shrink(),
            style: FolioTypography.display(
              fontSize: 20,
              color: t.inkPrimary,
            ),
            decoration: InputDecoration(
              hintText: l10n.storyTitleHint,
              hintStyle: FolioTypography.body(
                fontSize: 15,
                color: t.inkMuted,
              ),
              filled: true,
              fillColor: t.surfaceElevated,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                borderSide: BorderSide(
                  color: t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                borderSide: BorderSide(
                  color: t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                borderSide: BorderSide(
                  color: t.signalCoral,
                  width: 1.5,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Divider(thickness: FolioMetrics.hairline, color: t.borderSubtle),
          const SizedBox(height: 14),
          Row(
            children: [
              FolioMonoBadge(
                label: folioUpper(context, l10n.descriptionIntroLabel),
                icon: Icons.short_text_rounded,
                backgroundColor: t.petrolTeal.withValues(alpha: 0.12),
                textColor: t.petrolTeal,
                borderColor: t.petrolTeal.withValues(alpha: 0.34),
                fontSize: 11,
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              ),
              const Spacer(),
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: _summaryController,
                builder: (context, val, _) {
                  final len = val.text.length;
                  final nearLimit = len >= 450;
                  final atLimit = len >= 500;
                  return FolioMonoBadge(
                    label: '$len / 500',
                    backgroundColor: atLimit
                        ? t.statusDanger.withValues(alpha: 0.14)
                        : (nearLimit
                            ? t.signalCoral.withValues(alpha: 0.12)
                            : t.surfaceElevated),
                    textColor: atLimit
                        ? t.statusDanger
                        : (nearLimit ? t.signalCoral : t.inkSecondary),
                    borderColor: atLimit
                        ? t.statusDanger.withValues(alpha: 0.4)
                        : t.borderSubtle,
                    fontSize: 10.5,
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 10),
          TextFormField(
            controller: _summaryController,
            maxLines: 5,
            maxLength: 500,
            inputFormatters: [LengthLimitingTextInputFormatter(500)],
            buildCounter: (
              context, {
              required currentLength,
              required isFocused,
              required maxLength,
            }) =>
                const SizedBox.shrink(),
            style: FolioTypography.body(
              fontSize: 15,
              color: t.inkPrimary,
              height: 1.5,
            ),
            decoration: InputDecoration(
              hintText: l10n.storySummaryHint,
              hintStyle: FolioTypography.body(
                fontSize: 14,
                color: t.inkMuted,
              ),
              filled: true,
              fillColor: t.surfaceElevated,
              contentPadding: const EdgeInsets.all(14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                borderSide: BorderSide(
                  color: t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                borderSide: BorderSide(
                  color: t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                borderSide: BorderSide(
                  color: t.signalCoral,
                  width: 1.5,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.info_outline_rounded, size: 13, color: t.inkMuted),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  l10n.storyIntroMax500,
                  style: FolioTypography.body(
                    fontSize: 12,
                    color: t.inkMuted,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    final t = context.folio;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            width: 3,
            height: 14,
            decoration: BoxDecoration(
              color: t.signalCoral,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            title.toUpperCase(),
            style: FolioTypography.mono(
              fontSize: 11,
              color: t.inkMuted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageSelector(AppLocalizations l10n) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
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
      initialValue: _storyLanguage,
      dropdownColor: t.surfaceCard,
      style: FolioTypography.body(color: t.inkPrimary, fontSize: 15),
      decoration: InputDecoration(
        hintText: l10n.pickCategory,
        hintStyle: FolioTypography.body(color: t.inkMuted),
        filled: true,
        fillColor: t.surfaceCard,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          borderSide: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          borderSide: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          borderSide: BorderSide(color: t.signalCoral, width: 1.4),
        ),
        prefixIcon: Icon(Icons.language_rounded, color: t.petrolTeal),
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
                    Text(
                      lang['name']!,
                      style: FolioTypography.body(color: t.inkPrimary),
                    ),
                  ],
                ),
              ))
          .toList(),
      onChanged: (val) => setState(() => _storyLanguage = val),
      validator: (value) => value == null ? l10n.pickCategory : null,
    );
  }

  Widget _buildStoryFormatSelector(AppLocalizations l10n) {
    final t = context.folio;

    Widget buildOption({
      required String formatKey,
      required IconData icon,
      required String title,
      required String subtitle,
    }) {
      final bool selected = _storyFormat == formatKey;
      return Expanded(
        child: GestureDetector(
          onTap: () => setState(() => _storyFormat = formatKey),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
            decoration: BoxDecoration(
              color: selected ? t.contrastBlock : Colors.transparent,
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius - 2),
            ),
            child: Column(
              children: [
                Icon(
                  icon,
                  size: 28,
                  color: selected ? t.signalCoral : t.inkMuted,
                ),
                const SizedBox(height: 8),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: FolioTypography.display(
                    fontSize: 13,
                    color: selected ? t.contrastInk : t.inkSecondary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FolioTypography.mono(
                    fontSize: 9.5,
                    color: selected
                        ? t.contrastInk.withValues(alpha: 0.72)
                        : t.inkMuted,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(l10n.storyFormat),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: t.surfaceCard,
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            border: Border.all(
              color: t.borderSubtle,
              width: FolioMetrics.hairline,
            ),
          ),
          child: Row(
            children: [
              buildOption(
                formatKey: 'text',
                icon: Icons.menu_book_rounded,
                title: l10n.writtenStory,
                subtitle: l10n.writeText,
              ),
              buildOption(
                formatKey: 'audio',
                icon: Icons.mic_rounded,
                title: l10n.audioStory,
                subtitle: l10n.recordAudio,
              ),
              buildOption(
                formatKey: 'interactive',
                icon: Icons.call_split_rounded,
                title: l10n.formatInteractive,
                subtitle: l10n.webBranchingFictionUpper,
              ),
            ],
          ),
        ),
        if (_storyFormat == 'audio')
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: FolioBentoCard(
              backgroundColor: t.petrolTeal.withValues(alpha: 0.08),
              borderColor: t.petrolTeal.withValues(alpha: 0.3),
              borderRadius: FolioMetrics.midRadius,
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Icon(Icons.info_outline_rounded,
                      color: t.petrolTeal, size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      l10n.audioStoryInfo,
                      style: FolioTypography.body(
                        fontSize: 12.5,
                        color: t.petrolTeal,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        if (_storyFormat == 'interactive')
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: FolioBentoCard(
              backgroundColor: t.signalCoral.withValues(alpha: 0.08),
              borderColor: t.signalCoral.withValues(alpha: 0.3),
              borderRadius: FolioMetrics.midRadius,
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.route_outlined,
                          color: t.signalCoral, size: 20),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          l10n.interaktifHikayelerdeOkurlarYaptiklari,
                          style: FolioTypography.body(
                            fontSize: 12.5,
                            color: t.inkPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.warning_amber_rounded,
                          color: t.signalCoral, size: 20),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          l10n.uyariDallananHikayelerYazmak,
                          style: FolioTypography.body(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: t.signalCoral,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildCopyrightSelector(
      AppLocalizations l10n, List<Map<String, dynamic>> types) {
    final t = context.folio;

    return Column(
      children: types.map((type) {
        final isSelected = _copyrightType == type['id'];
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: FolioBentoCard(
            onTap: () => setState(() => _copyrightType = type['id']),
            backgroundColor: isSelected
                ? t.petrolTeal.withValues(alpha: 0.08)
                : t.surfaceCard,
            borderColor: isSelected ? t.petrolTeal : t.borderSubtle,
            borderRadius: FolioMetrics.midRadius,
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  type['icon'] as IconData,
                  color: isSelected ? t.petrolTeal : t.inkMuted,
                  size: 24,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        type['title'] as String,
                        style: FolioTypography.display(
                          fontSize: 14.5,
                          color: isSelected ? t.petrolTeal : t.inkPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        type['desc'] as String,
                        style: FolioTypography.body(
                          fontSize: 12.5,
                          color: t.inkSecondary,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                if (isSelected)
                  Icon(Icons.check_circle_rounded,
                      color: t.petrolTeal, size: 20),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPublishScheduleSection(AppLocalizations l10n) {
    final t = context.folio;
    const amber = Color(0xFFD97706);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(l10n.studioScheduleTitle),
        FolioBentoCard(
          backgroundColor:
              _schedulePublish ? amber.withValues(alpha: 0.08) : t.surfaceCard,
          borderColor:
              _schedulePublish ? amber.withValues(alpha: 0.45) : t.borderSubtle,
          borderRadius: FolioMetrics.outerRadius,
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() {
                        _schedulePublish = false;
                      }),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 10),
                        decoration: BoxDecoration(
                          color: !_schedulePublish
                              ? t.contrastBlock
                              : t.surfaceElevated,
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.midRadius),
                          border: Border.all(
                            color: !_schedulePublish
                                ? t.contrastBlock
                                : t.borderSubtle,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.edit_note_rounded,
                              size: 16,
                              color: !_schedulePublish
                                  ? t.contrastInk
                                  : t.inkSecondary,
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                l10n.studioPublishOptionDraft,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: FolioTypography.body(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: !_schedulePublish
                                      ? t.contrastInk
                                      : t.inkSecondary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _schedulePublish = true;
                          _scheduledPublishAt ??= DateTime.now()
                              .add(const Duration(days: 1))
                              .copyWith(hour: 18, minute: 0, second: 0);
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 10),
                        decoration: BoxDecoration(
                          color: _schedulePublish ? amber : t.surfaceElevated,
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.midRadius),
                          border: Border.all(
                            color: _schedulePublish ? amber : t.borderSubtle,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.schedule_send_rounded,
                              size: 16,
                              color: _schedulePublish
                                  ? Colors.white
                                  : t.inkSecondary,
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                l10n.studioPublishOptionSchedule,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: FolioTypography.body(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: _schedulePublish
                                      ? Colors.white
                                      : t.inkSecondary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              if (_schedulePublish) ...[
                const SizedBox(height: 12),
                Text(
                  l10n.studioScheduleDesc,
                  style: FolioTypography.body(
                    fontSize: 12,
                    color: t.inkSecondary,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 10),
                InkWell(
                  onTap: _pickScheduleDateTime,
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: t.surfaceCard,
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.midRadius),
                      border: Border.all(color: amber.withValues(alpha: 0.45)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.event_available_rounded,
                            size: 18, color: amber),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.studioScheduleDateTimeLabel,
                                style: FolioTypography.mono(
                                  fontSize: 10,
                                  color: t.inkMuted,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                _scheduledPublishAt != null
                                    ? _formatScheduleDateTime(
                                        _scheduledPublishAt!)
                                    : l10n.studioSchedulePublish,
                                style: FolioTypography.display(
                                  fontSize: 14,
                                  color: t.inkPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(Icons.edit_calendar_rounded,
                            size: 18, color: amber),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFanficToggle(AppLocalizations l10n) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return FolioBentoCard(
      backgroundColor:
          _isFanfic ? t.petrolTeal.withValues(alpha: 0.08) : t.surfaceCard,
      borderColor: _isFanfic ? t.petrolTeal : t.borderSubtle,
      borderRadius: FolioMetrics.outerRadius,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: (_isFanfic ? t.petrolTeal : t.inkMuted)
                      .withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                ),
                child: Icon(
                  Icons.auto_stories,
                  color: _isFanfic ? t.petrolTeal : t.inkMuted,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.fanficCreateLabel,
                      style: FolioTypography.display(
                        fontSize: 14.5,
                        color: t.inkPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.baskaBirHikayedenIlham,
                      style: FolioTypography.body(
                        fontSize: 11.5,
                        color: t.inkSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Switch(
                value: _isFanfic,
                activeThumbColor: Colors.white,
                activeTrackColor: t.petrolTeal,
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
              style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
              decoration: InputDecoration(
                hintText: l10n.fanficSelectOriginal,
                hintStyle: FolioTypography.body(color: t.inkMuted),
                prefixIcon:
                    Icon(Icons.search_rounded, color: t.petrolTeal, size: 20),
                filled: true,
                fillColor: t.surfaceElevated,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  borderSide: BorderSide(
                      color: t.borderSubtle, width: FolioMetrics.hairline),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  borderSide: BorderSide(
                      color: t.borderSubtle, width: FolioMetrics.hairline),
                ),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
              onChanged: (val) {
                setState(() => _originalStoryTitle = val);
              },
            ),
            if (_originalStoryTitle != null &&
                _originalStoryTitle!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Row(
                  children: [
                    FolioMonoBadge(
                      label: l10n.fanficBadge.toUpperCase(),
                      backgroundColor: t.petrolTeal.withValues(alpha: 0.14),
                      textColor: t.petrolTeal,
                      borderColor: t.petrolTeal.withValues(alpha: 0.35),
                    ),
                  ],
                ),
              ),
          ],
        ],
      ),
    );
  }
}
