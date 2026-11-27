import 'dart:ui' as ui;
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

/// Safely try GoogleFonts.getFont; fall back to plain TextStyle for system fonts.
TextStyle _safeGoogleFont(
  String family, {
  double? fontSize,
  Color? color,
  FontWeight? fontWeight,
  double? height,
  FontStyle? fontStyle,
}) {
  try {
    return GoogleFonts.getFont(
      family,
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
      height: height,
      fontStyle: fontStyle,
    );
  } catch (_) {
    return TextStyle(
      fontFamily: family,
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
      height: height,
      fontStyle: fontStyle,
    );
  }
}

class QuoteStudioScreen extends StatefulWidget {
  final String quote;
  final String storyTitle;
  final String authorName;
  final String? coverUrl;

  const QuoteStudioScreen({
    super.key,
    required this.quote,
    required this.storyTitle,
    required this.authorName,
    this.coverUrl,
  });

  @override
  State<QuoteStudioScreen> createState() => _QuoteStudioScreenState();
}

class _QuoteStudioScreenState extends State<QuoteStudioScreen> {
  final GlobalKey _cardKey = GlobalKey();
  int _selectedTemplate = 0;
  int _selectedFont = 0;

  final List<String> _fonts = ['Merriweather', 'Outfit', 'Playfair Display', 'Lora', 'Raleway', 'Cormorant Garamond'];

  List<_QuoteTemplate> get _templates => [
    _QuoteTemplate('Minimalist', [Colors.white], Colors.black87, Colors.black54),
    _QuoteTemplate('Gece', [const Color(0xFF0D0D1A), const Color(0xFF1A1A2E)], Colors.white, Colors.white60),
    _QuoteTemplate('Mor Rüya', [const Color(0xFF667eea), const Color(0xFF764ba2)], Colors.white, Colors.white70),
    _QuoteTemplate('Gün Batımı', [const Color(0xFFf12711), const Color(0xFFf5af19)], Colors.white, Colors.white70),
    _QuoteTemplate('Okyanus', [const Color(0xFF4facfe), const Color(0xFF00f2fe)], Colors.white, Colors.white70),
    _QuoteTemplate('Orman', [const Color(0xFF43e97b), const Color(0xFF38f9d7)], const Color(0xFF1a3a2a), const Color(0xFF2a5a3a)),
    _QuoteTemplate('Vintage', [const Color(0xFFF8F5F0), const Color(0xFFE8E0D4)], const Color(0xFF3C2415), const Color(0xFF6B4C3B)),
    _QuoteTemplate('Neon', [const Color(0xFF0a0a0a)], Colors.cyanAccent, Colors.pinkAccent),
    _QuoteTemplate('Pembe', [const Color(0xFFf093fb), const Color(0xFFf5576c)], Colors.white, Colors.white70),
    _QuoteTemplate('Polaroid', [Colors.white], Colors.black87, Colors.grey),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final t = _templates[_selectedTemplate];

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0D0D1A) : Colors.grey.shade100,
      appBar: AppBar(
        title: Text(l10n.quoteCardTitle, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent, elevation: 0,
        actions: [
          TextButton.icon(
            onPressed: _share,
            icon: const Icon(Icons.share, size: 18),
            label: Text(l10n.quoteShare),
            style: TextButton.styleFrom(foregroundColor: Colors.orangeAccent),
          ),
        ],
      ),
      body: Column(children: [
        // Preview
        Expanded(child: Center(child: Padding(
          padding: const EdgeInsets.all(24),
          child: RepaintBoundary(
            key: _cardKey,
            child: AspectRatio(
              aspectRatio: 9 / 16,
              child: Container(
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  gradient: t.bgColors.length > 1
                      ? LinearGradient(colors: t.bgColors, begin: Alignment.topLeft, end: Alignment.bottomRight)
                      : null,
                  color: t.bgColors.length == 1 ? t.bgColors.first : null,
                  borderRadius: BorderRadius.circular(_selectedTemplate == 9 ? 4 : 20),
                  border: _selectedTemplate == 9 ? Border.all(color: Colors.grey.shade300, width: 8) : null,
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 20, offset: const Offset(0, 10))],
                ),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  // Quote marks
                  Text('"', style: TextStyle(fontSize: 48, color: t.textColor.withValues(alpha: 0.3), fontFamily: 'serif', height: 0.6)),
                  const SizedBox(height: 12),
                  // Quote text
                  Text(
                    widget.quote.length > 300 ? '${widget.quote.substring(0, 300)}...' : widget.quote,
                    textAlign: TextAlign.center,
                    style: _safeGoogleFont(_fonts[_selectedFont], color: t.textColor, fontSize: 18, fontWeight: FontWeight.w500, height: 1.6, fontStyle: FontStyle.italic),
                  ),
                  const SizedBox(height: 24),
                  // Divider
                  Container(width: 40, height: 2, color: t.subtitleColor.withValues(alpha: 0.4)),
                  const SizedBox(height: 16),
                  // Attribution
                  Text(widget.storyTitle, style: GoogleFonts.outfit(color: t.subtitleColor, fontSize: 14, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text(widget.authorName, style: GoogleFonts.outfit(color: t.subtitleColor.withValues(alpha: 0.7), fontSize: 12)),
                  const Spacer(),
                  // Branding
                  Opacity(opacity: 0.3, child: Text(l10n.appName, style: GoogleFonts.outfit(color: t.subtitleColor, fontSize: 11, letterSpacing: 2))),
                ]),
              ),
            ),
          ),
        ))),

        // Controls
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            // Template selector
            SizedBox(height: 60, child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _templates.length,
              itemBuilder: (ctx, i) {
                final tmpl = _templates[i];
                final isSelected = i == _selectedTemplate;
                return GestureDetector(
                  onTap: () => setState(() => _selectedTemplate = i),
                  child: Container(
                    width: 48, height: 48,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      gradient: tmpl.bgColors.length > 1 ? LinearGradient(colors: tmpl.bgColors) : null,
                      color: tmpl.bgColors.length == 1 ? tmpl.bgColors.first : null,
                      shape: BoxShape.circle,
                      border: Border.all(color: isSelected ? Colors.orangeAccent : Colors.grey.shade400, width: isSelected ? 3 : 1),
                    ),
                  ),
                );
              },
            )),
            const SizedBox(height: 12),
            // Font selector
            SizedBox(height: 40, child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _fonts.length,
              itemBuilder: (ctx, i) {
                final isSelected = i == _selectedFont;
                return GestureDetector(
                  onTap: () => setState(() => _selectedFont = i),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.orangeAccent : (isDark ? Colors.white12 : Colors.grey.shade200),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(_fonts[i], style: _safeGoogleFont(_fonts[i], fontSize: 13, fontWeight: FontWeight.w600, color: isSelected ? Colors.white : (isDark ? Colors.white70 : Colors.black54))),
                  ),
                );
              },
            )),
            SizedBox(height: MediaQuery.of(context).padding.bottom + 8),
          ]),
        ),
      ]),
    );
  }

  Future<void> _share() async {
      final l10n = AppLocalizations.of(context)!;
    try {
      final boundary = _cardKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (boundary == null) return;
      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) return;
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/codex_quote_${DateTime.now().millisecondsSinceEpoch}.png');
      await file.writeAsBytes(byteData.buffer.asUint8List());
      await Share.shareXFiles([XFile(file.path)], text: l10n.storyTitleAuthorName(widget.storyTitle, widget.authorName));
    } catch (e) { debugPrint('Share error: $e'); }
  }
}

class _QuoteTemplate {
  final String name;
  final List<Color> bgColors;
  final Color textColor;
  final Color subtitleColor;
  _QuoteTemplate(this.name, this.bgColors, this.textColor, this.subtitleColor);
}
