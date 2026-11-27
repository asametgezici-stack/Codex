import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../../services/ad_helper.dart';
import '../Banner_Ad_Widget.dart';

class MatchAdCard extends StatelessWidget {
  const MatchAdCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Card(
      elevation: 8,
      margin: EdgeInsets.all(0),
      // Mimic UserCardWidget shape
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      // Clip to ensure gradient/images don't bleed
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // 1. Background Gradient (Premium look)
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF2E3192), // Deep Purple/Blue
                  Color(0xFF1BFFFF), // Cyan Accent
                ],
              ),
            ),
          ),

          // 2. Abstract Pattern / Noise Overlay (Optional for texture)
          Container(
             decoration: BoxDecoration(
               color: Colors.black.withOpacity(0.2),
               backgroundBlendMode: BlendMode.overlay,
             ),
          ),

          // 3. Ad Content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  l10n.sponsoredAd,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    color: Colors.white.withOpacity(0.05),
                    child: BannerAdWidget(
                      adUnitId: AdHelper.munakasaFeedBannerId,
                      size: AdSize.mediumRectangle,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  l10n.removeAdsDescription,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          // 4. "Ad" Label Top Right
          Positioned(
            top: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.4),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                "AD",
                style: GoogleFonts.outfit(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
