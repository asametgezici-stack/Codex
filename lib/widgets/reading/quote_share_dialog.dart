import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'dart:ui' as ui;
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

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
        colors: [Color(0xFF3E1E68), Color(0xFFFF52E5)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      textColor: Colors.white,
      accentColor: const Color(0xFFFFD700),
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
        await Share.shareXFiles(
          [XFile(imagePath.path)],
          text: '${l10n.defaultShareText}\n\n"${widget.storyTitle}" by ${widget.authorName}',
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
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Close button
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.white, size: 30),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          
          // Carousel
          SizedBox(
            height: 500,
            child: PageView.builder(
              controller: _pageController,
              itemCount: _themes.length,
              onPageChanged: (index) => setState(() => _currentIndex = index),
              itemBuilder: (context, index) {
                final theme = _themes[index];
                final scale = _currentIndex == index ? 1.0 : 0.9;
                
                return TweenAnimationBuilder(
                  tween: Tween(begin: scale, end: scale),
                  duration: const Duration(milliseconds: 300),
                  builder: (context, double value, child) {
                    return Transform.scale(
                      scale: value,
                      child: child,
                    );
                  },
                  child: RepaintBoundary(
                    key: _globalKeys[index],
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        gradient: theme.background,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 15,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Stack(
                        children: [
                          // Background Pattern (Optional opacity overlay)
                          if (theme.name == "Paper")
                            Opacity(
                              opacity: 0.05,
                              child: Image.asset(
                                "assets/images/logo1.png", // Texture replacement
                                width: double.infinity,
                                height: double.infinity,
                                repeat: ImageRepeat.repeat,
                                errorBuilder: (_,__,___) => const SizedBox(),
                              ),
                            ),

                          Padding(
                            padding: const EdgeInsets.all(32.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.format_quote_rounded,
                                  color: theme.accentColor.withOpacity(0.8),
                                  size: 48,
                                ),
                                const SizedBox(height: 24),
                                Expanded(
                                  child: Center(
                                    child: AutoSizeText(
                                      widget.quote,
                                      style: theme.fontFamily(
                                        color: theme.textColor,
                                        fontSize: 22,
                                        fontWeight: FontWeight.w600,
                                        height: 1.5,
                                      ),
                                      textAlign: TextAlign.center,
                                      minFontSize: 14,
                                      maxLines: 10,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 32),
                                Container(
                                  width: 40,
                                  height: 2,
                                  color: theme.accentColor,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  widget.storyTitle.toUpperCase(),
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.montserrat(
                                    color: theme.textColor,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 2,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  "by ${widget.authorName}",
                                  style: GoogleFonts.lato(
                                    color: theme.textColor.withOpacity(0.8),
                                    fontSize: 14,
                                    fontStyle: FontStyle.italic,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 24),
                                // Logo area
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      'assets/images/logo1.png',
                                      width: 30,
                                      height: 30,
                                      fit: BoxFit.contain,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "CODEX",
                                      style: GoogleFonts.montserrat(
                                        color: theme.accentColor,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: 4,
                                      ),
                                    ),
                                  ],
                                )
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
          
          const SizedBox(height: 30),
          
          // Indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_themes.length, (index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _currentIndex == index
                      ? Colors.white
                      : Colors.white.withOpacity(0.4),
                ),
              );
            }),
          ),
          
          const SizedBox(height: 24),
          
          // Share Button
          SizedBox(
            width: 200,
            height: 50,
            child: ElevatedButton.icon(
              onPressed: _isSharing ? null : _shareQuote,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 5,
              ),
              icon: _isSharing 
                  ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(Icons.share_rounded),
              label: Text(
                _isSharing ? "Preparing..." : AppLocalizations.of(context)?.share ?? "Share",
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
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
