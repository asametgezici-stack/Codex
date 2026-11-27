import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/utils/category_helper.dart';

class EditStoryModal extends StatefulWidget {
  final Map<String, dynamic> storyData;
  final String? storyId;
  final Function(Map<String, dynamic>) onUpdate;

  const EditStoryModal({
    super.key,
    required this.storyData,
    this.storyId,
    required this.onUpdate,
  });

  @override
  State<EditStoryModal> createState() => _EditStoryModalState();
}

class _EditStoryModalState extends State<EditStoryModal> {
  late TextEditingController titleController;
  late TextEditingController summaryController;
  late TextEditingController charsController;
  late TextEditingController tagsController;

  late List<String> tempSelectedCategories;
  late List<String> tempTags;
  late List<String> tempCharacters;

  late String tempTargetAudience;
  late String tempCopyrightType;
  late bool tempIsMature;
  late bool tempIsOriginal;
  late int tempFreeChapters;
  late String tempLanguage;
  late String tempReadingFormat;
  late bool tempIsCompleted;

  String? currentCoverUrl;
  XFile? newCoverImageFile;
  bool isUploadingCover = false;
  bool isSaving = false;
  bool hasChanges = false;

  final List<String> popularTagSuggestions = [
    '#romantik',
    '#fantastik',
    '#macera',
    '#gizem',
    '#distopya',
    '#bilimkurgu',
    '#drama',
    '#aksiyon',
    '#gerilim',
    '#siir',
  ];

  final List<Map<String, String>> supportedLanguages = [
    {'code': 'tr', 'name': 'Türkçe', 'flag': '🇹🇷'},
    {'code': 'en', 'name': 'English', 'flag': '🇬🇧'},
    {'code': 'de', 'name': 'Deutsch', 'flag': '🇩🇪'},
    {'code': 'fr', 'name': 'Français', 'flag': '🇫🇷'},
    {'code': 'es', 'name': 'Español', 'flag': '🇪🇸'},
    {'code': 'it', 'name': 'Italiano', 'flag': '🇮🇹'},
    {'code': 'ja', 'name': '日本語', 'flag': '🇯🇵'},
    {'code': 'ko', 'name': '한국어', 'flag': '🇰🇷'},
    {'code': 'ru', 'name': 'Русский', 'flag': '🇷🇺'},
    {'code': 'ar', 'name': 'العربية', 'flag': '🇸🇦'},
  ];

  List<String> get allCategories => CategoryHelper.allCategories;

  @override
  void initState() {
    super.initState();
    final data = widget.storyData;
    titleController = TextEditingController(text: data["title"] ?? '');
    summaryController = TextEditingController(text: data["summary"] ?? '');
    charsController = TextEditingController();
    tagsController = TextEditingController();

    tempSelectedCategories = List<String>.from(data["categories"] ?? []);
    tempTags = List<String>.from(data["tags"] ?? []);
    tempCharacters = List<String>.from(data["mainCharacters"] ?? []);

    tempTargetAudience = data["targetAudience"] ?? 'Genç Kurgu';
    tempCopyrightType = data["copyright"] ?? 'allRightsReserved';
    tempIsMature = data["isMature"] ?? false;
    tempIsOriginal = data["isOriginal"] ?? false;
    tempFreeChapters = data["freeChapters"] ?? 3;
    tempLanguage = data["language"] ?? 'tr';
    tempReadingFormat = data["readingFormat"] ?? data["format"] ?? 'text';
    tempIsCompleted = data["isCompleted"] ?? false;

    currentCoverUrl = data["coverUrl"] ?? data["img"];

    titleController.addListener(_markChanged);
    summaryController.addListener(_markChanged);
  }

  void _markChanged() {
    if (!hasChanges) {
      setState(() => hasChanges = true);
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    summaryController.dispose();
    charsController.dispose();
    tagsController.dispose();
    super.dispose();
  }

  Future<void> _pickCoverImage() async {
    try {
      final picker = ImagePicker();
      final file = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1200,
        imageQuality: 85,
      );
      if (file != null) {
        setState(() {
          newCoverImageFile = file;
          hasChanges = true;
        });
      }
    } catch (e) {
      debugPrint("Image picker error: $e");
    }
  }

  Future<bool?> _showDiscardConfirmDialog() {
    final l10n = AppLocalizations.of(context)!;
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          l10n.localeName == 'tr' ? "Değişiklikleri Sil?" : "Discard Changes?",
          style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
        ),
        content: Text(
          l10n.localeName == 'tr'
              ? "Kaydedilmemiş değişiklikleriniz var. Çıkmak istediğinize emin misiniz?"
              : "You have unsaved changes. Are you sure you want to discard them?",
          style: GoogleFonts.outfit(fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            child: Text(
              l10n.localeName == 'tr' ? "Vazgeç ve Çık" : "Discard",
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _saveChanges() async {
    final l10n = AppLocalizations.of(context)!;
    if (titleController.text.trim().isEmpty || tempSelectedCategories.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.fillAllFields),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    setState(() => isSaving = true);

    String? finalCoverUrl = currentCoverUrl;

    if (newCoverImageFile != null && widget.storyId != null) {
      setState(() => isUploadingCover = true);
      try {
        final storagePath =
            "story_covers/${widget.storyId}_${DateTime.now().millisecondsSinceEpoch}.jpg";
        final ref = FirebaseStorage.instance.ref().child(storagePath);

        if (kIsWeb) {
          final bytes = await newCoverImageFile!.readAsBytes();
          await ref.putData(bytes, SettableMetadata(contentType: 'image/jpeg'));
        } else {
          final fileObj = File(newCoverImageFile!.path);
          await ref.putFile(fileObj);
        }
        finalCoverUrl = await ref.getDownloadURL();
      } catch (e) {
        debugPrint("Cover upload error: $e");
      } finally {
        if (mounted) setState(() => isUploadingCover = false);
      }
    }

    final updates = <String, dynamic>{
      "title": titleController.text.trim(),
      "summary": summaryController.text.trim(),
      "categories": tempSelectedCategories,
      "tags": tempTags,
      "targetAudience": tempTargetAudience,
      "isMature": tempIsMature,
      "isOriginal": tempIsOriginal,
      "freeChapters": tempFreeChapters,
      "copyright": tempCopyrightType,
      "mainCharacters": tempCharacters,
      "language": tempLanguage,
      "readingFormat": tempReadingFormat,
      "format": tempReadingFormat,
      "isCompleted": tempIsCompleted,
    };

    if (finalCoverUrl != null) {
      updates["coverUrl"] = finalCoverUrl;
      updates["img"] = finalCoverUrl;
      updates["isLocalImage"] = false;
    }

    widget.onUpdate(updates);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return PopScope(
      canPop: !hasChanges,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final shouldPop = await _showDiscardConfirmDialog();
        if (shouldPop == true && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Container(
        height: MediaQuery.of(context).size.height * 0.94,
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF13141F) : Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.6 : 0.2),
              blurRadius: 24,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Column(
          children: [
            // Modal Drag Handle
            Container(
              margin: const EdgeInsets.only(top: 12, bottom: 8),
              width: 44,
              height: 5,
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.2)
                    : Colors.black.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            // Modal Header Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.07)
                        : Colors.black.withValues(alpha: 0.05),
                  ),
                ),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () async {
                      if (hasChanges) {
                        final shouldPop = await _showDiscardConfirmDialog();
                        if (shouldPop == true && context.mounted) {
                          Navigator.pop(context);
                        }
                      } else {
                        Navigator.pop(context);
                      }
                    },
                    icon: const Icon(Icons.close_rounded, size: 22),
                    tooltip: l10n.cancel,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          l10n.editStoryDetails,
                          style: GoogleFonts.outfit(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                        Text(
                          l10n.localeName == 'tr'
                              ? "Kapak, başlık, dil ve meta bilgileri"
                              : "Cover, title, language & metadata",
                          style: GoogleFonts.outfit(
                            fontSize: 11,
                            color: isDark ? Colors.white54 : Colors.black45,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: isSaving ? null : _saveChanges,
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFFFF9800),
                      textStyle: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    child: isSaving
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Color(0xFFFF9800),
                            ),
                          )
                        : Text(l10n.localeName == 'tr' ? "Kaydet" : "Save"),
                  ),
                ],
              ),
            ),

            // Modal Body
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1. Cover Image Section
                    _buildCoverSection(isDark, l10n),
                    const SizedBox(height: 24),

                    // 2. Title & Summary Section
                    _buildSectionTitle(
                      l10n.general,
                      icon: Icons.title_rounded,
                      isDark: isDark,
                    ),
                    const SizedBox(height: 12),
                    _buildTextFieldWithCounter(
                      controller: titleController,
                      label: l10n.storyTitleLabel,
                      maxLength: 80,
                      maxLines: 1,
                      isDark: isDark,
                    ),
                    const SizedBox(height: 16),
                    _buildTextFieldWithCounter(
                      controller: summaryController,
                      label: l10n.summary,
                      maxLength: 1200,
                      maxLines: 4,
                      isDark: isDark,
                    ),
                    const SizedBox(height: 28),

                    // 3. Language & Reading Format Section
                    _buildSectionTitle(
                      l10n.localeName == 'tr'
                          ? "Dil & Okuma Formatı"
                          : "Language & Format",
                      icon: Icons.tune_rounded,
                      isDark: isDark,
                    ),
                    const SizedBox(height: 12),
                    _buildLanguageAndFormatRow(isDark, l10n),
                    const SizedBox(height: 28),

                    // 4. Categories Section
                    _buildSectionTitle(
                      l10n.localeName == 'tr' ? "Kategoriler" : "Categories",
                      icon: Icons.category_rounded,
                      isDark: isDark,
                      trailing: "${tempSelectedCategories.length}/3",
                    ),
                    const SizedBox(height: 12),
                    _buildCategoryChips(isDark, l10n),
                    const SizedBox(height: 28),

                    // 5. Tags & Popular Suggestions
                    _buildSectionTitle(
                      l10n.tags,
                      icon: Icons.tag_rounded,
                      isDark: isDark,
                    ),
                    const SizedBox(height: 12),
                    _buildTagInputAndSuggestions(isDark, l10n),
                    const SizedBox(height: 28),

                    // 6. Characters Section
                    _buildSectionTitle(
                      l10n.heroes,
                      icon: Icons.people_alt_rounded,
                      isDark: isDark,
                    ),
                    const SizedBox(height: 12),
                    _buildCharactersSection(isDark, l10n),
                    const SizedBox(height: 28),

                    // 7. Audience & Story Status
                    _buildSectionTitle(
                      l10n.localeName == 'tr'
                          ? "Hedef Kitle & Durum"
                          : "Audience & Status",
                      icon: Icons.flag_rounded,
                      isDark: isDark,
                    ),
                    const SizedBox(height: 12),
                    _buildAudienceAndStatusRow(isDark, l10n),
                    const SizedBox(height: 28),

                    // 8. Switches: Mature (+18) & Codex Pro
                    _buildSwitchesCard(isDark, l10n),
                    const SizedBox(height: 28),

                    // 9. Copyright / License
                    _buildSectionTitle(
                      l10n.copyrights,
                      icon: Icons.copyright_rounded,
                      isDark: isDark,
                    ),
                    const SizedBox(height: 12),
                    _buildCopyrightSelector(isDark, l10n),
                    const SizedBox(height: 36),

                    // 10. Bottom Action Save Button
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        onPressed: isSaving ? null : _saveChanges,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Ink(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFFF9800), Color(0xFFFF5722)],
                            ),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFFF9800)
                                    .withValues(alpha: 0.4),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Center(
                            child: isSaving
                                ? const SizedBox(
                                    width: 22,
                                    height: 22,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2.5,
                                    ),
                                  )
                                : Text(
                                    l10n.localeName == 'tr'
                                        ? "Değişiklikleri Kaydet"
                                        : "Save Changes",
                                    style: GoogleFonts.outfit(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Subcomponents & Helpers ---

  Widget _buildSectionTitle(
    String title, {
    required IconData icon,
    required bool isDark,
    String? trailing,
  }) {
    return Row(
      children: [
        Icon(icon, size: 18, color: const Color(0xFFFF9800)),
        const SizedBox(width: 8),
        Text(
          title,
          style: GoogleFonts.outfit(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.black87,
          ),
        ),
        if (trailing != null) ...[
          const Spacer(),
          Text(
            trailing,
            style: GoogleFonts.outfit(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white54 : Colors.black45,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildCoverSection(bool isDark, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1C1D2B) : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : Colors.black.withValues(alpha: 0.06),
        ),
      ),
      child: Row(
        children: [
          // Cover Thumbnail Preview
          GestureDetector(
            onTap: _pickCoverImage,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 72,
                  height: 104,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: isDark ? const Color(0xFF252636) : Colors.grey.shade200,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Builder(
                      builder: (context) {
                        if (newCoverImageFile != null) {
                          if (kIsWeb) {
                            return Image.network(newCoverImageFile!.path,
                                fit: BoxFit.cover);
                          } else {
                            return Image.file(File(newCoverImageFile!.path),
                                fit: BoxFit.cover);
                          }
                        } else if (currentCoverUrl != null &&
                            currentCoverUrl!.isNotEmpty) {
                          return CachedNetworkImage(
                            imageUrl: currentCoverUrl!,
                            fit: BoxFit.cover,
                            placeholder: (c, u) => const Center(
                                child: CircularProgressIndicator(strokeWidth: 2)),
                            errorWidget: (c, u, e) => const Icon(
                                Icons.auto_stories_rounded,
                                color: Colors.grey),
                          );
                        }
                        return const Icon(Icons.image_rounded,
                            size: 32, color: Colors.grey);
                      },
                    ),
                  ),
                ),
                // Camera Badge
                Positioned(
                  bottom: -4,
                  right: -4,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFF9800), Color(0xFFFF5722)],
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFF9800).withValues(alpha: 0.4),
                          blurRadius: 6,
                        ),
                      ],
                    ),
                    child: const Icon(Icons.camera_alt_rounded,
                        size: 14, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 18),

          // Action Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.localeName == 'tr'
                      ? "Hikaye Kapağı"
                      : "Story Cover Image",
                  style: GoogleFonts.outfit(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.localeName == 'tr'
                      ? "Önerilen boyut: 600x900px (2:3 oran). Çekici bir kapak okuyucu sayısını %40 artırır."
                      : "Recommended: 600x900px (2:3 ratio). An attractive cover boosts readership.",
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    color: isDark ? Colors.white54 : Colors.black45,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: _pickCoverImage,
                  icon: const Icon(Icons.photo_library_rounded, size: 16),
                  label: Text(
                    newCoverImageFile != null
                        ? (l10n.localeName == 'tr' ? "Görsel Seçildi" : "Selected")
                        : (l10n.localeName == 'tr' ? "Kapağı Değiştir" : "Change Cover"),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFFFF9800),
                    side: BorderSide(
                      color: const Color(0xFFFF9800).withValues(alpha: 0.5),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    textStyle: GoogleFonts.outfit(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextFieldWithCounter({
    required TextEditingController controller,
    required String label,
    required int maxLength,
    required int maxLines,
    required bool isDark,
  }) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, val, child) {
        final currentLength = val.text.length;
        final isNearLimit = currentLength > maxLength * 0.9;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: controller,
              maxLength: maxLength,
              maxLines: maxLines,
              style: GoogleFonts.outfit(
                fontSize: 14,
                color: isDark ? Colors.white : Colors.black87,
              ),
              buildCounter: (ctx,
                  {required currentLength,
                  required isFocused,
                  required maxLength}) {
                return Text(
                  "$currentLength/$maxLength",
                  style: GoogleFonts.outfit(
                    fontSize: 11,
                    color: isNearLimit
                        ? Colors.redAccent
                        : (isDark ? Colors.white38 : Colors.black38),
                    fontWeight: isNearLimit ? FontWeight.bold : FontWeight.w500,
                  ),
                );
              },
              decoration: InputDecoration(
                labelText: label,
                labelStyle: GoogleFonts.outfit(
                  color: isDark ? Colors.white60 : Colors.black54,
                  fontSize: 13,
                ),
                filled: true,
                fillColor: isDark
                    ? Colors.white.withValues(alpha: 0.04)
                    : Colors.grey.shade50,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.08)
                        : Colors.black.withValues(alpha: 0.06),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.08)
                        : Colors.black.withValues(alpha: 0.06),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                    color: Color(0xFFFF9800),
                    width: 1.5,
                  ),
                ),
                contentPadding: const EdgeInsets.all(16),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildLanguageAndFormatRow(bool isDark, AppLocalizations l10n) {
    final currentLang = supportedLanguages.firstWhere(
      (l) => l['code'] == tempLanguage,
      orElse: () => {'code': 'tr', 'name': 'Türkçe', 'flag': '🇹🇷'},
    );

    return Column(
      children: [
        // Language Dropdown Container
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          decoration: BoxDecoration(
            color: isDark
                ? Colors.white.withValues(alpha: 0.04)
                : Colors.grey.shade50,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.08)
                  : Colors.black.withValues(alpha: 0.06),
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: currentLang['code'],
              isExpanded: true,
              dropdownColor: isDark ? const Color(0xFF1E1F2E) : Colors.white,
              icon: const Icon(Icons.keyboard_arrow_down_rounded,
                  color: Color(0xFFFF9800)),
              onChanged: (val) {
                if (val != null) {
                  setState(() {
                    tempLanguage = val;
                    hasChanges = true;
                  });
                }
              },
              items: supportedLanguages.map((lang) {
                return DropdownMenuItem<String>(
                  value: lang['code'],
                  child: Row(
                    children: [
                      Text(lang['flag']!, style: const TextStyle(fontSize: 18)),
                      const SizedBox(width: 10),
                      Text(
                        lang['name']!,
                        style: GoogleFonts.outfit(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Reading Format Pills
        Row(
          children: [
            _buildFormatPill(
              formatId: 'text',
              label: l10n.localeName == 'tr' ? "Metin / Roman" : "Text / Novel",
              icon: Icons.menu_book_rounded,
              isDark: isDark,
            ),
            const SizedBox(width: 8),
            _buildFormatPill(
              formatId: 'audio',
              label: l10n.localeName == 'tr' ? "Sesli / Podcast" : "Audio Story",
              icon: Icons.graphic_eq_rounded,
              isDark: isDark,
            ),
            const SizedBox(width: 8),
            _buildFormatPill(
              formatId: 'interactive',
              label: l10n.localeName == 'tr' ? "İnteraktif" : "Interactive",
              icon: Icons.alt_route_rounded,
              isDark: isDark,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFormatPill({
    required String formatId,
    required String label,
    required IconData icon,
    required bool isDark,
  }) {
    final isSelected = tempReadingFormat == formatId;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            tempReadingFormat = formatId;
            hasChanges = true;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
          decoration: BoxDecoration(
            color: isSelected
                ? const Color(0xFFFF9800).withValues(alpha: 0.15)
                : (isDark ? Colors.white.withValues(alpha: 0.04) : Colors.grey.shade100),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected
                  ? const Color(0xFFFF9800)
                  : (isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.05)),
              width: isSelected ? 1.5 : 1,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 18,
                color: isSelected ? const Color(0xFFFF9800) : Colors.grey,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: GoogleFonts.outfit(
                  fontSize: 11,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: isSelected
                      ? const Color(0xFFFF9800)
                      : (isDark ? Colors.white60 : Colors.black54),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChips(bool isDark, AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ...tempSelectedCategories.map((cat) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: const Color(0xFFFF9800).withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFFFF9800).withValues(alpha: 0.4),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      CategoryHelper.getTranslatedCategory(context, cat),
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFFFF9800),
                      ),
                    ),
                    const SizedBox(width: 6),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          tempSelectedCategories.remove(cat);
                          hasChanges = true;
                        });
                      },
                      child: const Icon(Icons.close_rounded,
                          size: 14, color: Color(0xFFFF9800)),
                    ),
                  ],
                ),
              );
            }),
            if (tempSelectedCategories.length < 3)
              ActionChip(
                avatar: const Icon(Icons.add_rounded,
                    size: 16, color: Color(0xFFFF9800)),
                label: Text(
                  l10n.localeName == 'tr' ? "Kategori Seç" : "Select Category",
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFFFF9800),
                  ),
                ),
                backgroundColor: const Color(0xFFFF9800).withValues(alpha: 0.08),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(
                    color: const Color(0xFFFF9800).withValues(alpha: 0.3),
                  ),
                ),
                onPressed: () => _showSearchableCategoryModal(isDark, l10n),
              ),
          ],
        ),
      ],
    );
  }

  void _showSearchableCategoryModal(bool isDark, AppLocalizations l10n) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        String searchQuery = "";
        return StatefulBuilder(
          builder: (context, setModalState) {
            final filtered = allCategories.where((cat) {
              final translated =
                  CategoryHelper.getTranslatedCategory(context, cat).toLowerCase();
              return translated.contains(searchQuery.toLowerCase()) ||
                  cat.toLowerCase().contains(searchQuery.toLowerCase());
            }).toList();

            return Container(
              height: MediaQuery.of(context).size.height * 0.75,
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E1F2E) : Colors.white,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 10, bottom: 6),
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          l10n.selectCategory,
                          style: GoogleFonts.outfit(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                        Text(
                          "${tempSelectedCategories.length}/3",
                          style: GoogleFonts.outfit(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFFFF9800),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: TextField(
                      autofocus: false,
                      onChanged: (val) => setModalState(() => searchQuery = val),
                      style: GoogleFonts.outfit(
                          color: isDark ? Colors.white : Colors.black87),
                      decoration: InputDecoration(
                        hintText: l10n.localeName == 'tr'
                            ? "Kategori ara..."
                            : "Search category...",
                        prefixIcon: const Icon(Icons.search_rounded,
                            color: Color(0xFFFF9800)),
                        filled: true,
                        fillColor: isDark
                            ? Colors.white.withValues(alpha: 0.05)
                            : Colors.grey.shade100,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: ListView.builder(
                      itemCount: filtered.length,
                      itemBuilder: (context, idx) {
                        final cat = filtered[idx];
                        final isSelected = tempSelectedCategories.contains(cat);
                        final translated =
                            CategoryHelper.getTranslatedCategory(context, cat);

                        return ListTile(
                          title: Text(
                            translated,
                            style: GoogleFonts.outfit(
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                              color: isSelected
                                  ? const Color(0xFFFF9800)
                                  : (isDark ? Colors.white : Colors.black87),
                            ),
                          ),
                          trailing: isSelected
                              ? const Icon(Icons.check_circle_rounded,
                                  color: Color(0xFFFF9800))
                              : (tempSelectedCategories.length >= 3
                                  ? const Icon(Icons.lock_outline_rounded,
                                      size: 18, color: Colors.grey)
                                  : const Icon(Icons.circle_outlined,
                                      size: 18, color: Colors.grey)),
                          onTap: () {
                            setModalState(() {
                              if (isSelected) {
                                tempSelectedCategories.remove(cat);
                              } else {
                                if (tempSelectedCategories.length < 3) {
                                  tempSelectedCategories.add(cat);
                                }
                              }
                            });
                            setState(() {
                              hasChanges = true;
                            });
                          },
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(ctx),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF9800),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          l10n.ok,
                          style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
                        ),
                      ),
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

  Widget _buildTagInputAndSuggestions(bool isDark, AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Tag Chips
        if (tempTags.isNotEmpty) ...[
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: tempTags.map((tag) {
              return Chip(
                label: Text(tag, style: GoogleFonts.outfit(fontSize: 12)),
                deleteIcon: const Icon(Icons.close_rounded, size: 14),
                onDeleted: () {
                  setState(() {
                    tempTags.remove(tag);
                    hasChanges = true;
                  });
                },
                backgroundColor: const Color(0xFFFF9800).withValues(alpha: 0.12),
                labelStyle: const TextStyle(
                    color: Color(0xFFFF9800), fontWeight: FontWeight.bold),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide.none,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 10),
        ],

        // Input Field
        TextField(
          controller: tagsController,
          style: GoogleFonts.outfit(
              fontSize: 14, color: isDark ? Colors.white : Colors.black87),
          decoration: InputDecoration(
            hintText: l10n.addTagHint,
            hintStyle: GoogleFonts.outfit(
                fontSize: 13, color: isDark ? Colors.white38 : Colors.black38),
            prefixIcon:
                const Icon(Icons.tag_rounded, color: Color(0xFFFF9800)),
            suffixIcon: IconButton(
              icon: const Icon(Icons.add_circle_rounded,
                  color: Color(0xFFFF9800)),
              onPressed: () {
                var text = tagsController.text.trim();
                if (text.isNotEmpty) {
                  if (!text.startsWith('#')) text = '#$text';
                  if (!tempTags.contains(text)) {
                    setState(() {
                      tempTags.add(text);
                      hasChanges = true;
                    });
                  }
                  tagsController.clear();
                }
              },
            ),
            filled: true,
            fillColor: isDark
                ? Colors.white.withValues(alpha: 0.04)
                : Colors.grey.shade50,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.08)
                    : Colors.black.withValues(alpha: 0.06),
              ),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
          onSubmitted: (val) {
            var text = val.trim();
            if (text.isNotEmpty) {
              if (!text.startsWith('#')) text = '#$text';
              if (!tempTags.contains(text)) {
                setState(() {
                  tempTags.add(text);
                  hasChanges = true;
                });
              }
              tagsController.clear();
            }
          },
        ),
        const SizedBox(height: 10),

        // Popular Suggestions Rail
        Text(
          l10n.localeName == 'tr' ? "Popüler Etiketler:" : "Popular Tags:",
          style: GoogleFonts.outfit(
            fontSize: 11,
            color: isDark ? Colors.white54 : Colors.black45,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: popularTagSuggestions.map((sug) {
              final isAdded = tempTags.contains(sug);
              return Padding(
                padding: const EdgeInsets.only(right: 6),
                child: ActionChip(
                  label: Text(sug, style: GoogleFonts.outfit(fontSize: 11)),
                  backgroundColor: isAdded
                      ? const Color(0xFFFF9800).withValues(alpha: 0.2)
                      : (isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey.shade100),
                  labelStyle: TextStyle(
                    color: isAdded
                        ? const Color(0xFFFF9800)
                        : (isDark ? Colors.white70 : Colors.black87),
                    fontWeight: isAdded ? FontWeight.bold : FontWeight.normal,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(
                      color: isAdded
                          ? const Color(0xFFFF9800).withValues(alpha: 0.4)
                          : Colors.transparent,
                    ),
                  ),
                  onPressed: () {
                    setState(() {
                      if (!isAdded) {
                        tempTags.add(sug);
                        hasChanges = true;
                      }
                    });
                  },
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildCharactersSection(bool isDark, AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (tempCharacters.isNotEmpty) ...[
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: tempCharacters.map((char) {
              return Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF232536) : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isDark ? Colors.white10 : Colors.black12,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.person_pin_rounded,
                        size: 16, color: Color(0xFFFF9800)),
                    const SizedBox(width: 6),
                    Text(
                      char,
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    const SizedBox(width: 6),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          tempCharacters.remove(char);
                          hasChanges = true;
                        });
                      },
                      child: const Icon(Icons.close_rounded,
                          size: 14, color: Colors.grey),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 10),
        ],
        TextField(
          controller: charsController,
          style: GoogleFonts.outfit(
              fontSize: 14, color: isDark ? Colors.white : Colors.black87),
          decoration: InputDecoration(
            hintText: l10n.addCharacterName,
            hintStyle: GoogleFonts.outfit(
                fontSize: 13, color: isDark ? Colors.white38 : Colors.black38),
            prefixIcon: const Icon(Icons.person_add_rounded,
                color: Color(0xFFFF9800)),
            suffixIcon: IconButton(
              icon: const Icon(Icons.add_circle_rounded,
                  color: Color(0xFFFF9800)),
              onPressed: () {
                final text = charsController.text.trim();
                if (text.isNotEmpty && !tempCharacters.contains(text)) {
                  setState(() {
                    tempCharacters.add(text);
                    hasChanges = true;
                  });
                  charsController.clear();
                }
              },
            ),
            filled: true,
            fillColor: isDark
                ? Colors.white.withValues(alpha: 0.04)
                : Colors.grey.shade50,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.08)
                    : Colors.black.withValues(alpha: 0.06),
              ),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
          onSubmitted: (val) {
            final text = val.trim();
            if (text.isNotEmpty && !tempCharacters.contains(text)) {
              setState(() {
                tempCharacters.add(text);
                hasChanges = true;
              });
              charsController.clear();
            }
          },
        ),
      ],
    );
  }

  Widget _buildAudienceAndStatusRow(bool isDark, AppLocalizations l10n) {
    return Row(
      children: [
        // Target Audience Dropdown
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.04)
                  : Colors.grey.shade50,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.08)
                    : Colors.black.withValues(alpha: 0.06),
              ),
            ),
            child: DropdownButtonHideUnderline(
              child: Builder(
                builder: (context) {
                  final options = <String>[
                    l10n.general,
                    l10n.youngAdult,
                    l10n.newAdult,
                    l10n.adult,
                  ];
                  if (!options.contains(tempTargetAudience) &&
                      tempTargetAudience.isNotEmpty) {
                    if (tempTargetAudience == 'Genel' ||
                        tempTargetAudience == 'General') {
                      tempTargetAudience = l10n.general;
                    } else {
                      options.add(tempTargetAudience);
                    }
                  }

                  return DropdownButton<String>(
                    value: options.contains(tempTargetAudience)
                        ? tempTargetAudience
                        : options.first,
                    isExpanded: true,
                    dropdownColor:
                        isDark ? const Color(0xFF1E1F2E) : Colors.white,
                    icon: const Icon(Icons.keyboard_arrow_down_rounded,
                        color: Color(0xFFFF9800)),
                    onChanged: (val) {
                      if (val != null) {
                        setState(() {
                          tempTargetAudience = val;
                          hasChanges = true;
                        });
                      }
                    },
                    items: options.map((opt) {
                      return DropdownMenuItem<String>(
                        value: opt,
                        child: Text(
                          opt,
                          style: GoogleFonts.outfit(
                            fontSize: 13,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),

        // Completion Status Pill
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                tempIsCompleted = !tempIsCompleted;
                hasChanges = true;
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              decoration: BoxDecoration(
                color: tempIsCompleted
                    ? const Color(0xFF00E676).withValues(alpha: 0.15)
                    : Colors.amber.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: tempIsCompleted
                      ? const Color(0xFF00E676).withValues(alpha: 0.5)
                      : Colors.amber.withValues(alpha: 0.5),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    tempIsCompleted
                        ? Icons.check_circle_rounded
                        : Icons.timelapse_rounded,
                    size: 16,
                    color: tempIsCompleted
                        ? const Color(0xFF00E676)
                        : Colors.amber,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    tempIsCompleted
                        ? (l10n.localeName == 'tr' ? "Tamamlandı" : "Completed")
                        : (l10n.localeName == 'tr' ? "Devam Ediyor" : "Ongoing"),
                    style: GoogleFonts.outfit(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: tempIsCompleted
                          ? const Color(0xFF00E676)
                          : Colors.amber,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSwitchesCard(bool isDark, AppLocalizations l10n) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1C1D2B) : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : Colors.black.withValues(alpha: 0.06),
        ),
      ),
      child: Column(
        children: [
          SwitchListTile(
            title: Text(
              l10n.adultLabel,
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            subtitle: Text(
              l10n.adultContentWarning,
              style: GoogleFonts.outfit(
                fontSize: 12,
                color: isDark ? Colors.white54 : Colors.black45,
              ),
            ),
            value: tempIsMature,
            activeThumbColor: Colors.redAccent,
            onChanged: (v) => setState(() {
              tempIsMature = v;
              hasChanges = true;
            }),
          ),
          Divider(
            height: 1,
            color: isDark
                ? Colors.white.withValues(alpha: 0.06)
                : Colors.black.withValues(alpha: 0.06),
          ),
          SwitchListTile(
            title: Row(
              children: [
                Text(
                  l10n.codexPremium,
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.orange.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    l10n.proLabel,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Colors.orange,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            subtitle: Text(
              l10n.isStoryPaidQuestion,
              style: GoogleFonts.outfit(
                fontSize: 12,
                color: isDark ? Colors.white54 : Colors.black45,
              ),
            ),
            value: tempIsOriginal,
            activeThumbColor: Colors.orange,
            onChanged: (v) => setState(() {
              tempIsOriginal = v;
              hasChanges = true;
            }),
          ),
          if (tempIsOriginal) ...[
            Divider(
              height: 1,
              color: isDark
                  ? Colors.white.withValues(alpha: 0.06)
                  : Colors.black.withValues(alpha: 0.06),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Text(
                    l10n.freeChapters,
                    style: GoogleFonts.outfit(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white70 : Colors.black87,
                    ),
                  ),
                  const Spacer(),
                  DropdownButton<int>(
                    value: tempFreeChapters,
                    dropdownColor:
                        isDark ? const Color(0xFF1E1F2E) : Colors.white,
                    items: [1, 2, 3, 5, 10].map((chapterCount) {
                      return DropdownMenuItem<int>(
                        value: chapterCount,
                        child: Text("$chapterCount ${l10n.chapter}"),
                      );
                    }).toList(),
                    onChanged: (v) {
                      if (v != null) {
                        setState(() {
                          tempFreeChapters = v;
                          hasChanges = true;
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCopyrightSelector(bool isDark, AppLocalizations l10n) {
    final types = [
      {
        'id': 'allRightsReserved',
        'title': l10n.allRightsReserved,
        'desc': l10n.allRightsReservedDesc,
        'icon': Icons.copyright_rounded,
      },
      {
        'id': 'publicDomain',
        'title': l10n.publicDomain,
        'desc': l10n.publicDomainDesc,
        'icon': Icons.public_rounded,
      },
      {
        'id': 'creativeCommonsAttribution',
        'title': l10n.creativeCommonsAttribution,
        'desc': l10n.creativeCommonsAttributionDesc,
        'icon': Icons.copyright_rounded,
      },
      {
        'id': 'creativeCommonsNonCommercial',
        'title': l10n.creativeCommonsNonCommercial,
        'desc': l10n.creativeCommonsNonCommercialDesc,
        'icon': Icons.copyright_rounded,
      },
    ];

    return Column(
      children: types.map((type) {
        final isSelected = tempCopyrightType == type['id'];
        return GestureDetector(
          onTap: () {
            setState(() {
              tempCopyrightType = type['id'] as String;
              hasChanges = true;
            });
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFFFF9800).withValues(alpha: 0.12)
                  : (isDark ? const Color(0xFF1C1D2B) : Colors.grey.shade50),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected
                    ? const Color(0xFFFF9800)
                    : (isDark
                        ? Colors.white.withValues(alpha: 0.08)
                        : Colors.black.withValues(alpha: 0.06)),
                width: isSelected ? 1.5 : 1,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  type['icon'] as IconData,
                  color: isSelected ? const Color(0xFFFF9800) : Colors.grey,
                  size: 22,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        type['title'] as String,
                        style: GoogleFonts.outfit(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: isSelected
                              ? const Color(0xFFFF9800)
                              : (isDark ? Colors.white : Colors.black87),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        type['desc'] as String,
                        style: GoogleFonts.outfit(
                          fontSize: 12,
                          color: isDark ? Colors.white60 : Colors.black54,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
                if (isSelected)
                  const Icon(Icons.check_circle_rounded,
                      color: Color(0xFFFF9800), size: 20),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
