import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class LegalDisclosureScreen extends StatelessWidget {
  const LegalDisclosureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0A0E21) : const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: Text(
          l10n.legalDisclosureTitle,
          style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with warning
              _buildHeaderCard(context, l10n, isDark),
              const SizedBox(height: 24),

              // Table of Contents
              _buildTableOfContents(context, l10n, isDark),
              const SizedBox(height: 32),

              // 1. Para Kazanma Mekanizması
              _buildSection(
                context: context,
                isDark: isDark,
                icon: Icons.monetization_on,
                iconColor: Colors.green,
                title: l10n.legalEarningMechTitle,
                content: l10n.legalEarningMechContent,
              ),

              // 2. Hediye ve Bahşiş Sistemi
              _buildSection(
                context: context,
                isDark: isDark,
                icon: Icons.card_giftcard,
                iconColor: Colors.pink,
                title: l10n.legalGiftSystemTitle,
                content: l10n.legalGiftSystemContent,
              ),

              // 3. Kilitli İçerik Politikası
              _buildSection(
                context: context,
                isDark: isDark,
                icon: Icons.lock,
                iconColor: Colors.orange,
                title: l10n.legalLockedContentTitle,
                content: l10n.legalLockedContentContent,
              ),

              // 4. Abonelik ve Coin Sistemi
              _buildSection(
                context: context,
                isDark: isDark,
                icon: Icons.stars,
                iconColor: Colors.amber,
                title: l10n.legalSubscriptionTitle,
                content: l10n.legalSubscriptionContent,
              ),

              // 5. Platform Komisyonu
              _buildSection(
                context: context,
                isDark: isDark,
                icon: Icons.percent,
                iconColor: Colors.blue,
                title: l10n.legalCommissionTitle,
                content: l10n.legalCommissionContent,
              ),

              // 6. Sorumluluk Reddi
              _buildSection(
                context: context,
                isDark: isDark,
                icon: Icons.gavel,
                iconColor: Colors.red,
                title: l10n.legalDisclaimerTitle,
                content: l10n.legalDisclaimerContent,
              ),

              // 7. Vergi Sorumluluğu
              _buildSection(
                context: context,
                isDark: isDark,
                icon: Icons.account_balance,
                iconColor: Colors.orange,
                title: l10n.legalTaxTitle,
                content: l10n.legalTaxContent,
              ),

              // 8. İade Politikası
              _buildSection(
                context: context,
                isDark: isDark,
                icon: Icons.refresh,
                iconColor: Colors.teal,
                title: l10n.legalRefundTitle,
                content: l10n.legalRefundContent,
              ),

              // 9. Kullanıcı Hakları
              _buildSection(
                context: context,
                isDark: isDark,
                icon: Icons.shield,
                iconColor: Colors.indigo,
                title: l10n.legalUserRightsTitle,
                content: l10n.legalUserRightsContent,
              ),

              // Footer
              const SizedBox(height: 32),
              _buildFooter(context, l10n, isDark),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderCard(BuildContext context, AppLocalizations l10n, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [const Color(0xFF1E3A8A), const Color(0xFF3B82F6)]
              : [const Color(0xFF3B82F6), const Color(0xFF60A5FA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withValues(alpha: 0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.info_outline, color: Colors.white, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Text(l10n.onemliBilgilendirme, style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            l10n.legalHeaderWarning,
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontSize: 14,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableOfContents(BuildContext context, AppLocalizations l10n, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    final items = [
      {'icon': Icons.monetization_on, 'title': l10n.legalEarningMechTitle, 'color': Colors.green},
      {'icon': Icons.card_giftcard, 'title': l10n.legalGiftSystemTitle, 'color': Colors.pink},
      {'icon': Icons.lock, 'title': l10n.legalLockedContentTitle, 'color': Colors.orange},
      {'icon': Icons.stars, 'title': l10n.legalSubscriptionTitle, 'color': Colors.amber},
      {'icon': Icons.percent, 'title': l10n.legalCommissionTitle, 'color': Colors.blue},
      {'icon': Icons.gavel, 'title': l10n.legalDisclaimerTitle, 'color': Colors.red},
      {'icon': Icons.account_balance, 'title': l10n.legalTaxTitle, 'color': Colors.orange},
      {'icon': Icons.refresh, 'title': l10n.legalRefundTitle, 'color': Colors.teal},
      {'icon': Icons.shield, 'title': l10n.legalUserRightsTitle, 'color': Colors.indigo},
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '📑 ${l10n.legalTableOfContents}',
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          ...items.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: (item['color'] as Color).withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      item['icon'] as IconData,
                      size: 18,
                      color: item['color'] as Color,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      '${index + 1}. ${item['title']}',
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildSection({
    required BuildContext context,
    required bool isDark,
    required IconData icon,
    required Color iconColor,
    required String title,
    required String content,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: iconColor.withValues(alpha: 0.2),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: iconColor.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: iconColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            content,
            style: GoogleFonts.outfit(
              fontSize: 14,
              height: 1.7,
              color: isDark ? Colors.grey[300] : Colors.grey[800],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context, AppLocalizations l10n, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[900] : Colors.grey[200],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          const Icon(Icons.verified_user, size: 40, color: Colors.blue),
          const SizedBox(height: 12),
          Text(
            l10n.legalFooterText,
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              fontSize: 13,
              color: isDark ? Colors.grey[400] : Colors.grey[700],
              height: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.legalLastUpdated,
            style: GoogleFonts.outfit(
              fontSize: 11,
              color: isDark ? Colors.grey[500] : Colors.grey[600],
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }
}
