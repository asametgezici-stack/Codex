import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/app_config_service.dart';

enum WebAdFormat { banner, card, sidebar, inline }

class WebNativeAdWidget extends StatelessWidget {
  final WebAdFormat format;
  final EdgeInsetsGeometry? margin;

  const WebNativeAdWidget({
    super.key,
    this.format = WebAdFormat.banner,
    this.margin,
  });

  const WebNativeAdWidget.banner({super.key, this.margin})
      : format = WebAdFormat.banner;

  const WebNativeAdWidget.card({super.key, this.margin})
      : format = WebAdFormat.card;

  const WebNativeAdWidget.sidebar({super.key, this.margin})
      : format = WebAdFormat.sidebar;

  const WebNativeAdWidget.inline({super.key, this.margin})
      : format = WebAdFormat.inline;

  Future<void> _launchUrl(String? url) async {
    if (url == null || url.trim().isEmpty) return;
    try {
      final uri = Uri.parse(url.trim());
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance.collection('app_config').doc('general').snapshots(),
      builder: (context, snapshot) {
        final data = snapshot.hasData && snapshot.data!.exists
            ? (snapshot.data!.data() as Map<String, dynamic>?) ?? {}
            : <String, dynamic>{};

        final bool adsEnabled = data['adsEnabled'] ?? AppConfig.adsEnabled;
        if (!adsEnabled) {
          return const SizedBox.shrink();
        }

        final String title = (data['adBannerTitle'] as String?)?.trim().isNotEmpty == true
            ? data['adBannerTitle']
            : (l10n.sponsorluIcerik);
        final String desc = (data['adBannerDescription'] as String?)?.trim().isNotEmpty == true
            ? data['adBannerDescription']
            : (l10n.sponsorluIcerikAciklama);
        final String? imgUrl = (data['adBannerImageUrl'] as String?)?.trim();
        final String? targetUrl = (data['adBannerTargetUrl'] as String?)?.trim();

        switch (format) {
          case WebAdFormat.card:
            return _buildCardAd(context, isDark, l10n, title, desc, imgUrl, targetUrl);
          case WebAdFormat.sidebar:
            return _buildSidebarAd(context, isDark, l10n, title, desc, imgUrl, targetUrl);
          case WebAdFormat.inline:
            return _buildInlineAd(context, isDark, l10n, title, desc, imgUrl, targetUrl);
          case WebAdFormat.banner:
            return _buildBannerAd(context, isDark, l10n, title, desc, imgUrl, targetUrl);
        }
      },
    );
  }

  // ─── 1. FEED BANNER AD ───
  Widget _buildBannerAd(
    BuildContext context,
    bool isDark,
    AppLocalizations l10n,
    String title,
    String desc,
    String? imgUrl,
    String? targetUrl,
  ) {
    return Container(
      width: double.infinity,
      margin: margin ?? const EdgeInsets.symmetric(vertical: 24, horizontal: 0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: isDark
              ? [const Color(0xFF1E1E2E), const Color(0xFF161522)]
              : [const Color(0xFFFFF9F0), const Color(0xFFF7F5F0)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: isDark ? Colors.orange.withValues(alpha: 0.25) : Colors.orange.withValues(alpha: 0.35),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: targetUrl != null && targetUrl.isNotEmpty ? () => _launchUrl(targetUrl) : null,
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Row(
              children: [
                if (imgUrl != null && imgUrl.isNotEmpty)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.network(
                      imgUrl,
                      width: 72,
                      height: 72,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => _defaultAdIcon(),
                    ),
                  )
                else
                  _defaultAdIcon(),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: Colors.orange.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: Colors.orange.withValues(alpha: 0.4), width: 0.8),
                            ),
                            child: Text(
                              l10n.sponsorlu,
                              style: GoogleFonts.outfit(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: Colors.orange,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.outfit(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                color: isDark ? Colors.white : Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        desc,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          color: isDark ? Colors.grey[400] : Colors.grey[700],
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
                if (targetUrl != null && targetUrl.isNotEmpty) ...[
                  const SizedBox(width: 16),
                  ElevatedButton.icon(
                    onPressed: () => _launchUrl(targetUrl),
                    icon: const Icon(Icons.open_in_new_rounded, size: 16),
                    label: Text(
                      l10n.inceleDetay,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ─── 2. FEED CARD AD (Discussions / Story Feeds) ───
  Widget _buildCardAd(
    BuildContext context,
    bool isDark,
    AppLocalizations l10n,
    String title,
    String desc,
    String? imgUrl,
    String? targetUrl,
  ) {
    return Container(
      margin: margin ?? const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: isDark ? const Color(0xFF1E1C2B) : Colors.white,
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.08),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: targetUrl != null && targetUrl.isNotEmpty ? () => _launchUrl(targetUrl) : null,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
                      decoration: BoxDecoration(
                        color: Colors.orange.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        l10n.sponsorlu,
                        style: GoogleFonts.outfit(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Icon(Icons.info_outline_rounded, size: 14, color: isDark ? Colors.grey[500] : Colors.grey[400]),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (imgUrl != null && imgUrl.isNotEmpty)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          imgUrl,
                          width: 52,
                          height: 52,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => _defaultAdIcon(size: 40),
                        ),
                      )
                    else
                      _defaultAdIcon(size: 40),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.outfit(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            desc,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              color: isDark ? Colors.grey[400] : Colors.grey[600],
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ─── 3. SIDEBAR COMPACT AD ───
  Widget _buildSidebarAd(
    BuildContext context,
    bool isDark,
    AppLocalizations l10n,
    String title,
    String desc,
    String? imgUrl,
    String? targetUrl,
  ) {
    return Container(
      margin: margin ?? const EdgeInsets.symmetric(vertical: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1B1A28) : const Color(0xFFF9F9FB),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.06),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  l10n.sponsorlu,
                  style: GoogleFonts.outfit(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
                  ),
                ),
              ),
              const Spacer(),
              const Icon(Icons.stars_rounded, size: 14, color: Colors.orange),
            ],
          ),
          const SizedBox(height: 10),
          if (imgUrl != null && imgUrl.isNotEmpty)
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                imgUrl,
                width: double.infinity,
                height: 100,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const SizedBox.shrink(),
              ),
            ),
          const SizedBox(height: 8),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.outfit(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            desc,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11,
              color: isDark ? Colors.grey[400] : Colors.grey[600],
            ),
          ),
          if (targetUrl != null && targetUrl.isNotEmpty) ...[
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => _launchUrl(targetUrl),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.orange,
                  side: const BorderSide(color: Colors.orange, width: 1),
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Text(
                  l10n.kesfet,
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ─── 4. INLINE STRIP AD ───
  Widget _buildInlineAd(
    BuildContext context,
    bool isDark,
    AppLocalizations l10n,
    String title,
    String desc,
    String? imgUrl,
    String? targetUrl,
  ) {
    return Container(
      margin: margin ?? const EdgeInsets.symmetric(vertical: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.black.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.06),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.orange.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              l10n.sponsorlu,
              style: GoogleFonts.outfit(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              "$title — $desc",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                color: isDark ? Colors.grey[300] : Colors.grey[700],
              ),
            ),
          ),
          if (targetUrl != null && targetUrl.isNotEmpty) ...[
            const SizedBox(width: 8),
            TextButton(
              onPressed: () => _launchUrl(targetUrl),
              style: TextButton.styleFrom(
                foregroundColor: Colors.orange,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              ),
              child: Text(
                l10n.inceleDetay,
                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _defaultAdIcon({double size = 48}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.orange.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(Icons.campaign_rounded, color: Colors.orange, size: size * 0.55),
    );
  }
}
