import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../services/edge_tts_service.dart';

class AppearanceSettingsSheet extends StatefulWidget {
  final Color bgColor;
  final Color textColor;
  final double fontSize;
  final String fontFamily;
  final List<String> fontOptions;
  final double warmthLevel;
  final EdgeTtsService ttsService;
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
  String? _currentVoice;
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
    _currentVoice = widget.ttsService.selectedVoice;
    _currentLanguage = widget.selectedTtsLanguage;
    _currentWarmth = widget.warmthLevel;
    _currentBgColor = widget.bgColor;
    _currentTextColor = widget.textColor;
    _currentFontFamily = widget.fontFamily;
    _currentFontSize = widget.fontSize;
  }

  static const List<Map<String, dynamic>> _aestheticThemes = [
    {
      'id': 'sakura',
      'name': '🌸 Sakura',
      'bg': Color(0xFFFFF0F5),
      'text': Color(0xFF4A2A32),
    },
    {
      'id': 'lavender',
      'name': '🪻 Lavanta',
      'bg': Color(0xFFF5F0FF),
      'text': Color(0xFF36284F),
    },
    {
      'id': 'mint',
      'name': '🍵 Nane',
      'bg': Color(0xFFF0F7F4),
      'text': Color(0xFF1D382B),
    },
    {
      'id': 'peach',
      'name': '🍑 Şeftali',
      'bg': Color(0xFFFFF5EE),
      'text': Color(0xFF4D3628),
    },
    {
      'id': 'berry',
      'name': '🌙 Mürdüm',
      'bg': Color(0xFF1E1424),
      'text': Color(0xFFEBDDF5),
    },
    {
      'id': 'sepia',
      'name': '📜 Sepya',
      'bg': Color(0xFFF4ECD8),
      'text': Color(0xFF5B4636),
    },
    {
      'id': 'paper',
      'name': '📄 Kağıt',
      'bg': Color(0xFFF8F5F2),
      'text': Color(0xFF2C2C2C),
    },
    {
      'id': 'light',
      'name': '☀️ Parlak',
      'bg': Color(0xFFFFFFFF),
      'text': Color(0xFF1A1A1A),
    },
    {
      'id': 'dark',
      'name': '🖤 Gece',
      'bg': Color(0xFF0F0F0F),
      'text': Color(0xFFE0E0E0),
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
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
      decoration: BoxDecoration(
          color: _currentBgColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withValues(alpha: 0.15),
                blurRadius: 20,
                offset: const Offset(0, -10))
          ]),
      child: SingleChildScrollView(
        controller: widget.scrollController,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                margin: const EdgeInsets.only(bottom: 20),
                width: 44,
                height: 5,
                decoration: BoxDecoration(
                    color: _currentTextColor.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(3)),
              ),
            ),
            Row(
              children: [
                Icon(Icons.palette_outlined, color: _currentTextColor, size: 24),
                const SizedBox(width: 10),
                Text(l10n.appearanceSettings,
                    style: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: _currentTextColor)),
              ],
            ),
            const SizedBox(height: 24),

            // Estetik Okuma Temaları
            _sectionLabel("Estetik Okuma Temaları & Pastel Modlar"),
            const SizedBox(height: 14),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _aestheticThemes.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 2.2,
              ),
              itemBuilder: (context, index) {
                final t = _aestheticThemes[index];
                return _themeBtn(t['id'] as String, t['name'] as String,
                    t['bg'] as Color, t['text'] as Color);
              },
            ),
            const SizedBox(height: 28),

            // Göz Dinlendirme / Sıcaklık Filtresi (Warmth Filter)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _sectionLabel("👁 Göz Dinlendirme (Mavi Işık Filtresi)"),
                Text(
                  _currentWarmth > 0
                      ? "%${(_currentWarmth * 250).toInt()}"
                      : "Kapalı",
                  style: GoogleFonts.outfit(
                      fontWeight: FontWeight.bold,
                      color: _currentWarmth > 0 ? Colors.amber[800] : _currentTextColor.withValues(alpha: 0.5)),
                ),
              ],
            ),
            Slider(
              value: _currentWarmth,
              min: 0.0,
              max: 0.40,
              activeColor: Colors.amber[700],
              inactiveColor: _currentTextColor.withValues(alpha: 0.1),
              onChanged: (val) {
                setState(() => _currentWarmth = val);
                widget.onWarmthChanged(val);
              },
            ),
            const SizedBox(height: 20),

            // Font Size Controls (Slider + A- / A+ buttons)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _sectionLabel(l10n.fontSize),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.orange.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    "${_currentFontSize.toInt()} px",
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Colors.orange[800],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                // A- Button (Decrease font size)
                IconButton(
                  onPressed: _currentFontSize > 14
                      ? () {
                          final newSize = (_currentFontSize - 1.0).clamp(14.0, 36.0);
                          setState(() => _currentFontSize = newSize);
                          widget.onFontSizeChanged(newSize);
                        }
                      : null,
                  icon: Icon(
                    Icons.text_decrease,
                    color: _currentFontSize > 14
                        ? Colors.orange
                        : _currentTextColor.withValues(alpha: 0.3),
                  ),
                  tooltip: l10n.kucult,
                ),
                // Slider
                Expanded(
                  child: Slider(
                    value: _currentFontSize,
                    min: 14,
                    max: 36,
                    activeColor: Colors.orange,
                    inactiveColor: Colors.orange.withValues(alpha: 0.15),
                    onChanged: (val) {
                      setState(() => _currentFontSize = val);
                      widget.onFontSizeChanged(val);
                    },
                  ),
                ),
                // A+ Button (Increase font size)
                IconButton(
                  onPressed: _currentFontSize < 36
                      ? () {
                          final newSize = (_currentFontSize + 1.0).clamp(14.0, 36.0);
                          setState(() => _currentFontSize = newSize);
                          widget.onFontSizeChanged(newSize);
                        }
                      : null,
                  icon: Icon(
                    Icons.text_increase,
                    color: _currentFontSize < 36
                        ? Colors.orange
                        : _currentTextColor.withValues(alpha: 0.3),
                  ),
                  tooltip: l10n.buyut,
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Font Family - Tüm Google Fonts seçenekleri
            _sectionLabel("Edebi & Estetik Yazı Tipleri"),
            const SizedBox(height: 12),
            SizedBox(
              height: 48,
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
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          color: isSel
                              ? Colors.orange
                              : _currentTextColor.withValues(alpha: 0.06),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                              color: isSel
                                  ? Colors.orange
                                  : _currentTextColor.withValues(alpha: 0.12)),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          family,
                          style: _safeGoogleFont(
                            family,
                            color: isSel ? Colors.white : _currentTextColor,
                            fontWeight: isSel
                                ? FontWeight.bold
                                : FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 28),
            Divider(color: _currentTextColor.withValues(alpha: 0.15)),
            const SizedBox(height: 20),

            // TTS Section
            Row(
              children: [
                Icon(Icons.headset_outlined, color: _currentTextColor, size: 22),
                const SizedBox(width: 8),
                Text(l10n.sesliOkumaTts, style: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: _currentTextColor)),
              ],
            ),
            const SizedBox(height: 20),

            _sectionLabel("Dil"),
            const SizedBox(height: 10),
            _buildDropdown(
              value: _currentLanguage,
              items: [
                _buildLanguageItem("tr-TR", "Türkçe (Ahmet/Emel)"),
              ],
              onChanged: (val) {
                if (val != null) {
                  setState(() => _currentLanguage = val);
                  widget.ttsService.setVoice(val == "tr-TR"
                      ? "tr-TR-AhmetNeural"
                      : "en-US-EmmaMultilingualNeural");
                  widget.onTtsLanguageChanged(val);
                  setState(() {
                    _currentVoice = widget.ttsService.selectedVoice;
                  });
                }
              },
            ),

            const SizedBox(height: 20),
            if (_currentLanguage == "tr-TR") ...[
              _sectionLabel("Ses"),
              const SizedBox(height: 10),
              _buildDropdown(
                value: widget.ttsService.selectedVoice,
                items: widget.ttsService.voices
                    .map((v) => DropdownMenuItem(
                          value: v["name"],
                          child: Text(v["label"] ?? v["name"]!),
                        ))
                    .toList(),
                onChanged: (val) {
                  if (val != null) {
                    widget.ttsService.setVoice(val);
                    setState(() {
                      _currentVoice = val;
                    });
                  }
                },
              ),
              const SizedBox(height: 20),
            ],

            _sectionLabel("Okuma Hızı"),
            Slider(
              value: _currentSpeechRate,
              min: 0.1,
              max: 1.0,
              label: _currentSpeechRate.toStringAsFixed(2),
              activeColor: Colors.orange,
              inactiveColor: Colors.orange.withValues(alpha: 0.1),
              onChanged: (val) {
                setState(() => _currentSpeechRate = val);
                widget.ttsService.setSpeechRate(val);
              },
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _sectionLabel(String t) => Text(t,
      style: GoogleFonts.outfit(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: _currentTextColor.withValues(alpha: 0.65)));

  Widget _themeBtn(String themeId, String name, Color bg, Color text) {
    bool isSelected = _currentBgColor.toARGB32() == bg.toARGB32();
    return InkWell(
      onTap: () {
        setState(() {
          _currentBgColor = bg;
          _currentTextColor = text;
        });
        widget.onThemeChanged(themeId, bg, text);
      },
      borderRadius: BorderRadius.circular(14),
      child: Container(
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
              color: isSelected ? Colors.orange : _currentTextColor.withValues(alpha: 0.15),
              width: isSelected ? 2.5 : 1),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                      color: Colors.orange.withValues(alpha: 0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 2))
                ]
              : [
                  BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 4,
                      offset: const Offset(0, 2))
                ],
        ),
        alignment: Alignment.center,
        child: Text(name,
            style: GoogleFonts.outfit(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                color: text)),
      ),
    );
  }

  Widget _buildDropdown(
      {required String value,
      required List<DropdownMenuItem<String>> items,
      required Function(String?) onChanged}) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      dropdownColor: _currentBgColor,
      style: TextStyle(color: _currentTextColor, fontFamily: 'Outfit'),
      decoration: InputDecoration(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        filled: true,
        fillColor: _currentTextColor.withValues(alpha: 0.04),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none),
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


