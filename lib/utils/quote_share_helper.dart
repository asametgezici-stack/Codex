import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class QuoteShareHelper {
  static String _toTitleCase(String text) {
    if (text.isEmpty) return "";
    return text.split(' ').map((word) {
      if (word.isEmpty) return "";
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    }).join(' ');
  }


  static Future<void> captureAndShare(GlobalKey key, BuildContext context,
      {String? shareText}) async {
    try {
      final l10n = AppLocalizations.of(context)!;
      RenderRepaintBoundary? boundary =
          key.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (boundary == null) return;

      ui.Image image = await boundary.toImage(pixelRatio: 4.0);
      var byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      var pngBytes = byteData!.buffer.asUint8List();

      final directory = await getTemporaryDirectory();
      final imagePath = await File(
              '${directory.path}/codex_quote_${DateTime.now().millisecondsSinceEpoch}.png')
          .create();
      await imagePath.writeAsBytes(pngBytes);

      await Share.shareXFiles(
        [XFile(imagePath.path)],
        text: shareText ?? l10n.defaultShareText,
      );
    } catch (e) {
      debugPrint("Paylaşım hatası: $e");
    }
  }

  static Widget buildQuoteForeground({
    required String quote,
    required String authorName,
    required String storyTitle,
    required bool isDarkTheme,
  }) {
    final Color mainColor = isDarkTheme ? Colors.white : Colors.black87;
    final Color accentColor =
        isDarkTheme ? Colors.orangeAccent : const Color(0xFFC67C4E);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 50),
      child: Column(
        children: [
          Icon(
            Icons.format_quote_rounded,
            color: accentColor.withOpacity(0.8),
            size: 60,
          ),
          const SizedBox(height: 20),
          Expanded(
            child: Center(
              child: AutoSizeText(
                "“$quote”",
                textAlign: TextAlign.center,
                style: GoogleFonts.playfairDisplay(
                  color: mainColor.withOpacity(0.95),
                  fontSize: 26,
                  fontWeight: FontWeight.w600,
                  fontStyle: FontStyle.italic,
                  height: 1.5,
                ),
                minFontSize: 12,
                maxLines: 12,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(height: 30),
          Column(
            children: [
              Container(
                width: 40,
                height: 2,
                decoration: BoxDecoration(
                  color: accentColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                storyTitle.toUpperCase(),
                textAlign: TextAlign.center,
                style: GoogleFonts.montserrat(
                  color: accentColor,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _toTitleCase(authorName),
                style: GoogleFonts.lato(
                  color: mainColor.withOpacity(0.7),
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 40),
              Image.asset(
                'assets/images/logo1.png',
                height: 60,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) =>
                    Icon(Icons.auto_stories, color: accentColor, size: 40),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
