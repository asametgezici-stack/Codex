import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'dart:ui' as ui;
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../mobile/folio_buttons.dart';

class QuoteShareDialog extends StatefulWidget {
  final String quote;
  final String storyTitle;
  final String authorName;

  const QuoteShareDialog({
    super.key,
    required this.quote,
    required this.storyTitle,
    required this.authorName,
  });

  @override
  State<QuoteShareDialog> createState() => _QuoteShareDialogState();
}

class _QuoteShareDialogState extends State<QuoteShareDialog> {
  final PageController _pageController = PageController(viewportFraction: 0.85);
  int _currentIndex = 0;
  bool _isSharing = false;
  final List<GlobalKey> _globalKeys = List.generate(5, (index) => GlobalKey());

  final List<_ThemeConfig> _themes = [
    _ThemeConfig(
      name: "Midnight",
      background: const LinearGradient(
        colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ),
      textColor: Colors.white,
      accentColor: Colors.cyanAccent,
      fontFamily: GoogleFonts.playfairDisplay,
    ),
    _ThemeConfig(
      name: "Sunny",
      background: const LinearGradient(
        colors: [Color(0xFFFF512F), Color(0xFFDD2476)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      textColor: Colors.white,
      accentColor: Colors.amberAccent,
      fontFamily: GoogleFonts.montserrat,
    ),
    _ThemeConfig(
      name: "Forest",
      background: const LinearGradient(
        colors: [Color(0xFF134E5E), Color(0xFF71B280)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ),
      textColor: Colors.white,
      accentColor: const Color(0xFFC0FFA8),
      fontFamily: GoogleFonts.lato,
    ),
    _ThemeConfig(
      name: "Royal",
      background: const LinearGradient(
        colors: [Color(0xFF1A1426), Color(0xFF311F4B)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      textColor: const Color(0xFFF7F2E8),
      accentColor: const Color(0xFFE6B85C),
      fontFamily: GoogleFonts.cinzel,
    ),
    _ThemeConfig(
      name: "Paper",
      background: const LinearGradient(
        colors: [Color(0xFFFDFBF7), Color(0xFFF3EFE0)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ),
      textColor: const Color(0xFF2C2C2C),
      accentColor: const Color(0xFF8B4513),
      fontFamily: GoogleFonts.specialElite,
      isDark: false,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _shareQuote() async {
    setState(() => _isSharing = true);
    try {
      final key = _globalKeys[_currentIndex];
      RenderRepaintBoundary? boundary =
          key.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      
      if (boundary == null) {
        // Wait a frame and try again if not yet rendered
        await Future.delayed(const Duration(milliseconds: 100));
        boundary = key.currentContext?.findRenderObject() as RenderRepaintBoundary?;
        if (boundary == null) return;
      }

      ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      var byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      var pngBytes = byteData!.buffer.asUint8List();

      final directory = await getTemporaryDirectory();
      final imagePath = await File(
              '${directory.path}/codex_quote_${DateTime.now().millisecondsSinceEpoch}.png')
          .create();
      await imagePath.writeAsBytes(pngBytes);

      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        await SharePlus.instance.share(
          ShareParams(
            files: [XFile(imagePath.path)],
            text: '${l10n.defaultShareText}\n\n"${widget.storyTitle}" by ${widget.authorName}',
          ),
        );
      }
    } catch (e) {
      debugPrint("Share error: $e");
    } finally {
      if (mounted) setState(() => _isSharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Top editorial bar
          Row(
            children: [
              FolioMonoBadge(
                label: folioUpper(
                  context,
                  '${AppLocalizations.of(context)!.quoteCardTitle} · ${_themes[_currentIndex].name}',
                ),
                backgroundColor: t.contrastBlock,
                textColor: t.contrastInk,
                borderColor: t.borderSubtle,
              ),
              const Spacer(),
              FolioIconButton(
                icon: Icons.close_rounded,
                size: 40,
                backgroundColor: t.surfaceCard,
                borderColor: t.borderSubtle,
                iconColor: t.inkPrimary,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Carousel
          SizedBox(
            height: 480,
            child: PageView.builder(
              controller: _pageController,
              itemCount: _themes.length,
              onPageChanged: (index) => setState(() => _currentIndex = index),
              itemBuilder: (context, index) {
                final theme = _themes[index];
                final scale = _currentIndex == index ? 1.0 : 0.92;

                return TweenAnimationBuilder(
                  tween: Tween(begin: scale, end: scale),
                  duration: const Duration(milliseconds: 260),
                  builder: (context, double value, child) {
                    return Transform.scale(
                      scale: value,
                      child: child,
                    );
                  },
                  child: RepaintBoundary(
                    key: _globalKeys[index],
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 6),
                      decoration: BoxDecoration(
                        gradient: theme.background,
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.outerRadius),
                        border: Border.all(
                          color: theme.isDark
                              ? Colors.white.withValues(alpha: 0.16)
                              : const Color(0xFFD6CEC0),
                          width: 1.2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.18),
                            blurRadius: 18,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Stack(
                        children: [
                          if (theme.name == "Paper")
                            Opacity(
                              opacity: 0.04,
                              child: Image.asset(
                                "assets/images/logo.png",
                                width: double.infinity,
                                height: double.infinity,
                                repeat: ImageRepeat.repeat,
                                errorBuilder: (_, __, ___) => const SizedBox(),
                              ),
                            ),
                          Positioned.fill(
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: theme.accentColor
                                        .withValues(alpha: 0.24),
                                    width: 1,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(28, 28, 28, 24),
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
                                        color: theme.accentColor
                                            .withValues(alpha: 0.16),
                                        borderRadius: BorderRadius.circular(
                                            FolioMetrics.innerRadius),
                                        border: Border.all(
                                          color: theme.accentColor
                                              .withValues(alpha: 0.35),
                                          width: 0.8,
                                        ),
                                      ),
                                      child: Text(
                                        folioUpper(
                                          context,
                                          AppLocalizations.of(context)!
                                              .quoteCardTitle,
                                        ),
                                        style: FolioTypography.mono(
                                          color: theme.accentColor,
                                          fontSize: 9.5,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 1.1,
                                        ),
                                      ),
                                    ),
                                    Icon(
                                      Icons.format_quote_rounded,
                                      color: theme.accentColor
                                          .withValues(alpha: 0.85),
                                      size: 28,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                Expanded(
                                  child: Center(
                                    child: AutoSizeText(
                                      '“${widget.quote}”',
                                      style: theme.fontFamily(
                                        color: theme.textColor,
                                        fontSize: 21,
                                        fontWeight: FontWeight.w600,
                                        height: 1.5,
                                      ),
                                      textAlign: TextAlign.center,
                                      minFontSize: 13,
                                      maxLines: 10,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 18),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 22,
                                      height: 1.5,
                                      color: theme.accentColor
                                          .withValues(alpha: 0.6),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      width: 5,
                                      height: 5,
                                      decoration: BoxDecoration(
                                        color: theme.accentColor,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      width: 22,
                                      height: 1.5,
                                      color: theme.accentColor
                                          .withValues(alpha: 0.6),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  widget.storyTitle.toUpperCase(),
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.montserrat(
                                    color: theme.textColor,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1.6,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "— ${widget.authorName}",
                                  style: GoogleFonts.lato(
                                    color:
                                        theme.textColor.withValues(alpha: 0.82),
                                    fontSize: 13,
                                    fontStyle: FontStyle.italic,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 18),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: theme.isDark
                                        ? Colors.white.withValues(alpha: 0.12)
                                        : Colors.black.withValues(alpha: 0.06),
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(
                                      color: theme.accentColor
                                          .withValues(alpha: 0.4),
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
                                          color: theme.accentColor,
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        "CODEX",
                                        style: GoogleFonts.montserrat(
                                          color: theme.textColor,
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
                );
              },
            ),
          ),

          const SizedBox(height: 20),

          // Kinetic Indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_themes.length, (index) {
              final active = _currentIndex == index;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: active ? 22 : 7,
                height: 6,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: active
                      ? t.signalCoral
                      : Colors.white.withValues(alpha: 0.35),
                ),
              );
            }),
          ),

          const SizedBox(height: 20),

          // Share Button
          FolioTactileButton(
            label: _isSharing
                ? (AppLocalizations.of(context)?.preparingEllipsis ?? "Preparing...")
                : (AppLocalizations.of(context)?.share ?? "Share"),
            leadingIcon: Icons.share_rounded,
            variant: FolioButtonVariant.primaryCoral,
            phase: _isSharing ? FolioButtonPhase.loading : FolioButtonPhase.idle,
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 30),
            borderRadius: FolioMetrics.capsuleRadius,
            onPressed: _isSharing ? null : _shareQuote,
          ),
        ],
      ),
    );
  }
}

class _ThemeConfig {
  final String name;
  final Gradient background;
  final Color textColor;
  final Color accentColor;
  final Function({Color? color, double? fontSize, FontWeight? fontWeight, double? height}) fontFamily;
  final bool isDark;

  _ThemeConfig({
    required this.name,
    required this.background,
    required this.textColor,
    required this.accentColor,
    required this.fontFamily,
    this.isDark = true,
  });
}
