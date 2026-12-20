import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../services/popup_announcement_service.dart';
import '../../../providers/locale_provider.dart';
import '../../announcement/popup_announcement_dialog.dart';
import '../../mobile/folio_bento.dart';
import '../../skeleton/skeleton_loaders.dart';
import 'admin_platform_news_section.dart';

class AdminAnnouncementsTab extends StatefulWidget {
  const AdminAnnouncementsTab({super.key});

  @override
  State<AdminAnnouncementsTab> createState() => _AdminAnnouncementsTabState();
}

class _AdminAnnouncementsTabState extends State<AdminAnnouncementsTab> {
  static const int _pageSize = 30;

  AppLocalizations get l10n => AppLocalizations.of(context)!;

  final PopupAnnouncementService _service = PopupAnnouncementService.instance;
  int _activeSubTab = 0; // 0 = News & Updates Feed, 1 = Pop-up Banners

  final List<PopupAnnouncement> _popups = [];
  DocumentSnapshot<Map<String, dynamic>>? _lastDoc;
  bool _loadingPopups = true;
  bool _loadingMorePopups = false;
  bool _hasMorePopups = true;

  @override
  void initState() {
    super.initState();
    _loadPopups(reset: true);
  }

  Future<void> _loadPopups({bool reset = false}) async {
    if (!reset && (_loadingMorePopups || !_hasMorePopups)) return;
    if (mounted) {
      setState(() {
        if (reset) {
          _loadingPopups = true;
          _popups.clear();
          _lastDoc = null;
          _hasMorePopups = true;
        } else {
          _loadingMorePopups = true;
        }
      });
    }
    try {
      Query<Map<String, dynamic>> q = FirebaseFirestore.instance
          .collection('app_popups')
          .orderBy('createdAt', descending: true);
      if (!reset && _lastDoc != null) {
        q = q.startAfterDocument(_lastDoc!);
      }
      final snap = await q.limit(_pageSize).get();
      if (!mounted) return;
      final loaded =
          snap.docs.map((d) => PopupAnnouncement.fromFirestore(d)).toList();
      setState(() {
        if (reset) _popups.clear();
        _popups.addAll(loaded);
        _lastDoc = snap.docs.isNotEmpty ? snap.docs.last : _lastDoc;
        _hasMorePopups = snap.docs.length == _pageSize;
        _loadingPopups = false;
        _loadingMorePopups = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loadingPopups = false;
        _loadingMorePopups = false;
      });
    }
  }

  void _showFormDialog({
    PopupAnnouncement? existing,
    String initialType = 'info',
  }) {
    final String initialMode = existing?.announcementType ?? initialType;
    final bool isNewUpdate = existing == null && initialMode == 'update';

    // Multi-language storage maps
    final Map<String, String> titlesMap = Map<String, String>.from(existing?.titles ?? {});
    final Map<String, String> messagesMap = Map<String, String>.from(existing?.messages ?? {});
    final Map<String, String> buttonsMap = Map<String, String>.from(existing?.actionButtonTexts ?? {});

    // Ensure default language exists
    if (existing != null) {
      if (!titlesMap.containsKey('tr') && existing.title.isNotEmpty) titlesMap['tr'] = existing.title;
      if (!messagesMap.containsKey('tr') && existing.message.isNotEmpty) messagesMap['tr'] = existing.message;
      if (!buttonsMap.containsKey('tr') && (existing.actionButtonText?.isNotEmpty ?? false)) {
        buttonsMap['tr'] = existing.actionButtonText!;
      }
    } else if (isNewUpdate) {
      titlesMap['tr'] = l10n.adminPopupDefaultUpdateTitle;
      buttonsMap['tr'] = l10n.updateNowButton;
    }

    String selectedType = initialMode;
    String selectedLangTab = 'tr';
    final titleController = TextEditingController(
      text: titlesMap[selectedLangTab] ?? existing?.title ?? '',
    );
    final messageController = TextEditingController(
      text: messagesMap[selectedLangTab] ?? existing?.message ?? '',
    );
    final actionButtonTextController = TextEditingController(
      text: buttonsMap[selectedLangTab] ??
          existing?.actionButtonText ??
          (isNewUpdate ? l10n.updateNowButton : l10n.popupInspectNow),
    );

    final imageUrlController = TextEditingController(text: existing?.imageUrl ?? '');
    final actionUrlController = TextEditingController(text: existing?.actionUrl ?? '');
    final updateVersionController = TextEditingController(
      text: existing?.updateVersion ?? '',
    );
    final androidUrlController = TextEditingController(
      text: existing?.androidUrl ?? '',
    );
    final iosUrlController = TextEditingController(
      text: existing?.iosUrl ?? '',
    );

    int activeDays = existing?.activeDays ?? (isNewUpdate ? 30 : 7);
    String targetPlatform = existing?.targetPlatform ?? (isNewUpdate ? 'mobile' : 'all');
    bool isActive = existing?.isActive ?? true;
    bool isForceUpdate = existing?.isForceUpdate ?? false;
    bool reBroadcast = false;
    bool isTranslating = false;
    bool isSaving = false;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) {
          final l10n = AppLocalizations.of(context)!;
          final isDark = Theme.of(context).brightness == Brightness.dark;

          void switchLanguage(String newLang) {
            // Save current fields into map before switching
            titlesMap[selectedLangTab] = titleController.text.trim();
            messagesMap[selectedLangTab] = messageController.text.trim();
            buttonsMap[selectedLangTab] = actionButtonTextController.text.trim();

            setDialogState(() {
              selectedLangTab = newLang;
              titleController.text = titlesMap[newLang] ?? '';
              messageController.text = messagesMap[newLang] ?? '';
              actionButtonTextController.text = buttonsMap[newLang] ?? (buttonsMap['tr'] ?? l10n.popupInspectNow);
            });
          }

          Future<void> performAutoTranslate() async {
              final l10n = AppLocalizations.of(context)!;
            // First save active tab input
            titlesMap[selectedLangTab] = titleController.text.trim();
            messagesMap[selectedLangTab] = messageController.text.trim();
            buttonsMap[selectedLangTab] = actionButtonTextController.text.trim();

            final sourceTitle = titlesMap[selectedLangTab] ?? '';
            final sourceMessage = messagesMap[selectedLangTab] ?? '';
            final sourceButton = buttonsMap[selectedLangTab] ?? l10n.popupInspectNow;

            if (sourceTitle.isEmpty || sourceMessage.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(l10n.lutfenOnceBirDilde),
                  backgroundColor: Colors.orange,
                ),
              );
              return;
            }

            final messenger = ScaffoldMessenger.of(context);
            setDialogState(() => isTranslating = true);

            try {
              final result = await PopupAnnouncementService.autoTranslateAllLanguages(
                title: sourceTitle,
                message: sourceMessage,
                actionButtonText: sourceButton,
                sourceLang: selectedLangTab,
              );

              final Map<String, String> newTitles = Map<String, String>.from(result['titles'] ?? {});
              final Map<String, String> newMessages = Map<String, String>.from(result['messages'] ?? {});
              final Map<String, String> newButtons = Map<String, String>.from(result['actionButtonTexts'] ?? {});

              titlesMap.addAll(newTitles);
              messagesMap.addAll(newMessages);
              buttonsMap.addAll(newButtons);

              titleController.text = titlesMap[selectedLangTab] ?? '';
              messageController.text = messagesMap[selectedLangTab] ?? '';
              actionButtonTextController.text = buttonsMap[selectedLangTab] ?? '';

              if (context.mounted) {
                messenger.showSnackBar(
                  SnackBar(
                    content: Text(l10n.popupAutoTranslateSuccess),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            } catch (e) {
              if (context.mounted) {
                messenger.showSnackBar(
                  SnackBar(content: Text('${l10n.ceviriHatasiE}: $e'), backgroundColor: Colors.red),
                );
              }
            } finally {
              setDialogState(() => isTranslating = false);
            }
          }

          return AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: (selectedType == 'update'
                            ? Colors.teal
                            : const Color(0xFF6C5CE7))
                        .withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    selectedType == 'update'
                        ? Icons.system_update_rounded
                        : Icons.campaign_rounded,
                    color: selectedType == 'update'
                        ? Colors.teal
                        : const Color(0xFF6C5CE7),
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    existing == null
                        ? (selectedType == 'update'
                            ? l10n.adminPopupNewAppUpdateTitle
                            : l10n.newPopupAnnouncement)
                        : l10n.adminPopupEditAnnouncementTitle,
                    style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ),
              ],
            ),
            content: SizedBox(
              width: 640,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 0. Announcement Mode Selector (General Info vs App Update)
                    Row(
                      children: [
                        Expanded(
                          child: ChoiceChip(
                            avatar: const Icon(Icons.campaign_rounded, size: 16),
                            label: Text(l10n.adminPopupInfoType),
                            selected: selectedType == 'info',
                            onSelected: (_) => setDialogState(() {
                              selectedType = 'info';
                            }),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ChoiceChip(
                            avatar: const Icon(Icons.system_update_rounded, size: 16),
                            label: Text(l10n.adminPopupNewUpdateType),
                            selected: selectedType == 'update',
                            selectedColor: Colors.teal.withValues(alpha: 0.2),
                            onSelected: (_) => setDialogState(() {
                              selectedType = 'update';
                              targetPlatform = 'mobile';
                              if (actionButtonTextController.text.trim().isEmpty ||
                                  actionButtonTextController.text.trim() == l10n.popupInspectNow) {
                                actionButtonTextController.text = l10n.updateNowButton;
                                buttonsMap[selectedLangTab] = l10n.updateNowButton;
                              }
                            }),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    // 1. Multi-Language Header Banner & Auto-Translate Action
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            const Color(0xFF6C5CE7).withValues(alpha: 0.15),
                            Colors.indigo.withValues(alpha: 0.08),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: const Color(0xFF6C5CE7).withValues(alpha: 0.3)),
                      ),
                      child: LayoutBuilder(
                        builder: (context, bannerConstraints) {
                          final isCompact = bannerConstraints.maxWidth < 440;
                          final infoSection = Row(
                            children: [
                              const Icon(Icons.g_translate_rounded, color: Color(0xFF6C5CE7), size: 24),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      l10n.cokDilliDuyuruSistemi,
                                      style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 13.5),
                                    ),
                                    Text(
                                      l10n.birDildeYazinTek,
                                      style: GoogleFonts.outfit(fontSize: 11.5, color: Colors.grey),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );

                          final translateButton = ElevatedButton.icon(
                            onPressed: isTranslating ? null : performAutoTranslate,
                            icon: isTranslating
                                ? const SizedBox(
                                    width: 14,
                                    height: 14,
                                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                                  )
                                : const Icon(Icons.auto_awesome_rounded, size: 16),
                            label: Text(isTranslating ? l10n.cevriliyor : l10n.popupAutoTranslateAll),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF6C5CE7),
                              foregroundColor: Colors.white,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              textStyle: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.bold),
                            ),
                          );

                          if (isCompact) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                infoSection,
                                const SizedBox(height: 10),
                                translateButton,
                              ],
                            );
                          }

                          return Row(
                            children: [
                              Expanded(child: infoSection),
                              const SizedBox(width: 10),
                              translateButton,
                            ],
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),

                    // 2. Horizontal Language Tabs Bar
                    SizedBox(
                      height: 40,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: kSupportedLanguageCodes.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 6),
                        itemBuilder: (context, idx) {
                          final code = kSupportedLanguageCodes[idx];
                          final name = kLanguageNames[code] ?? folioUpper(context, code);
                          final isSelected = selectedLangTab == code;
                          final bool hasContent = (titlesMap[code]?.trim().isNotEmpty ?? false) ||
                              (selectedLangTab == code && titleController.text.trim().isNotEmpty);

                          return InkWell(
                            onTap: () => switchLanguage(code),
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xFF6C5CE7)
                                    : (isDark ? Colors.white.withValues(alpha: 0.06) : Colors.grey.shade100),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: isSelected ? const Color(0xFF6C5CE7) : (isDark ? Colors.white12 : Colors.black12),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    name,
                                    style: GoogleFonts.outfit(
                                      color: isSelected ? Colors.white : (isDark ? Colors.white70 : Colors.black87),
                                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                                      fontSize: 12,
                                    ),
                                  ),
                                  if (hasContent) ...[
                                    const SizedBox(width: 6),
                                    Container(
                                      width: 6,
                                      height: 6,
                                      decoration: BoxDecoration(
                                        color: isSelected ? Colors.amberAccent : Colors.green,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),

                    // 3. Localized Title Field
                    TextField(
                      controller: titleController,
                      onChanged: (val) {
                        titlesMap[selectedLangTab] = val;
                      },
                      decoration: InputDecoration(
                        labelText: '${l10n.baslik} (${kLanguageNames[selectedLangTab] ?? folioUpper(context, selectedLangTab)})',
                        hintText: l10n.ornCodex32Buyuk,
                        border: const OutlineInputBorder(),
                        prefixIcon: const Icon(Icons.title_rounded),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // 4. Localized Message Field
                    TextField(
                      controller: messageController,
                      onChanged: (val) {
                        messagesMap[selectedLangTab] = val;
                      },
                      maxLines: 4,
                      decoration: InputDecoration(
                        labelText: l10n.duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(kLanguageNames[selectedLangTab] ?? folioUpper(context, selectedLangTab)),
                        hintText: l10n.kullanicilaraGosterilecekDuyuruMetni,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // 5. Button Text & Action / Store URLs
                    if (selectedType == 'update') ...[
                      TextField(
                        controller: actionButtonTextController,
                        onChanged: (val) {
                          buttonsMap[selectedLangTab] = val;
                        },
                        decoration: InputDecoration(
                          labelText:
                              "${l10n.popupButtonText} (${folioUpper(context, selectedLangTab)})",
                          hintText: l10n.adminPopupButtonHint,
                          prefixIcon: const Icon(Icons.touch_app_rounded),
                          border: const OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: updateVersionController,
                        decoration: InputDecoration(
                          labelText: l10n.adminPopupVersionLabel,
                          hintText: l10n.adminPopupVersionHint,
                          prefixIcon: const Icon(Icons.new_releases_rounded),
                          border: const OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: androidUrlController,
                        decoration: InputDecoration(
                          labelText: l10n.adminPopupPlayUrlLabel,
                          hintText:
                              "https://play.google.com/store/apps/details?id=com.codex.story.official",
                          prefixIcon: const Icon(Icons.android_rounded, color: Colors.green),
                          suffixIcon: IconButton(
                            tooltip: l10n.adminPopupFillDefaultPlayTooltip,
                            icon: const Icon(Icons.auto_fix_high_rounded),
                            onPressed: () {
                              setDialogState(() {
                                androidUrlController.text =
                                    "https://play.google.com/store/apps/details?id=com.codex.story.official";
                              });
                            },
                          ),
                          border: const OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: iosUrlController,
                        decoration: InputDecoration(
                          labelText: l10n.adminPopupAppStoreUrlLabel,
                          hintText: "https://apps.apple.com/app/id...",
                          prefixIcon: const Icon(Icons.apple_rounded),
                          border: const OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.teal.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: Colors.teal.withValues(alpha: 0.25),
                          ),
                        ),
                        child: Text(
                          l10n.adminPopupRawUrlNote,
                          style: GoogleFonts.outfit(
                            fontSize: 11.5,
                            color: isDark ? Colors.white70 : Colors.black87,
                          ),
                        ),
                      ),
                    ] else
                      LayoutBuilder(
                        builder: (context, btnConstraints) {
                          final isCompact = btnConstraints.maxWidth < 420;
                          final btnTextField = TextField(
                            controller: actionButtonTextController,
                            onChanged: (val) {
                              buttonsMap[selectedLangTab] = val;
                            },
                            decoration: InputDecoration(
                              labelText:
                                  "${l10n.popupButtonText} (${folioUpper(context, selectedLangTab)})",
                              hintText: l10n.ornIncele,
                              border: const OutlineInputBorder(),
                            ),
                          );

                          final urlField = TextField(
                            controller: actionUrlController,
                            decoration: InputDecoration(
                              labelText: l10n.popupActionUrl,
                              hintText: "https://...",
                              prefixIcon: const Icon(Icons.link_rounded),
                              border: const OutlineInputBorder(),
                            ),
                          );

                          if (isCompact) {
                            return Column(
                              children: [
                                btnTextField,
                                const SizedBox(height: 12),
                                urlField,
                              ],
                            );
                          }

                          return Row(
                            children: [
                              Expanded(child: btnTextField),
                              const SizedBox(width: 12),
                              Expanded(flex: 2, child: urlField),
                            ],
                          );
                        },
                      ),
                    const SizedBox(height: 14),

                    // 6. Image URL
                    TextField(
                      controller: imageUrlController,
                      onChanged: (val) => setDialogState(() {}),
                      decoration: InputDecoration(
                        labelText: l10n.popupImageUrl,
                        hintText: "https://...",
                        prefixIcon: const Icon(Icons.image_outlined),
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    if (imageUrlController.text.trim().isNotEmpty) ...[
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          imageUrlController.text.trim(),
                          height: 100,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            height: 60,
                            color: Colors.red.withValues(alpha: 0.1),
                            alignment: Alignment.center,
                            child: Text(l10n.invalidImageUrlWarning, style: const TextStyle(color: Colors.red)),
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),

                    // 7. Options Row (Duration, Platform, Active)
                    LayoutBuilder(
                      builder: (context, optConstraints) {
                        final isCompact = optConstraints.maxWidth < 400;
                        final durationField = DropdownButtonFormField<int>(
                          isExpanded: true,
                          initialValue: activeDays,
                          decoration: InputDecoration(
                            labelText: l10n.popupActiveDays,
                            border: const OutlineInputBorder(),
                          ),
                          items: [
                            DropdownMenuItem(value: 1, child: Text(l10n.str1Gun)),
                            DropdownMenuItem(value: 3, child: Text(l10n.str3Gun)),
                            DropdownMenuItem(value: 7, child: Text(l10n.str7Gun1Hafta)),
                            DropdownMenuItem(value: 14, child: Text(l10n.str14Gun2Hafta)),
                            DropdownMenuItem(value: 30, child: Text(l10n.str30Gun1Ay)),
                            DropdownMenuItem(value: 90, child: Text(l10n.str90Gun3Ay)),
                            DropdownMenuItem(value: 365, child: Text(l10n.str365Gun1Yil)),
                            DropdownMenuItem(value: 0, child: Text(l10n.popupUnlimited)),
                          ],
                          onChanged: (val) {
                            if (val != null) setDialogState(() => activeDays = val);
                          },
                        );

                        final platformField = DropdownButtonFormField<String>(
                          isExpanded: true,
                          initialValue: targetPlatform,
                          decoration: InputDecoration(
                            labelText: l10n.popupPlatform,
                            border: const OutlineInputBorder(),
                          ),
                          items: [
                            DropdownMenuItem(value: 'all', child: Text(l10n.popupAllPlatforms)),
                            DropdownMenuItem(value: 'mobile', child: Text(l10n.popupOnlyMobile)),
                            DropdownMenuItem(value: 'web', child: Text(l10n.popupOnlyWeb)),
                          ],
                          onChanged: (val) {
                            if (val != null) setDialogState(() => targetPlatform = val);
                          },
                        );

                        if (isCompact) {
                          return Column(
                            children: [
                              durationField,
                              const SizedBox(height: 12),
                              platformField,
                            ],
                          );
                        }

                        return Row(
                          children: [
                            Expanded(child: durationField),
                            const SizedBox(width: 12),
                            Expanded(child: platformField),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 12),

                    if (selectedType == 'update')
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          l10n.adminPopupForceUpdateLabel,
                          style: GoogleFonts.outfit(fontSize: 13.5, fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          isForceUpdate
                              ? l10n.adminPopupForceUpdateDesc
                              : l10n.adminPopupOptionalUpdateDesc,
                          style: const TextStyle(fontSize: 11.5),
                        ),
                        value: isForceUpdate,
                        onChanged: (val) => setDialogState(() => isForceUpdate = val),
                      ),

                    if (existing != null)
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          l10n.adminPopupReshowAllLabel,
                          style: GoogleFonts.outfit(fontSize: 13.5, fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          l10n.adminPopupReshowAllDesc,
                          style: const TextStyle(fontSize: 11.5),
                        ),
                        value: reBroadcast,
                        onChanged: (val) => setDialogState(() => reBroadcast = val),
                      ),

                    // Active Switch
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.popupPublishNow, style: GoogleFonts.outfit(fontSize: 13.5, fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        isActive ? l10n.adminPopupActiveDesc : l10n.adminPopupPassiveDesc,
                        style: TextStyle(
                          fontSize: 11.5,
                          color: isActive ? Colors.green : Colors.grey,
                        ),
                      ),
                      value: isActive,
                      onChanged: (val) => setDialogState(() => isActive = val),
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              // Preview button
              OutlinedButton.icon(
                onPressed: () {
                  titlesMap[selectedLangTab] = titleController.text.trim();
                  messagesMap[selectedLangTab] = messageController.text.trim();
                  buttonsMap[selectedLangTab] = actionButtonTextController.text.trim();

                  final previewTitle = titlesMap[selectedLangTab] ?? titlesMap['tr'] ?? titleController.text.trim();
                  final previewMessage = messagesMap[selectedLangTab] ?? messagesMap['tr'] ?? messageController.text.trim();

                  if (previewTitle.isEmpty || previewMessage.isEmpty) return;

                  final previewPopup = PopupAnnouncement(
                    id: 'preview',
                    title: previewTitle,
                    message: previewMessage,
                    imageUrl: imageUrlController.text.trim().isNotEmpty ? imageUrlController.text.trim() : null,
                    actionButtonText: actionButtonTextController.text.trim().isNotEmpty ? actionButtonTextController.text.trim() : null,
                    actionUrl: actionUrlController.text.trim().isNotEmpty ? actionUrlController.text.trim() : null,
                    announcementType: selectedType,
                    updateVersion: updateVersionController.text.trim().isNotEmpty
                        ? updateVersionController.text.trim()
                        : null,
                    androidUrl: androidUrlController.text.trim().isNotEmpty
                        ? androidUrlController.text.trim()
                        : null,
                    iosUrl: iosUrlController.text.trim().isNotEmpty
                        ? iosUrlController.text.trim()
                        : null,
                    isForceUpdate: isForceUpdate,
                    isActive: isActive,
                    activeDays: activeDays,
                    targetPlatform: targetPlatform,
                    createdAt: DateTime.now(),
                    titles: titlesMap,
                    messages: messagesMap,
                    actionButtonTexts: buttonsMap,
                  );

                  showDialog(
                    context: context,
                    builder: (c) => PopupAnnouncementDialog(
                      popup: previewPopup,
                      onActionTap: () {
                        Navigator.of(c).pop();
                        final target = (previewPopup.resolveActionUrlForCurrentDevice() ?? previewPopup.actionUrl ?? '').trim();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              target.isNotEmpty
                                  ? '${l10n.adminPopupActionTestDone}: $target'
                                  : l10n.adminPopupActionTestDone,
                            ),
                          ),
                        );
                      },
                      isPreview: true,
                    ),
                  );
                },
                icon: const Icon(Icons.visibility_outlined, size: 16),
                label: Text(l10n.onizleTest),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(l10n.cancel),
              ),
              ElevatedButton(
                onPressed: isTranslating || isSaving
                    ? null
                    : () async {
                        // 1. Önce aktif sekmedeki son metinleri haritaya kaydet
                        final activeTitle = titleController.text.trim();
                        final activeMessage = messageController.text.trim();
                        final activeButton = actionButtonTextController.text.trim();

                        if (activeTitle.isNotEmpty) titlesMap[selectedLangTab] = activeTitle;
                        if (activeMessage.isNotEmpty) messagesMap[selectedLangTab] = activeMessage;
                        if (activeButton.isNotEmpty) buttonsMap[selectedLangTab] = activeButton;

                        // 2. Birincil başlık ve mesajı güvenle belirle
                        String primaryTitle = (titlesMap['tr']?.trim().isNotEmpty == true)
                            ? titlesMap['tr']!.trim()
                            : (titlesMap['en']?.trim().isNotEmpty == true
                                ? titlesMap['en']!.trim()
                                : (titlesMap.values.firstWhere((v) => v.trim().isNotEmpty, orElse: () => activeTitle)));

                        String primaryMessage = (messagesMap['tr']?.trim().isNotEmpty == true)
                            ? messagesMap['tr']!.trim()
                            : (messagesMap['en']?.trim().isNotEmpty == true
                                ? messagesMap['en']!.trim()
                                : (messagesMap.values.firstWhere((v) => v.trim().isNotEmpty, orElse: () => activeMessage)));

                        if (primaryTitle.isEmpty || primaryMessage.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(l10n.adminPopupNeedTitleMsg),
                              backgroundColor: Colors.orange,
                            ),
                          );
                          return;
                        }

                        if (selectedType == 'update' &&
                            androidUrlController.text.trim().isEmpty &&
                            iosUrlController.text.trim().isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                l10n.adminPopupNeedStoreUrl,
                              ),
                              backgroundColor: Colors.orange,
                            ),
                          );
                          return;
                        }

                        // Eğer tr veya en haritada eksikse birincil metinle doldur
                        titlesMap.putIfAbsent('tr', () => primaryTitle);
                        messagesMap.putIfAbsent('tr', () => primaryMessage);
                        titlesMap.putIfAbsent('en', () => primaryTitle);
                        messagesMap.putIfAbsent('en', () => primaryMessage);

                        final messenger = ScaffoldMessenger.of(context);
                        setDialogState(() => isSaving = true);

                        try {
                          final fallbackBtn = selectedType == 'update'
                              ? l10n.updateNowButton
                              : l10n.communityViewAction;
                          if (existing == null) {
                            await _service.createAnnouncement(
                              title: primaryTitle,
                              message: primaryMessage,
                              imageUrl: imageUrlController.text.trim(),
                              actionButtonText: buttonsMap['tr'] ??
                                  (buttonsMap['en'] ??
                                      (activeButton.isNotEmpty ? activeButton : fallbackBtn)),
                              actionUrl: actionUrlController.text.trim(),
                              announcementType: selectedType,
                              updateVersion: updateVersionController.text.trim(),
                              androidUrl: androidUrlController.text.trim(),
                              iosUrl: iosUrlController.text.trim(),
                              isForceUpdate: isForceUpdate,
                              activeDays: activeDays,
                              targetLanguage: 'all',
                              targetPlatform: targetPlatform,
                              isActive: isActive,
                              titles: titlesMap,
                              messages: messagesMap,
                              actionButtonTexts: buttonsMap,
                            );
                            if (ctx.mounted) Navigator.pop(ctx);
                            messenger.showSnackBar(
                              SnackBar(
                                content: Text(
                                  selectedType == 'update'
                                      ? l10n.adminPopupUpdatePublished
                                      : l10n.adminPopupMultiPublished,
                                ),
                                backgroundColor: Colors.green,
                                duration: const Duration(seconds: 4),
                              ),
                            );
                          } else {
                            await _service.updateAnnouncement(
                              id: existing.id,
                              title: primaryTitle,
                              message: primaryMessage,
                              imageUrl: imageUrlController.text.trim(),
                              actionButtonText: buttonsMap['tr'] ??
                                  (buttonsMap['en'] ??
                                      (activeButton.isNotEmpty ? activeButton : fallbackBtn)),
                              actionUrl: actionUrlController.text.trim(),
                              announcementType: selectedType,
                              updateVersion: updateVersionController.text.trim(),
                              androidUrl: androidUrlController.text.trim(),
                              iosUrl: iosUrlController.text.trim(),
                              isForceUpdate: isForceUpdate,
                              reBroadcast: reBroadcast,
                              activeDays: activeDays,
                              targetLanguage: 'all',
                              targetPlatform: targetPlatform,
                              isActive: isActive,
                              createdAt: existing.createdAt,
                              titles: titlesMap,
                              messages: messagesMap,
                              actionButtonTexts: buttonsMap,
                            );
                            if (ctx.mounted) Navigator.pop(ctx);
                            messenger.showSnackBar(
                              SnackBar(
                                content: Text(l10n.adminPopupUpdatedSuccess),
                                backgroundColor: Colors.green,
                                duration: const Duration(seconds: 4),
                              ),
                            );
                          }
                            PopupAnnouncementService.resetSessionCheck();
                            await _loadPopups(reset: true);
                        } catch (e) {
                          setDialogState(() => isSaving = false);
                          messenger.showSnackBar(
                            SnackBar(
                              content: Text(l10n.adminPublishError(e.toString())),
                              backgroundColor: Colors.red,
                              duration: const Duration(seconds: 5),
                            ),
                          );
                        }
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C5CE7),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
                child: isSaving
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                      )
                    : Text(existing == null ? l10n.adminPublishUpper : l10n.editorPicksUpdateButton),
              ),
            ],
          );
        },
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        titleController.dispose();
        messageController.dispose();
        actionButtonTextController.dispose();
        imageUrlController.dispose();
        actionUrlController.dispose();
        updateVersionController.dispose();
        androidUrlController.dispose();
        iosUrlController.dispose();
      });
    });
  }

  void _confirmDelete(PopupAnnouncement item) {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.duyuruyuSil),
        content: Text(l10n.adminPopupDeleteConfirm(item.title)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await _service.deleteAnnouncement(item.id);
              await _loadPopups(reset: true);
              messenger.showSnackBar(
                SnackBar(content: Text(l10n.duyuruSilindi), backgroundColor: Colors.red),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
            child: Text(l10n.editorPicksDeleteButton),
          ),
        ],
      ),
    );
  }

  void _confirmResetStats(PopupAnnouncement item) {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.popupResetStats),
        content: Text(l10n.adminPopupResetStatsConfirm(item.title, '${item.viewCount}', '${item.clickCount}')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await _service.resetStats(item.id);
              await _loadPopups(reset: true);
              messenger.showSnackBar(
                SnackBar(content: Text(l10n.istatistiklerSifirlandi), backgroundColor: Colors.orange),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white),
            child: Text(l10n.adminPopupResetUpper),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Row(
            children: [
              Expanded(
                child: ChoiceChip(
                  label: Center(child: Text(l10n.updatesAdminTabFeed)),
                  selected: _activeSubTab == 0,
                  selectedColor: const Color(0xFFE05A3A).withValues(alpha: 0.18),
                  onSelected: (_) => setState(() => _activeSubTab = 0),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ChoiceChip(
                  label: Center(child: Text(l10n.updatesAdminTabPopups)),
                  selected: _activeSubTab == 1,
                  selectedColor: const Color(0xFF6C5CE7).withValues(alpha: 0.18),
                  onSelected: (_) => setState(() => _activeSubTab = 1),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: _activeSubTab == 0
              ? const AdminPlatformNewsSection()
              : _buildPopupManager(context, l10n, isDark),
        ),
      ],
    );
  }

  Widget _buildPopupManager(
    BuildContext context,
    AppLocalizations l10n,
    bool isDark,
  ) {
    if (_loadingPopups) {
      return const SearchResultSkeleton();
    }

    final items = _popups;

    return RefreshIndicator(
      onRefresh: () => _loadPopups(reset: true),
      child: LayoutBuilder(
        builder: (context, screenConstraints) {
          final isMobile = screenConstraints.maxWidth < 600;
          return SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.all(isMobile ? 16 : 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                  // Header Card
                  Container(
                    padding: EdgeInsets.all(isMobile ? 16 : 20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: isDark
                            ? [const Color(0xFF1E1B4B), const Color(0xFF13141F)]
                            : [const Color(0xFFEEF2FF), Colors.white],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: const Color(0xFF6C5CE7).withValues(alpha: 0.25),
                      ),
                    ),
                    child: LayoutBuilder(
                      builder: (context, headerConstraints) {
                        final isHeaderCompact = headerConstraints.maxWidth < 540;
                        if (isHeaderCompact) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF6C5CE7).withValues(alpha: 0.15),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(Icons.campaign_rounded, color: Color(0xFF6C5CE7), size: 28),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          l10n.popupAnnouncements,
                                          style: GoogleFonts.outfit(
                                            fontSize: 17,
                                            fontWeight: FontWeight.bold,
                                            color: isDark ? Colors.white : Colors.black87,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          l10n.kullanicilarUygulamayiVeyaWeb,
                                          style: GoogleFonts.outfit(
                                            fontSize: 12,
                                            color: isDark ? Colors.white60 : Colors.black54,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              Row(
                                children: [
                                  Expanded(
                                    child: ElevatedButton.icon(
                                      onPressed: () =>
                                          _showFormDialog(initialType: 'update'),
                                      icon: const Icon(
                                        Icons.system_update_rounded,
                                        size: 18,
                                      ),
                                      label: Text(l10n.adminPopupUpdateChip),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.teal,
                                        foregroundColor: Colors.white,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 12,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        textStyle: GoogleFonts.outfit(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: ElevatedButton.icon(
                                      onPressed: () =>
                                          _showFormDialog(initialType: 'info'),
                                      icon: const Icon(Icons.add_rounded, size: 18),
                                      label: Text(l10n.yeniDuyuru),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFF6C5CE7),
                                        foregroundColor: Colors.white,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 12,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        textStyle: GoogleFonts.outfit(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          );
                        }

                        return Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFF6C5CE7).withValues(alpha: 0.15),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.campaign_rounded, color: Color(0xFF6C5CE7), size: 32),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.popupAnnouncements,
                                    style: GoogleFonts.outfit(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: isDark ? Colors.white : Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    l10n.kullanicilarUygulamayiVeyaWeb,
                                    style: GoogleFonts.outfit(
                                      fontSize: 13,
                                      color: isDark ? Colors.white60 : Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            ElevatedButton.icon(
                              onPressed: () => _showFormDialog(initialType: 'update'),
                              icon: const Icon(Icons.system_update_rounded, size: 18),
                              label: Text(l10n.adminPopupNewUpdateType),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.teal,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                textStyle: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 13),
                              ),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton.icon(
                              onPressed: () => _showFormDialog(initialType: 'info'),
                              icon: const Icon(Icons.add_rounded),
                              label: Text(l10n.yeniDuyuru),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF6C5CE7),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                textStyle: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 13),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),

              // Empty state
              if (items.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(48),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF13141F) : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
                  ),
                  child: Column(
                    children: [
                      Icon(Icons.campaign_outlined, size: 64, color: Colors.grey.shade400),
                      const SizedBox(height: 16),
                      Text(l10n.henuzAktifVeyaKayitli, style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.adminPopupEmptyHint,
                        style: GoogleFonts.outfit(fontSize: 13, color: Colors.grey),
                      ),
                    ],
                  ),
                ),

              // Announcements List
              ...items.map((item) => _buildAnnouncementCard(item, isDark, isMobile)),
              if (_hasMorePopups)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Center(
                    child: OutlinedButton.icon(
                      onPressed:
                          _loadingMorePopups ? null : () => _loadPopups(),
                      icon: _loadingMorePopups
                          ? const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.expand_more_rounded),
                      label: Text(l10n.loadMore),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    ),
    );
  }

  Widget _buildAnnouncementCard(PopupAnnouncement item, bool isDark, [bool isMobile = false]) {
    final bool isExpired = item.isExpired;
    final bool isActive = item.isActive && !isExpired;

    Color statusColor = isActive ? Colors.green : (isExpired ? Colors.orange : Colors.grey);
    String statusText = isActive
        ? l10n.published
        : (isExpired ? l10n.suresiDoldu : l10n.pasif);

    final availableLangs = item.availableLanguages;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(isMobile ? 14 : 20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF13141F) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isActive
              ? const Color(0xFF6C5CE7).withValues(alpha: 0.3)
              : (isDark ? Colors.white10 : Colors.black12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Badges & Actions Row (Responsive Wrap to prevent overflow)
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    // Status Badge
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                      decoration: BoxDecoration(
                        color: statusColor.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: statusColor.withValues(alpha: 0.4)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(width: 7, height: 7, decoration: BoxDecoration(color: statusColor, shape: BoxShape.circle)),
                          const SizedBox(width: 5),
                          Text(
                            statusText,
                            style: GoogleFonts.outfit(color: statusColor, fontSize: 11, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),

                    // Multi-language pills
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6C5CE7).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: const Color(0xFF6C5CE7).withValues(alpha: 0.25)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.language_rounded, size: 13, color: Color(0xFF6C5CE7)),
                          const SizedBox(width: 4),
                          Text(
                            availableLangs.length > 3
                                ? "${availableLangs.take(3).map((l) => folioUpper(context, l)).join(', ')} ${AppLocalizations.of(context)!.moreLanguagesCount(availableLangs.length - 3)}"
                                : availableLangs.map((l) => folioUpper(context, l)).join(', '),
                            style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.bold, color: const Color(0xFF6C5CE7)),
                          ),
                        ],
                      ),
                    ),

                    // Platform Badge
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white10 : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        item.targetPlatform == 'all' ? l10n.popupAllPlatforms : (item.targetPlatform == 'web' ? "Web" : l10n.platformMobile),
                        style: GoogleFonts.outfit(fontSize: 11, color: Colors.grey),
                      ),
                    ),

                    if (item.isUpdate) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.teal.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: Colors.teal.withValues(alpha: 0.35)),
                        ),
                        child: Text(
                          (item.updateVersion ?? '').trim().isNotEmpty
                              ? l10n.adminPopupUpdateWithVersionUpper(item.updateVersion!.trim())
                              : l10n.adminPopupUpdateUpper,
                          style: GoogleFonts.outfit(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal,
                          ),
                        ),
                      ),
                      if ((item.androidUrl ?? '').trim().isNotEmpty)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.green.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            "Android ✓",
                            style: GoogleFonts.outfit(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: Colors.green,
                            ),
                          ),
                        ),
                      if ((item.iosUrl ?? '').trim().isNotEmpty)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.blueGrey.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            "iOS ✓",
                            style: GoogleFonts.outfit(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: isDark ? Colors.white70 : Colors.blueGrey.shade700,
                            ),
                          ),
                        ),
                      if (item.isForceUpdate)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.red.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            l10n.adminPopupForcedBadge,
                            style: GoogleFonts.outfit(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: Colors.red,
                            ),
                          ),
                        ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),

              // Switch status
              Switch(
                value: item.isActive,
                onChanged: (val) async {
                  await _service.toggleStatus(item.id, val);
                  await _loadPopups(reset: true);
                },
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Title & Message snippet
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (item.imageUrl != null && item.imageUrl!.isNotEmpty) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    item.imageUrl!,
                    width: 90,
                    height: 70,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 90,
                      height: 70,
                      color: Colors.grey.withValues(alpha: 0.2),
                      child: const Icon(Icons.image_not_supported_outlined, color: Colors.grey),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: GoogleFonts.outfit(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item.message,
                      style: GoogleFonts.outfit(
                        fontSize: 13.5,
                        color: isDark ? Colors.white70 : Colors.black54,
                        height: 1.45,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (item.actionUrl != null && item.actionUrl!.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.link_rounded, size: 14, color: Color(0xFF6C5CE7)),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              "${item.actionButtonText ?? l10n.communityViewAction}: ${item.actionUrl}",
                              style: GoogleFonts.outfit(fontSize: 12, color: const Color(0xFF6C5CE7)),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Divider(height: 1),
          const SizedBox(height: 14),

          // Live Statistics & Action Row (Responsive Layout)
          LayoutBuilder(
            builder: (context, bottomConstraints) {
              final isWide = bottomConstraints.maxWidth >= 720;
              final statsWidget = SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildStatChip(Icons.visibility_outlined, "${item.viewCount}", l10n.goruntulenmeStat, Colors.blue, isDark),
                    const SizedBox(width: 8),
                    _buildStatChip(Icons.touch_app_outlined, "${item.clickCount}", l10n.popupClicks, Colors.purple, isDark),
                    const SizedBox(width: 8),
                    _buildStatChip(Icons.percent_rounded, item.clickThroughRate, l10n.ctrOrani, Colors.green, isDark),
                    const SizedBox(width: 8),
                    _buildStatChip(
                      Icons.schedule_rounded,
                      item.activeDays == 0
                          ? l10n.suresiz
                          : (isExpired ? l10n.adminPopupExpiredShort : l10n.adminPopupDaysRemaining('${item.remainingDays}')),
                      item.expiresAt != null ? DateFormat('dd/MM/yyyy').format(item.expiresAt!) : l10n.unlimited,
                      Colors.orange,
                      isDark,
                    ),
                  ],
                ),
              );

              final actionsWidget = Row(
                mainAxisSize: isWide ? MainAxisSize.min : MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    icon: const Icon(Icons.visibility_outlined, size: 20),
                    tooltip: l10n.previewAction,
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (c) => PopupAnnouncementDialog(
                          popup: item,
                          onActionTap: () {
                            Navigator.of(c).pop();
                            final target = (item.actionUrl ?? '').trim();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  target.isNotEmpty
                                      ? '${l10n.adminPopupActionTestDone}: $target'
                                      : l10n.adminPopupActionTestDone,
                                ),
                              ),
                            );
                          },
                          isPreview: true,
                        ),
                      );
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit_outlined, size: 20),
                    tooltip: l10n.editorPicksEdit,
                    onPressed: () => _showFormDialog(existing: item),
                  ),
                  IconButton(
                    icon: const Icon(Icons.restart_alt_rounded, size: 20),
                    tooltip: l10n.popupResetStats,
                    onPressed: () => _confirmResetStats(item),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline, size: 20, color: Colors.red),
                    tooltip: l10n.deleteAction,
                    onPressed: () => _confirmDelete(item),
                  ),
                ],
              );

              if (isWide) {
                return Row(
                  children: [
                    Expanded(child: statsWidget),
                    const SizedBox(width: 12),
                    actionsWidget,
                  ],
                );
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  statsWidget,
                  const SizedBox(height: 6),
                  actionsWidget,
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStatChip(IconData icon, String value, String label, Color color, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.bold, color: color),
              ),
              Text(
                label,
                style: GoogleFonts.outfit(fontSize: 10, color: isDark ? Colors.white60 : Colors.black54),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
