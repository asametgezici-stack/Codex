import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../../../providers/locale_provider.dart';
import '../../../services/admin_service.dart';
import '../../../services/popup_announcement_service.dart';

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
              '✅ ${_titlesMap.length} dil için çeviri tamamlandı! Aşağıdaki panelden tüm çevirileri inceleyebilir ve teyit edebilirsiniz.',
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

    Navigator.pop(context);
    widget.onLoadingStateChanged(true);

    final langLabel = kLanguageNames[_selectedLanguage] ?? _selectedLanguage;

    final count = await widget.adminService.sendSystemNotificationByLanguage(
      language: _selectedLanguage,
      title: title.isNotEmpty ? title : 'Codex',
      message: message,
    );

    widget.onLoadingStateChanged(false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '$langLabel dilindeki $count kullanıcıya bildirim başarıyla iletildi! 🚀',
          ),
          backgroundColor: Colors.green,
        ),
      );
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

    Navigator.pop(context);
    widget.onLoadingStateChanged(true);

    final count = await widget.adminService.sendMultiLanguageNotification(
      titles: _titlesMap,
      messages: _messagesMap,
      defaultLanguage: _selectedLanguage,
    );

    widget.onLoadingStateChanged(false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '🎉 Tüm dillerdeki toplam $count kullanıcıya kendi dillerine özel bildirim başarıyla iletildi!',
          ),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 4),
        ),
      );
    }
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
                  '60 Dil Destekli Çok Dilli Toplu Bildirim Merkezi',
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
                '1. Düzenlenen Dil Seçimi',
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white70 : Colors.black87,
                ),
              ),
              const SizedBox(height: 6),
              DropdownButtonFormField<String>(
                value: _selectedLanguage,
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
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(label),
                        if (hasTranslation)
                          Container(
                            margin: const EdgeInsets.only(left: 8),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.green.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              'Çevrildi',
                              style: TextStyle(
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
                            'Otomatik Çeviri & Teyit Motoru',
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
                              '$translatedCount / ${kSupportedLanguageCodes.length} Dil Hazır ✅',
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
                      'Yazdığınız metni 60 dünya diline anında çevirin. Çevirileri aşağıdaki panelden tek tek inceleyebilir, düzeltebilir ve teyit edebilirsiniz.',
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
                              ? 'Çevriliyor ($_translateProgress)...'
                              : '🌍 Tümünü 60 Dile Çevir',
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
                          '📋 Çevirileri İncele & Teyit Et (60 Dil)',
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
                    hintText: 'Dil ara (Örn: Almanca, ja, ar, Arapça...)',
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
                                    hasContent ? '✅ Çevrildi' : '⏳ Bekliyor',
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
                                        ? 'Düzenleniyor'
                                        : 'Seç',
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
                              decoration: const InputDecoration(
                                isDense: true,
                                labelText: 'Başlık',
                                border: OutlineInputBorder(),
                                contentPadding: EdgeInsets.symmetric(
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
                              decoration: const InputDecoration(
                                isDense: true,
                                labelText: 'Mesaj İçeriği',
                                border: OutlineInputBorder(),
                                contentPadding: EdgeInsets.symmetric(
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
                    'Seçili Dile (${kLanguageNames[_selectedLanguage]?.split(' ').last ?? _selectedLanguage}) Gönder',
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
                  label: const Text(
                    '🚀 Tüm Dillere Gönder (60 Dil)',
                    style: TextStyle(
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
