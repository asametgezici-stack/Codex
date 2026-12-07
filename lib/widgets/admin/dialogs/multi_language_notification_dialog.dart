import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../../../providers/locale_provider.dart';
import '../../../services/admin_service.dart';
import '../../../services/popup_announcement_service.dart';
import '../../../theme/mobile_folio_theme.dart';
import '../../mobile/folio_bento.dart';
import '../../mobile/folio_buttons.dart';

class MultiLanguageNotificationDialog extends StatefulWidget {
  final AdminService adminService;
  final Function(bool isFixing) onLoadingStateChanged;

  const MultiLanguageNotificationDialog({
    super.key,
    required this.adminService,
    required this.onLoadingStateChanged,
  });

  static Future<void> show(
    BuildContext context, {
    required AdminService adminService,
    required Function(bool isFixing) onLoadingStateChanged,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => MultiLanguageNotificationDialog(
        adminService: adminService,
        onLoadingStateChanged: onLoadingStateChanged,
      ),
    );
  }

  @override
  State<MultiLanguageNotificationDialog> createState() =>
      _MultiLanguageNotificationDialogState();
}

class _MultiLanguageNotificationDialogState
    extends State<MultiLanguageNotificationDialog> {
  String _selectedLanguage = 'tr';
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  final TextEditingController _searchFilterController = TextEditingController();

  final Map<String, String> _titlesMap = {};
  final Map<String, String> _messagesMap = {};

  bool _isTranslating = false;
  String _translateProgress = '';
  bool _showReviewPanel = false;
  String _filterQuery = '';

  final List<String> _emojis = [
    "🌸", "🌺", "🦋", "✨", "🎉", "📖", "🔥", "💖", "👀", "🚀", "⚡", "🌟"
  ];

  @override
  void initState() {
    super.initState();
    _titleController.addListener(() {
      _titlesMap[_selectedLanguage] = _titleController.text;
    });
    _messageController.addListener(() {
      _messagesMap[_selectedLanguage] = _messageController.text;
    });
    _searchFilterController.addListener(() {
      setState(() {
        _filterQuery = _searchFilterController.text.trim().toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _messageController.dispose();
    _searchFilterController.dispose();
    super.dispose();
  }

  void _onLanguageSelected(String newLang) {
    if (newLang == _selectedLanguage) return;

    // Save active text
    _titlesMap[_selectedLanguage] = _titleController.text;
    _messagesMap[_selectedLanguage] = _messageController.text;

    setState(() {
      _selectedLanguage = newLang;
      _titleController.text = _titlesMap[newLang] ?? '';
      _messageController.text = _messagesMap[newLang] ?? '';
    });
  }

  Future<void> _performAutoTranslateAll() async {
    final l10n = AppLocalizations.of(context)!;
    final currentTitle = _titleController.text.trim();
    final currentMessage = _messageController.text.trim();

    if (currentTitle.isEmpty || currentMessage.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.lutfenOnceBirDilde),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    _titlesMap[_selectedLanguage] = currentTitle;
    _messagesMap[_selectedLanguage] = currentMessage;

    setState(() {
      _isTranslating = true;
      _translateProgress = '0 / ${kSupportedLanguageCodes.length - 1}';
    });

    try {
      final result = await PopupAnnouncementService.autoTranslateAllLanguages(
        title: currentTitle,
        message: currentMessage,
        sourceLang: _selectedLanguage,
        targetLanguages: kSupportedLanguageCodes,
        onProgress: (completed, total) {
          if (mounted) {
            setState(() {
              _translateProgress = '$completed / $total';
            });
          }
        },
      );

      final Map<String, String> newTitles =
          Map<String, String>.from(result['titles'] ?? {});
      final Map<String, String> newMessages =
          Map<String, String>.from(result['messages'] ?? {});

      setState(() {
        _titlesMap.addAll(newTitles);
        _messagesMap.addAll(newMessages);
        _titleController.text = _titlesMap[_selectedLanguage] ?? currentTitle;
        _messageController.text = _messagesMap[_selectedLanguage] ?? currentMessage;
        _showReviewPanel = true; // Automatically reveal review panel for verification
        _isTranslating = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n.adminMultiLangTranslatedMsg('${_titlesMap.length}'),
            ),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 4),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isTranslating = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${l10n.ceviriHatasiE}: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _sendToSelectedLanguage() async {
    final l10n = AppLocalizations.of(context)!;
    final title = _titleController.text.trim();
    final message = _messageController.text.trim();

    if (message.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.bildirimIcerigi),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    final messenger = ScaffoldMessenger.of(context);
    final langLabel = kLanguageNames[_selectedLanguage] ?? _selectedLanguage;
    Navigator.pop(context);
    widget.onLoadingStateChanged(true);

    try {
      final count = await widget.adminService.sendSystemNotificationByLanguage(
        language: _selectedLanguage,
        title: title.isNotEmpty ? title : 'Codex',
        message: message,
      );

      messenger.showSnackBar(
        SnackBar(
          content: Text(
            l10n.adminMultiLangSentForLang(langLabel, '$count'),
          ),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.adminNotifSendFailed(e.toString())),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      widget.onLoadingStateChanged(false);
    }
  }

  Future<void> _sendToAllLanguages() async {
    final l10n = AppLocalizations.of(context)!;
    _titlesMap[_selectedLanguage] = _titleController.text.trim();
    _messagesMap[_selectedLanguage] = _messageController.text.trim();

    if ((_messagesMap[_selectedLanguage] ?? '').isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.bildirimIcerigi),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    // Auto-fill fallback for any languages not yet in the map
    final defaultTitle = _titlesMap[_selectedLanguage] ?? 'Codex';
    final defaultMessage = _messagesMap[_selectedLanguage] ?? '';

    for (final code in kSupportedLanguageCodes) {
      if (!_titlesMap.containsKey(code) || _titlesMap[code]!.trim().isEmpty) {
        _titlesMap[code] = defaultTitle;
      }
      if (!_messagesMap.containsKey(code) || _messagesMap[code]!.trim().isEmpty) {
        _messagesMap[code] = defaultMessage;
      }
    }

    final messenger = ScaffoldMessenger.of(context);
    Navigator.pop(context);
    widget.onLoadingStateChanged(true);

    try {
      final count = await widget.adminService.sendMultiLanguageNotification(
        titles: _titlesMap,
        messages: _messagesMap,
        defaultLanguage: _selectedLanguage,
      );

      messenger.showSnackBar(
        SnackBar(
          content: Text(
            l10n.adminMultiLangAllSentSuccess('$count'),
          ),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 4),
        ),
      );
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.adminMultiLangError(e.toString())),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      widget.onLoadingStateChanged(false);
    }
  }

  Widget _buildMobileFolioDialog(
    BuildContext context,
    AppLocalizations l10n,
    bool isWide,
    int translatedCount,
  ) {
    final t = context.folio;
    return AlertDialog(
      backgroundColor: t.surfaceCard,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
        side: BorderSide(color: t.borderSubtle),
      ),
      title: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: t.contrastBlock,
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            ),
            child: Icon(Icons.language_rounded, color: t.signalCoral, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FolioMonoBadge(
                  label: folioUpper(context, l10n.dileOzelBildirim),
                  backgroundColor: t.signalCoral.withValues(alpha: 0.14),
                  textColor: t.signalCoral,
                  fontSize: 12,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.adminMultiLangCenterTitle,
                  style: FolioTypography.body(
                    fontSize: 12,
                    color: t.inkSecondary,
                  ),
                ),
              ],
            ),
          ),
          FolioIconButton(
            icon: Icons.close_rounded,
            size: 34,
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      content: SizedBox(
        width: isWide ? 680 : double.maxFinite,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.adminMultiLangStep1Upper,
                style: FolioTypography.mono(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: t.inkSecondary,
                ),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: _selectedLanguage,
                isExpanded: true,
                dropdownColor: t.surfaceCard,
                style: FolioTypography.body(color: t.inkPrimary, fontSize: 13.5),
                decoration: InputDecoration(
                  labelText: l10n.hedefDil,
                  labelStyle:
                      FolioTypography.body(color: t.inkSecondary, fontSize: 13),
                  filled: true,
                  fillColor: t.surfaceElevated,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    borderSide: BorderSide(color: t.borderSubtle),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    borderSide: BorderSide(color: t.signalCoral),
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                ),
                items: kSupportedLanguageCodes.map((code) {
                  final hasTranslation =
                      (_messagesMap[code] ?? '').trim().isNotEmpty;
                  final label = kLanguageNames[code] ?? code;
                  return DropdownMenuItem(
                    value: code,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (hasTranslation) ...[
                          const SizedBox(width: 8),
                          FolioMonoBadge(
                            label: l10n.adminTranslatedUpper,
                            backgroundColor:
                                t.statusSuccess.withValues(alpha: 0.14),
                            textColor: t.statusSuccess,
                          ),
                        ],
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (val) {
                  if (val != null) _onLanguageSelected(val);
                },
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _titleController,
                style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
                decoration: InputDecoration(
                  labelText:
                      '${l10n.bildirimBasligi} (${kLanguageNames[_selectedLanguage] ?? _selectedLanguage})',
                  labelStyle:
                      FolioTypography.body(color: t.inkSecondary, fontSize: 13),
                  hintText: l10n.ornHarikaHaber,
                  hintStyle: FolioTypography.body(color: t.inkMuted),
                  filled: true,
                  fillColor: t.surfaceElevated,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    borderSide: BorderSide(color: t.borderSubtle),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    borderSide: BorderSide(color: t.signalCoral),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _messageController,
                maxLines: 3,
                style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
                decoration: InputDecoration(
                  labelText:
                      '${l10n.bildirimIcerigi} (${kLanguageNames[_selectedLanguage] ?? _selectedLanguage})',
                  labelStyle:
                      FolioTypography.body(color: t.inkSecondary, fontSize: 13),
                  hintText: l10n.ornYeniBolumYayinlandi,
                  hintStyle: FolioTypography.body(color: t.inkMuted),
                  filled: true,
                  fillColor: t.surfaceElevated,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    borderSide: BorderSide(color: t.borderSubtle),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    borderSide: BorderSide(color: t.signalCoral),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: _emojis.map((emoji) {
                  return InkWell(
                    onTap: () {
                      final text = _messageController.text;
                      final selection = _messageController.selection;
                      final newText = text.replaceRange(
                        selection.start.clamp(0, text.length),
                        selection.end.clamp(0, text.length),
                        emoji,
                      );
                      _messageController.text = newText;
                      _messageController.selection =
                          TextSelection.fromPosition(
                        TextPosition(
                          offset: selection.start.clamp(0, text.length) +
                              emoji.length,
                        ),
                      );
                    },
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.innerRadius),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: t.surfaceElevated,
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.innerRadius),
                        border: Border.all(color: t.borderSubtle),
                      ),
                      child: Text(emoji, style: const TextStyle(fontSize: 16)),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              FolioBentoCard(
                padding: const EdgeInsets.all(14),
                borderRadius: FolioMetrics.midRadius,
                backgroundColor: t.surfaceElevated,
                borderColor: t.petrolTeal.withValues(alpha: 0.45),
                enableHaptics: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.g_translate_rounded,
                            color: t.petrolTeal, size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            l10n.adminAutoTranslateEngineTitle,
                            style: FolioTypography.display(
                              fontWeight: FontWeight.w800,
                              fontSize: 14,
                              color: t.inkPrimary,
                            ),
                          ),
                        ),
                        if (translatedCount > 0)
                          FolioMonoBadge(
                            label:
                                '$translatedCount / ${kSupportedLanguageCodes.length}',
                            backgroundColor:
                                t.statusSuccess.withValues(alpha: 0.14),
                            textColor: t.statusSuccess,
                          ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.adminMultiLangEngineDesc,
                      style: FolioTypography.body(
                        fontSize: 12,
                        color: t.inkSecondary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    FolioTactileButton(
                      label: _isTranslating
                          ? l10n.adminTranslatingProgress(_translateProgress)
                          : l10n.adminTranslateAll60Btn,
                      leadingIcon: Icons.translate_rounded,
                      variant: FolioButtonVariant.petrolSecondary,
                      phase: _isTranslating
                          ? FolioButtonPhase.loading
                          : FolioButtonPhase.idle,
                      expanded: true,
                      height: 44,
                      onPressed:
                          _isTranslating ? null : _performAutoTranslateAll,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              FolioBentoCard(
                onTap: () =>
                    setState(() => _showReviewPanel = !_showReviewPanel),
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                borderRadius: FolioMetrics.midRadius,
                backgroundColor: t.surfaceElevated,
                borderColor:
                    _showReviewPanel ? t.signalCoral : t.borderSubtle,
                child: Row(
                  children: [
                    Icon(Icons.rate_review_rounded,
                        color: t.signalCoral, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.adminReviewTranslationsCountTitle,
                        style: FolioTypography.body(
                          fontWeight: FontWeight.w700,
                          fontSize: 13.5,
                          color: t.inkPrimary,
                        ),
                      ),
                    ),
                    Icon(
                      _showReviewPanel
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.keyboard_arrow_down_rounded,
                      color: t.inkSecondary,
                    ),
                  ],
                ),
              ),
              if (_showReviewPanel) ...[
                const SizedBox(height: 10),
                TextField(
                  controller: _searchFilterController,
                  style: FolioTypography.body(color: t.inkPrimary, fontSize: 13),
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search_rounded,
                        size: 18, color: t.inkSecondary),
                    hintText: l10n.adminSearchLangHint,
                    hintStyle:
                        FolioTypography.body(color: t.inkMuted, fontSize: 12.5),
                    filled: true,
                    fillColor: t.surfaceElevated,
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    enabledBorder: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.midRadius),
                      borderSide: BorderSide(color: t.borderSubtle),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.midRadius),
                      borderSide: BorderSide(color: t.signalCoral),
                    ),
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  constraints: const BoxConstraints(maxHeight: 280),
                  decoration: BoxDecoration(
                    color: t.bgCanvas,
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.midRadius),
                    border: Border.all(color: t.borderSubtle),
                  ),
                  child: ListView.separated(
                    shrinkWrap: true,
                    padding: const EdgeInsets.all(10),
                    itemCount: kSupportedLanguageCodes.length,
                    separatorBuilder: (c, i) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final code = kSupportedLanguageCodes[index];
                      final name = kLanguageNames[code] ?? code;

                      if (_filterQuery.isNotEmpty &&
                          !name.toLowerCase().contains(_filterQuery) &&
                          !code.toLowerCase().contains(_filterQuery)) {
                        return const SizedBox.shrink();
                      }

                      final transTitle = _titlesMap[code] ?? '';
                      final transMsg = _messagesMap[code] ?? '';
                      final hasContent = transMsg.trim().isNotEmpty;
                      final isSel = _selectedLanguage == code;

                      return FolioBentoCard(
                        padding: const EdgeInsets.all(10),
                        borderRadius: FolioMetrics.midRadius,
                        backgroundColor: t.surfaceCard,
                        borderColor: isSel ? t.signalCoral : t.borderSubtle,
                        enableHaptics: false,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    name,
                                    style: FolioTypography.body(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 13,
                                      color: t.inkPrimary,
                                    ),
                                  ),
                                ),
                                FolioMonoBadge(
                                  label: hasContent
                                      ? l10n.adminTranslatedUpper
                                      : l10n.adminPendingUpper,
                                  backgroundColor: (hasContent
                                          ? t.statusSuccess
                                          : t.inkMuted)
                                      .withValues(alpha: 0.14),
                                  textColor:
                                      hasContent ? t.statusSuccess : t.inkMuted,
                                ),
                                const SizedBox(width: 6),
                                TextButton(
                                  onPressed: () => _onLanguageSelected(code),
                                  style: TextButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 2),
                                    minimumSize: Size.zero,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: Text(
                                    isSel ? l10n.adminEditingChipLabel : l10n.select,
                                    style: FolioTypography.mono(
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w700,
                                      color: isSel
                                          ? t.signalCoral
                                          : t.petrolTeal,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              initialValue: transTitle,
                              key: ValueKey('mobile_title_${code}_$transTitle'),
                              style: FolioTypography.body(
                                  fontSize: 12, color: t.inkPrimary),
                              decoration: InputDecoration(
                                isDense: true,
                                labelText: l10n.editorPicksTitleLabel,
                                labelStyle: FolioTypography.body(
                                    fontSize: 11.5, color: t.inkSecondary),
                                filled: true,
                                fillColor: t.surfaceElevated,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                      FolioMetrics.innerRadius),
                                  borderSide:
                                      BorderSide(color: t.borderSubtle),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 6),
                              ),
                              onChanged: (val) {
                                _titlesMap[code] = val;
                                if (_selectedLanguage == code) {
                                  _titleController.text = val;
                                }
                              },
                            ),
                            const SizedBox(height: 6),
                            TextFormField(
                              initialValue: transMsg,
                              key: ValueKey('mobile_msg_${code}_$transMsg'),
                              maxLines: 2,
                              style: FolioTypography.body(
                                  fontSize: 12, color: t.inkPrimary),
                              decoration: InputDecoration(
                                isDense: true,
                                labelText: l10n.mesajIcerigi,
                                labelStyle: FolioTypography.body(
                                    fontSize: 11.5, color: t.inkSecondary),
                                filled: true,
                                fillColor: t.surfaceElevated,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                      FolioMetrics.innerRadius),
                                  borderSide:
                                      BorderSide(color: t.borderSubtle),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 6),
                              ),
                              onChanged: (val) {
                                _messagesMap[code] = val;
                                if (_selectedLanguage == code) {
                                  _messageController.text = val;
                                }
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      actionsPadding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      actions: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.end,
          children: [
            FolioTactileButton(
              label: l10n.editorPicksCancel,
              variant: FolioButtonVariant.outlineHairline,
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              onPressed: () => Navigator.pop(context),
            ),
            FolioTactileButton(
              label: l10n.adminSendToSelectedLangBtn(
                kLanguageNames[_selectedLanguage]?.split(' ').last ??
                    _selectedLanguage,
              ),
              leadingIcon: Icons.send_rounded,
              variant: FolioButtonVariant.petrolSecondary,
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              onPressed: _isTranslating ? null : _sendToSelectedLanguage,
            ),
            FolioTactileButton(
              label: l10n.adminSendToAll60LangsBtn,
              leadingIcon: Icons.rocket_launch_rounded,
              variant: FolioButtonVariant.primaryCoral,
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              onPressed: _isTranslating ? null : _sendToAllLanguages,
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth > 700;

    final translatedCount = _messagesMap.values
        .where((m) => m.trim().isNotEmpty)
        .length;

    if (!kIsWeb) {
      return _buildMobileFolioDialog(context, l10n, isWide, translatedCount);
    }

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.orange.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.language_rounded, color: Colors.orange),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.dileOzelBildirim,
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                Text(
                  l10n.adminMultiLangCenterTitle,
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close_rounded),
          ),
        ],
      ),
      content: SizedBox(
        width: isWide ? 680 : double.maxFinite,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ─── 1. ACTIVE LANGUAGE SELECTOR ───
              Text(
                l10n.adminMultiLangStep1Title,
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white70 : Colors.black87,
                ),
              ),
              const SizedBox(height: 6),
              DropdownButtonFormField<String>(
                initialValue: _selectedLanguage,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: l10n.hedefDil,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                ),
                items: kSupportedLanguageCodes.map((code) {
                  final hasTranslation =
                      (_messagesMap[code] ?? '').trim().isNotEmpty;
                  final label = kLanguageNames[code] ?? code;
                  return DropdownMenuItem(
                    value: code,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (hasTranslation)
                          Container(
                            margin: const EdgeInsets.only(left: 8),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.green.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              l10n.adminTranslatedLabel,
                              style: const TextStyle(
                                fontSize: 10,
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (val) {
                  if (val != null) _onLanguageSelected(val);
                },
              ),

              const SizedBox(height: 14),

              // ─── 2. TITLE & MESSAGE FIELDS ───
              TextField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText:
                      '${l10n.bildirimBasligi} (${kLanguageNames[_selectedLanguage] ?? _selectedLanguage})',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  hintText: l10n.ornHarikaHaber,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _messageController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText:
                      '${l10n.bildirimIcerigi} (${kLanguageNames[_selectedLanguage] ?? _selectedLanguage})',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  hintText: l10n.ornYeniBolumYayinlandi,
                ),
              ),

              const SizedBox(height: 10),

              // Quick Emoji Bar
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: _emojis.map((emoji) {
                  return InkWell(
                    onTap: () {
                      final text = _messageController.text;
                      final selection = _messageController.selection;
                      final newText = text.replaceRange(
                        selection.start.clamp(0, text.length),
                        selection.end.clamp(0, text.length),
                        emoji,
                      );
                      _messageController.text = newText;
                      _messageController.selection =
                          TextSelection.fromPosition(
                        TextPosition(
                          offset: selection.start.clamp(0, text.length) +
                              emoji.length,
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.white.withValues(alpha: 0.08)
                            : Colors.grey.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(emoji, style: const TextStyle(fontSize: 16)),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 16),

              // ─── 3. AUTO-TRANSLATE (ALL 60 LANGUAGES) ───
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF6C5CE7).withValues(alpha: 0.12),
                      Colors.orange.withValues(alpha: 0.08),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: const Color(0xFF6C5CE7).withValues(alpha: 0.3),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.g_translate_rounded,
                          color: Color(0xFF6C5CE7),
                          size: 22,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            l10n.adminAutoTranslateEngineTitle,
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        if (translatedCount > 0)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: Colors.green.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                  color: Colors.green.withValues(alpha: 0.4)),
                            ),
                            child: Text(
                              l10n.adminLangsReadyCounter(
                                '$translatedCount',
                                '${kSupportedLanguageCodes.length}',
                              ),
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.adminMultiLangEngineDesc,
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed:
                            _isTranslating ? null : _performAutoTranslateAll,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6C5CE7),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        icon: _isTranslating
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.translate_rounded, size: 18),
                        label: Text(
                          _isTranslating
                              ? l10n.adminTranslatingProgress(_translateProgress)
                              : l10n.adminTranslateAll60EmojiBtn,
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.bold,
                            fontSize: 13.5,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              // ─── 4. TRANSLATIONS REVIEW & CONFIRMATION PANEL (60 LANGUAGES) ───
              InkWell(
                onTap: () {
                  setState(() => _showReviewPanel = !_showReviewPanel);
                },
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.05)
                        : Colors.grey.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _showReviewPanel
                          ? Colors.orange.withValues(alpha: 0.5)
                          : Colors.grey.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.rate_review_rounded,
                          color: Colors.orange, size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          l10n.adminReviewTranslationsEmojiTitle,
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.w700,
                            fontSize: 13.5,
                          ),
                        ),
                      ),
                      Icon(
                        _showReviewPanel
                            ? Icons.keyboard_arrow_up_rounded
                            : Icons.keyboard_arrow_down_rounded,
                        color: Colors.grey,
                      ),
                    ],
                  ),
                ),
              ),

              if (_showReviewPanel) ...[
                const SizedBox(height: 10),
                // Filter search bar
                TextField(
                  controller: _searchFilterController,
                  decoration: InputDecoration(
                    prefixIcon:
                        const Icon(Icons.search_rounded, size: 18),
                    hintText: l10n.adminSearchLangHint,
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 10),

                // List of 60 languages with inline editable fields
                Container(
                  constraints: const BoxConstraints(maxHeight: 280),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF141824)
                        : const Color(0xFFF8F9FA),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isDark
                          ? Colors.white.withValues(alpha: 0.08)
                          : Colors.black.withValues(alpha: 0.08),
                    ),
                  ),
                  child: ListView.separated(
                    shrinkWrap: true,
                    padding: const EdgeInsets.all(10),
                    itemCount: kSupportedLanguageCodes.length,
                    separatorBuilder: (c, i) => const Divider(height: 16),
                    itemBuilder: (context, index) {
                      final code = kSupportedLanguageCodes[index];
                      final name = kLanguageNames[code] ?? code;

                      if (_filterQuery.isNotEmpty &&
                          !name.toLowerCase().contains(_filterQuery) &&
                          !code.toLowerCase().contains(_filterQuery)) {
                        return const SizedBox.shrink();
                      }

                      final transTitle = _titlesMap[code] ?? '';
                      final transMsg = _messagesMap[code] ?? '';
                      final hasContent = transMsg.trim().isNotEmpty;

                      return Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.white.withValues(alpha: 0.03)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: _selectedLanguage == code
                                ? Colors.orange.withValues(alpha: 0.6)
                                : Colors.transparent,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  name,
                                  style: GoogleFonts.outfit(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                                const Spacer(),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: hasContent
                                        ? Colors.green.withValues(alpha: 0.15)
                                        : Colors.grey.withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    hasContent
                                        ? '✅ ${l10n.adminTranslatedLabel}'
                                        : l10n.adminWaitingLabel,
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: hasContent
                                          ? Colors.green
                                          : Colors.grey,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                TextButton(
                                  onPressed: () => _onLanguageSelected(code),
                                  style: TextButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 2),
                                    minimumSize: Size.zero,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: Text(
                                    _selectedLanguage == code
                                        ? l10n.adminEditingChipLabel
                                        : l10n.select,
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: _selectedLanguage == code
                                          ? Colors.orange
                                          : const Color(0xFF6C5CE7),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            // Inline editable title
                            TextFormField(
                              initialValue: transTitle,
                              key: ValueKey('title_${code}_$transTitle'),
                              decoration: InputDecoration(
                                isDense: true,
                                labelText: l10n.editorPicksTitleLabel,
                                border: const OutlineInputBorder(),
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 6),
                              ),
                              style: const TextStyle(fontSize: 12),
                              onChanged: (val) {
                                _titlesMap[code] = val;
                                if (_selectedLanguage == code) {
                                  _titleController.text = val;
                                }
                              },
                            ),
                            const SizedBox(height: 6),
                            // Inline editable message
                            TextFormField(
                              initialValue: transMsg,
                              key: ValueKey('msg_${code}_$transMsg'),
                              maxLines: 2,
                              decoration: InputDecoration(
                                isDense: true,
                                labelText: l10n.mesajIcerigi,
                                border: const OutlineInputBorder(),
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 6),
                              ),
                              style: const TextStyle(fontSize: 12),
                              onChanged: (val) {
                                _messagesMap[code] = val;
                                if (_selectedLanguage == code) {
                                  _messageController.text = val;
                                }
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      actionsPadding: const EdgeInsets.all(16),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                l10n.editorPicksCancel,
                style: const TextStyle(color: Colors.grey),
              ),
            ),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton.icon(
                  onPressed: _isTranslating ? null : _sendToSelectedLanguage,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.orange,
                    side: const BorderSide(color: Colors.orange),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  icon: const Icon(Icons.send_rounded, size: 16),
                  label: Text(
                    l10n.adminSendToSelectedLangBtn(
                      kLanguageNames[_selectedLanguage]?.split(' ').last ??
                          _selectedLanguage,
                    ),
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: _isTranslating ? null : _sendToAllLanguages,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  icon: const Icon(Icons.rocket_launch_rounded, size: 16),
                  label: Text(
                    l10n.adminSendToAll60EmojiBtn,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
