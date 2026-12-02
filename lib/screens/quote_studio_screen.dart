import 'dart:ui' as ui;
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_buttons.dart';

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
    _QuoteTemplate('Editoryal', [const Color(0xFFFAF7F0)], const Color(0xFF181816), const Color(0xFF6B6A64)),
    _QuoteTemplate('Obsidyen', [const Color(0xFF0D0F14), const Color(0xFF1C2029)], const Color(0xFFF5F5F0), const Color(0xFFA0A4AD)),
    _QuoteTemplate('Bordo Folio', [const Color(0xFF2B1018), const Color(0xFF561D2C)], const Color(0xFFFDF7F0), const Color(0xFFE0B4A4)),
    _QuoteTemplate('Gün Batımı', [const Color(0xFFC23B1F), const Color(0xFFE6833A)], Colors.white, const Color(0xFFFFE4CE)),
    _QuoteTemplate('Petrol', [const Color(0xFF0E3D4F), const Color(0xFF17667A)], const Color(0xFFF2F8FA), const Color(0xFF9AD0DC)),
    _QuoteTemplate('Orman', [const Color(0xFF153226), const Color(0xFF265440)], const Color(0xFFF1F7F3), const Color(0xFFA9D3BE)),
    _QuoteTemplate('Parşömen', [const Color(0xFFF8F4EA), const Color(0xFFEAE1CD)], const Color(0xFF3A2416), const Color(0xFF70503C)),
    _QuoteTemplate('Gece Kadife', [const Color(0xFF161326), const Color(0xFF2B234A)], const Color(0xFFF4EFE6), const Color(0xFFD9B26F)),
    _QuoteTemplate('Gül Kurusu', [const Color(0xFF421C2D), const Color(0xFF7B3854)], const Color(0xFFFFF5F8), const Color(0xFFF2C2D4)),
    _QuoteTemplate('Polaroid', [Colors.white], const Color(0xFF1A1A1A), const Color(0xFF6D6D6D)),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final folio = context.folio;
    final t = _templates[_selectedTemplate];

    return Scaffold(
      backgroundColor: folio.bgCanvas,
      appBar: AppBar(
        backgroundColor: folio.bgCanvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leadingWidth: 58,
        leading: Center(
          child: Padding(
            padding: const EdgeInsets.only(left: 10),
            child: FolioIconButton(
              icon: Icons.arrow_back_rounded,
              onPressed: () => Navigator.of(context).maybePop(),
              size: 38,
              backgroundColor: folio.surfaceCard,
              iconColor: folio.inkPrimary,
            ),
          ),
        ),
        title: Text(
          l10n.quoteCardTitle,
          style: FolioTypography.display(
              fontSize: 18, color: folio.inkPrimary),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FolioTactileButton(
              label: l10n.quoteShare,
              leadingIcon: Icons.share_rounded,
              variant: FolioButtonVariant.primaryCoral,
              height: 40,
              onPressed: _share,
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
              height: FolioMetrics.hairline, color: folio.borderSubtle),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: RepaintBoundary(
                  key: _cardKey,
                  child: AspectRatio(
                    aspectRatio: 9 / 16,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: t.bgColors.length > 1
                            ? LinearGradient(
                                colors: t.bgColors,
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight)
                            : null,
                        color: t.bgColors.length == 1 ? t.bgColors.first : null,
                        borderRadius: BorderRadius.circular(
                            _selectedTemplate == 9 ? 10 : FolioMetrics.outerRadius),
                        border: _selectedTemplate == 9
                            ? Border.all(color: Colors.grey.shade300, width: 8)
                            : Border.all(
                                color: folio.borderSubtle,
                                width: FolioMetrics.hairline),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.18),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: t.subtitleColor.withValues(alpha: 0.2),
                                    width: 1,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(26, 26, 26, 22),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: t.subtitleColor
                                            .withValues(alpha: 0.14),
                                        borderRadius: BorderRadius.circular(
                                            FolioMetrics.innerRadius),
                                        border: Border.all(
                                          color: t.subtitleColor
                                              .withValues(alpha: 0.3),
                                          width: 0.8,
                                        ),
                                      ),
                                      child: Text(
                                        l10n.quoteCardTitle.toUpperCase(),
                                        style: FolioTypography.mono(
                                          color: t.textColor,
                                          fontSize: 9.5,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 1.1,
                                        ),
                                      ),
                                    ),
                                    Icon(
                                      Icons.format_quote_rounded,
                                      size: 26,
                                      color: t.textColor.withValues(alpha: 0.65),
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                Text(
                                  widget.quote.length > 300
                                      ? '“${widget.quote.substring(0, 300)}...”'
                                      : '“${widget.quote}”',
                                  textAlign: TextAlign.center,
                                  style: _safeGoogleFont(
                                    _fonts[_selectedFont],
                                    color: t.textColor,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                    height: 1.58,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                                const SizedBox(height: 22),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 24,
                                      height: 1.5,
                                      color: t.subtitleColor
                                          .withValues(alpha: 0.45),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      width: 5,
                                      height: 5,
                                      decoration: BoxDecoration(
                                        color: t.subtitleColor,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      width: 24,
                                      height: 1.5,
                                      color: t.subtitleColor
                                          .withValues(alpha: 0.45),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 14),
                                Text(
                                  widget.storyTitle.toUpperCase(),
                                  textAlign: TextAlign.center,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.montserrat(
                                    color: t.textColor,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1.5,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '— ${widget.authorName}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.outfit(
                                    color:
                                        t.subtitleColor.withValues(alpha: 0.85),
                                    fontSize: 12,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                                const Spacer(),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: t.textColor.withValues(alpha: 0.08),
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(
                                      color: t.subtitleColor
                                          .withValues(alpha: 0.35),
                                      width: 0.9,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Image.asset(
                                        'assets/images/logo.png',
                                        width: 18,
                                        height: 18,
                                        fit: BoxFit.contain,
                                        errorBuilder: (_, __, ___) => Icon(
                                          Icons.auto_stories_rounded,
                                          size: 16,
                                          color: t.textColor,
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        'CODEX',
                                        style: GoogleFonts.montserrat(
                                          color: t.textColor,
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w900,
                                          letterSpacing: 2.8,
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
                    ),
                  ),
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: folio.surfaceCard,
              borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(FolioMetrics.outerRadius)),
              border: Border(
                top: BorderSide(
                    color: folio.borderSubtle, width: FolioMetrics.hairline),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 56,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: _templates.length,
                    itemBuilder: (ctx, i) {
                      final tmpl = _templates[i];
                      final isSelected = i == _selectedTemplate;
                      return GestureDetector(
                        onTap: () {
                          HapticFeedback.selectionClick();
                          setState(() => _selectedTemplate = i);
                        },
                        child: Container(
                          width: 46,
                          height: 46,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            gradient: tmpl.bgColors.length > 1
                                ? LinearGradient(colors: tmpl.bgColors)
                                : null,
                            color: tmpl.bgColors.length == 1
                                ? tmpl.bgColors.first
                                : null,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isSelected
                                  ? folio.signalCoral
                                  : folio.borderSubtle,
                              width: isSelected ? 2.5 : FolioMetrics.hairline,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 40,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: _fonts.length,
                    itemBuilder: (ctx, i) {
                      final isSelected = i == _selectedFont;
                      return GestureDetector(
                        onTap: () {
                          HapticFeedback.selectionClick();
                          setState(() => _selectedFont = i);
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? folio.contrastBlock
                                : folio.bgCanvas,
                            borderRadius: BorderRadius.circular(
                                FolioMetrics.capsuleRadius),
                            border: Border.all(
                              color: isSelected
                                  ? folio.contrastBlock
                                  : folio.borderSubtle,
                              width: FolioMetrics.hairline,
                            ),
                          ),
                          child: Text(
                            _fonts[i],
                            style: _safeGoogleFont(
                              _fonts[i],
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: isSelected
                                  ? folio.contrastInk
                                  : folio.inkSecondary,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).padding.bottom + 6),
              ],
            ),
          ),
        ],
      ),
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
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path)],
          text: l10n.storyTitleAuthorName(widget.storyTitle, widget.authorName),
        ),
      );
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
