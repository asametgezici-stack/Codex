import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../services/tts_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../mobile/folio_buttons.dart';

class AppearanceSettingsSheet extends StatefulWidget {
  final Color bgColor;
  final Color textColor;
  final double fontSize;
  final String fontFamily;
  final List<String> fontOptions;
  final double warmthLevel;
  final TtsService ttsService;
  final String selectedTtsLanguage;
  final ScrollController? scrollController;

  final Function(String, Color, Color) onThemeChanged;
  final Function(double) onWarmthChanged;
  final Function(double) onFontSizeChanged;
  final Function(String) onFontFamilyChanged;
  final Function(String) onTtsLanguageChanged;

  const AppearanceSettingsSheet({
    super.key,
    required this.bgColor,
    required this.textColor,
    required this.fontSize,
    required this.fontFamily,
    required this.fontOptions,
    this.warmthLevel = 0.0,
    this.scrollController,
    required this.ttsService,
    required this.selectedTtsLanguage,
    required this.onThemeChanged,
    required this.onWarmthChanged,
    required this.onFontSizeChanged,
    required this.onFontFamilyChanged,
    required this.onTtsLanguageChanged,
  });

  @override
  State<AppearanceSettingsSheet> createState() =>
      _AppearanceSettingsSheetState();
}

class _AppearanceSettingsSheetState extends State<AppearanceSettingsSheet> {
  double _currentSpeechRate = 1.0;
  String _currentLanguage = 'tr-TR';
  double _currentWarmth = 0.0;
  Color _currentBgColor = const Color(0xFFFFFFFF);
  Color _currentTextColor = const Color(0xFF1A1A1A);
  String _currentFontFamily = 'Merriweather';
  double _currentFontSize = 20.0;

  @override
  void initState() {
    super.initState();
    _currentSpeechRate = widget.ttsService.speechRate;
    _currentLanguage = widget.selectedTtsLanguage;
    _currentWarmth = widget.warmthLevel;
    _currentBgColor = widget.bgColor;
    _currentTextColor = widget.textColor;
    _currentFontFamily = widget.fontFamily;
    _currentFontSize = widget.fontSize;
  }

  List<Map<String, dynamic>> _buildAestheticThemes(AppLocalizations l10n) => [
        {
          'id': 'sakura',
          'name': l10n.appearanceThemeSakura,
          'bg': const Color(0xFFFFF0F5),
          'text': const Color(0xFF4A2A32),
        },
        {
          'id': 'lavender',
          'name': l10n.appearanceThemeLavender,
          'bg': const Color(0xFFF5F0FF),
          'text': const Color(0xFF36284F),
        },
        {
          'id': 'mint',
          'name': l10n.appearanceThemeMint,
          'bg': const Color(0xFFF0F7F4),
          'text': const Color(0xFF1D382B),
        },
        {
          'id': 'peach',
          'name': l10n.seftali,
          'bg': const Color(0xFFFFF5EE),
          'text': const Color(0xFF4D3628),
        },
        {
          'id': 'berry',
          'name': l10n.murdum,
          'bg': const Color(0xFF1E1424),
          'text': const Color(0xFFEBDDF5),
        },
        {
          'id': 'sepia',
          'name': l10n.appearanceThemeSepia,
          'bg': const Color(0xFFF4ECD8),
          'text': const Color(0xFF5B4636),
        },
        {
          'id': 'paper',
          'name': l10n.kagit,
          'bg': const Color(0xFFF8F5F2),
          'text': const Color(0xFF2C2C2C),
        },
        {
          'id': 'light',
          'name': l10n.appearanceThemeBright,
          'bg': const Color(0xFFFFFFFF),
          'text': const Color(0xFF1A1A1A),
        },
        {
          'id': 'dark',
          'name': '🖤 ${l10n.themeDark}',
          'bg': const Color(0xFF0F0F0F),
          'text': const Color(0xFFE0E0E0),
        },
      ];

  /// Safely try GoogleFonts; maps known aesthetic font names directly to GoogleFonts constructors.
  TextStyle _safeGoogleFont(
    String family, {
    Color? color,
    FontWeight? fontWeight,
    double? fontSize,
  }) {
    switch (family) {
      case 'Playfair Display':
        return GoogleFonts.playfairDisplay(
            color: color, fontWeight: fontWeight, fontSize: fontSize);
      case 'Cormorant Garamond':
        return GoogleFonts.cormorantGaramond(
            color: color, fontWeight: fontWeight, fontSize: fontSize);
      case 'Lora':
        return GoogleFonts.lora(
            color: color, fontWeight: fontWeight, fontSize: fontSize);
      case 'Merriweather':
        return GoogleFonts.merriweather(
            color: color, fontWeight: fontWeight, fontSize: fontSize);
      case 'Outfit':
        return GoogleFonts.outfit(
            color: color, fontWeight: fontWeight, fontSize: fontSize);
      case 'Montserrat':
        return GoogleFonts.montserrat(
            color: color, fontWeight: fontWeight, fontSize: fontSize);
      case 'Lato':
        return GoogleFonts.lato(
            color: color, fontWeight: fontWeight, fontSize: fontSize);
      case 'Roboto':
        return GoogleFonts.roboto(
            color: color, fontWeight: fontWeight, fontSize: fontSize);
      default:
        try {
          return GoogleFonts.getFont(
            family,
            color: color,
            fontWeight: fontWeight,
            fontSize: fontSize,
          );
        } catch (_) {
          return GoogleFonts.merriweather(
            color: color,
            fontWeight: fontWeight,
            fontSize: fontSize,
          );
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    final aestheticThemes = _buildAestheticThemes(l10n);
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      decoration: BoxDecoration(
        color: _currentBgColor,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(FolioMetrics.outerRadius),
        ),
        border: Border(
          top: BorderSide(color: _currentTextColor.withValues(alpha: 0.14)),
          left: BorderSide(color: _currentTextColor.withValues(alpha: 0.14)),
          right: BorderSide(color: _currentTextColor.withValues(alpha: 0.14)),
        ),
      ),
      child: SingleChildScrollView(
        controller: widget.scrollController,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                margin: const EdgeInsets.only(bottom: 16),
                width: 38,
                height: 4,
                decoration: BoxDecoration(
                  color: _currentTextColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: FolioMonoBadge(
                      label: folioUpper(context, l10n.appearanceSettings),
                      backgroundColor: t.signalCoral.withValues(alpha: 0.14),
                      textColor: t.signalCoral,
                      fontSize: 12.5,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                    ),
                  ),
                ),
                FolioIconButton(
                  icon: Icons.close_rounded,
                  size: 36,
                  iconColor: _currentTextColor,
                  backgroundColor: _currentTextColor.withValues(alpha: 0.06),
                  borderColor: _currentTextColor.withValues(alpha: 0.14),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Estetik Okuma Temaları
            _sectionLabel(l10n.estetikOkumaTemalariPastel),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: aestheticThemes.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 2.25,
              ),
              itemBuilder: (context, index) {
                final theme = aestheticThemes[index];
                return _themeBtn(
                  t,
                  theme['id'] as String,
                  theme['name'] as String,
                  theme['bg'] as Color,
                  theme['text'] as Color,
                );
              },
            ),
            const SizedBox(height: 24),

            // Göz Dinlendirme / Sıcaklık Filtresi (Warmth Filter)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _sectionLabel(l10n.appearanceEyeComfortLabel),
                FolioMonoBadge(
                  label: _currentWarmth > 0
                      ? "%${(_currentWarmth * 250).toInt()}"
                      : l10n.appearanceOffUpper,
                  backgroundColor: _currentWarmth > 0
                      ? t.signalCoral.withValues(alpha: 0.14)
                      : _currentTextColor.withValues(alpha: 0.07),
                  textColor: _currentWarmth > 0
                      ? t.signalCoral
                      : _currentTextColor.withValues(alpha: 0.6),
                ),
              ],
            ),
            Slider(
              value: _currentWarmth,
              min: 0.0,
              max: 0.40,
              activeColor: t.signalCoral,
              inactiveColor: _currentTextColor.withValues(alpha: 0.12),
              onChanged: (val) {
                setState(() => _currentWarmth = val);
                widget.onWarmthChanged(val);
              },
            ),
            const SizedBox(height: 16),

            // Font Size Controls (Slider + A- / A+ buttons)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _sectionLabel(l10n.fontSize),
                FolioMonoBadge(
                  label: "${_currentFontSize.toInt()} PX",
                  backgroundColor: t.signalCoral.withValues(alpha: 0.14),
                  textColor: t.signalCoral,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                FolioIconButton(
                  icon: Icons.text_decrease_rounded,
                  size: 38,
                  tooltip: l10n.kucult,
                  iconColor: _currentFontSize > 14
                      ? t.signalCoral
                      : _currentTextColor.withValues(alpha: 0.3),
                  backgroundColor: _currentTextColor.withValues(alpha: 0.05),
                  borderColor: _currentTextColor.withValues(alpha: 0.14),
                  onPressed: _currentFontSize > 14
                      ? () {
                          final newSize =
                              (_currentFontSize - 1.0).clamp(14.0, 36.0);
                          setState(() => _currentFontSize = newSize);
                          widget.onFontSizeChanged(newSize);
                        }
                      : null,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Slider(
                    value: _currentFontSize,
                    min: 14,
                    max: 36,
                    activeColor: t.signalCoral,
                    inactiveColor: t.signalCoral.withValues(alpha: 0.15),
                    onChanged: (val) {
                      setState(() => _currentFontSize = val);
                      widget.onFontSizeChanged(val);
                    },
                  ),
                ),
                const SizedBox(width: 6),
                FolioIconButton(
                  icon: Icons.text_increase_rounded,
                  size: 38,
                  tooltip: l10n.buyut,
                  iconColor: _currentFontSize < 36
                      ? t.signalCoral
                      : _currentTextColor.withValues(alpha: 0.3),
                  backgroundColor: _currentTextColor.withValues(alpha: 0.05),
                  borderColor: _currentTextColor.withValues(alpha: 0.14),
                  onPressed: _currentFontSize < 36
                      ? () {
                          final newSize =
                              (_currentFontSize + 1.0).clamp(14.0, 36.0);
                          setState(() => _currentFontSize = newSize);
                          widget.onFontSizeChanged(newSize);
                        }
                      : null,
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Font Family - Tüm Google Fonts seçenekleri
            _sectionLabel(l10n.edebiEstetikYaziTipleri),
            const SizedBox(height: 10),
            SizedBox(
              height: 44,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: widget.fontOptions.length,
                itemBuilder: (context, index) {
                  final family = widget.fontOptions[index];
                  final isSel = _currentFontFamily == family;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: InkWell(
                      onTap: () {
                        setState(() => _currentFontFamily = family);
                        widget.onFontFamilyChanged(family);
                      },
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.midRadius),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15, vertical: 8),
                        decoration: BoxDecoration(
                          color: isSel
                              ? t.signalCoral
                              : _currentTextColor.withValues(alpha: 0.05),
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.midRadius),
                          border: Border.all(
                            color: isSel
                                ? t.signalCoral
                                : _currentTextColor.withValues(alpha: 0.14),
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          family,
                          style: _safeGoogleFont(
                            family,
                            color: isSel ? Colors.white : _currentTextColor,
                            fontWeight:
                                isSel ? FontWeight.bold : FontWeight.w500,
                            fontSize: 13.5,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 24),
            Divider(color: _currentTextColor.withValues(alpha: 0.14)),
            const SizedBox(height: 16),

            // TTS Section
            Row(
              children: [
                Flexible(
                  child: FolioMonoBadge(
                    label: folioUpper(context, l10n.sesliOkumaTts),
                    backgroundColor: t.petrolTeal.withValues(alpha: 0.14),
                    textColor: t.petrolTeal,
                    fontSize: 12,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 5,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            _sectionLabel(l10n.dilLanguage),
            const SizedBox(height: 8),
            ...() {
              final normalizedCurrent =
                  TtsService.normalizeLocale(_currentLanguage);
              final langOptions = List<Map<String, String>>.from(
                TtsService.supportedTtsLanguages,
              );
              final hasExact =
                  langOptions.any((m) => m['code'] == normalizedCurrent);
              if (!hasExact) {
                langOptions.insert(0, {
                  'code': normalizedCurrent,
                  'label': normalizedCurrent,
                });
              }
              return [
                _buildDropdown(
                  value: normalizedCurrent,
                  items: langOptions
                      .map((m) => _buildLanguageItem(m['code']!, m['label']!))
                      .toList(),
                  onChanged: (val) async {
                    if (val == null) return;
                    final resolved = await widget.ttsService.setLanguage(val);
                    if (!mounted) return;
                    setState(() => _currentLanguage = resolved);
                    widget.onTtsLanguageChanged(resolved);
                  },
                ),
              ];
            }(),

            const SizedBox(height: 16),
            if (widget.ttsService.voices.isNotEmpty) ...[
              _sectionLabel(l10n.appearanceVoiceLabel),
              const SizedBox(height: 8),
              ...() {
                final voices = widget.ttsService.voices;
                final currentVoice = voices.any(
                        (v) => v['name'] == widget.ttsService.selectedVoice)
                    ? widget.ttsService.selectedVoice!
                    : voices.first['name']!;
                return [
                  _buildDropdown(
                    value: currentVoice,
                    items: voices
                        .map((v) => DropdownMenuItem<String>(
                              value: v['name']!,
                              child: Text(
                                v['label'] ?? v['name']!,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ))
                        .toList(),
                    onChanged: (val) async {
                      if (val == null) return;
                      await widget.ttsService.setVoice(val, _currentLanguage);
                      if (mounted) setState(() {});
                    },
                  ),
                ];
              }(),
              const SizedBox(height: 16),
            ],

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _sectionLabel(l10n.okumaHizi),
                FolioMonoBadge(
                  label: "${(_currentSpeechRate * 2).toStringAsFixed(1)}X",
                  backgroundColor: _currentTextColor.withValues(alpha: 0.07),
                  textColor: _currentTextColor,
                ),
              ],
            ),
            Slider(
              value: _currentSpeechRate.clamp(0.1, 1.0),
              min: 0.1,
              max: 1.0,
              divisions: 18,
              label: "${(_currentSpeechRate * 2).toStringAsFixed(1)}x",
              activeColor: t.signalCoral,
              inactiveColor: t.signalCoral.withValues(alpha: 0.14),
              onChanged: (val) {
                setState(() => _currentSpeechRate = val);
                widget.ttsService.setSpeechRate(val);
              },
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _sectionLabel(String label) => Text(
        label.toUpperCase(),
        style: FolioTypography.mono(
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.9,
          color: _currentTextColor.withValues(alpha: 0.65),
        ),
      );

  Widget _themeBtn(
      FolioTokens t, String themeId, String name, Color bg, Color text) {
    bool isSelected = _currentBgColor.toARGB32() == bg.toARGB32();
    return InkWell(
      onTap: () {
        setState(() {
          _currentBgColor = bg;
          _currentTextColor = text;
        });
        widget.onThemeChanged(themeId, bg, text);
      },
      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
      child: Container(
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          border: Border.all(
            color: isSelected
                ? t.signalCoral
                : _currentTextColor.withValues(alpha: 0.16),
            width: isSelected ? 2 : 1,
          ),
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isSelected) ...[
              Icon(Icons.check_circle_rounded, size: 14, color: t.signalCoral),
              const SizedBox(width: 4),
            ],
            Flexible(
              child: Text(
                name,
                style: FolioTypography.body(
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                  color: text,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown(
      {required String value,
      required List<DropdownMenuItem<String>> items,
      required Function(String?) onChanged}) {
    return DropdownButtonFormField<String>(
      key: ValueKey<String>(value),
      initialValue: value,
      dropdownColor: _currentBgColor,
      style: FolioTypography.body(color: _currentTextColor, fontSize: 14),
      decoration: InputDecoration(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        filled: true,
        fillColor: _currentTextColor.withValues(alpha: 0.05),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          borderSide:
              BorderSide(color: _currentTextColor.withValues(alpha: 0.14)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          borderSide:
              BorderSide(color: _currentTextColor.withValues(alpha: 0.35)),
        ),
      ),
      items: items,
      onChanged: onChanged,
    );
  }

  DropdownMenuItem<String> _buildLanguageItem(String code, String label) {
    return DropdownMenuItem(
      value: code,
      child: Text(label),
    );
  }
}


