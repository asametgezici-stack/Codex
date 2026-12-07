import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../theme/mobile_folio_theme.dart';
import '../utils/codex_links.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';

class LegalDisclosureScreen extends StatelessWidget {
  const LegalDisclosureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 62,
        leadingWidth: 64,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Center(
            child: FolioIconButton(
              icon: Icons.arrow_back_rounded,
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        title: Row(
          children: [
            Flexible(
              child: FolioMonoBadge(
                label: folioUpper(context, l10n.legalDisclosureTitle),
                fontSize: 12,
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 5,
                ),
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderCard(context, l10n),
            const SizedBox(height: 16),
            _buildTableOfContents(context, l10n),
            const SizedBox(height: 20),

            _buildSection(
              context: context,
              index: "01",
              icon: Icons.monetization_on_rounded,
              iconColor: t.statusSuccess,
              title: l10n.legalEarningMechTitle,
              content: l10n.legalEarningMechContent,
            ),
            _buildSection(
              context: context,
              index: "02",
              icon: Icons.card_giftcard_rounded,
              iconColor: t.signalCoral,
              title: l10n.legalGiftSystemTitle,
              content: l10n.legalGiftSystemContent,
            ),
            _buildSection(
              context: context,
              index: "03",
              icon: Icons.lock_rounded,
              iconColor: t.signalCoral,
              title: l10n.legalLockedContentTitle,
              content: l10n.legalLockedContentContent,
            ),
            _buildSection(
              context: context,
              index: "04",
              icon: Icons.stars_rounded,
              iconColor: t.statusWarning,
              title: l10n.legalSubscriptionTitle,
              content: l10n.legalSubscriptionContent,
            ),
            _buildSection(
              context: context,
              index: "05",
              icon: Icons.percent_rounded,
              iconColor: t.petrolTeal,
              title: l10n.legalCommissionTitle,
              content: l10n.legalCommissionContent,
            ),
            _buildSection(
              context: context,
              index: "06",
              icon: Icons.gavel_rounded,
              iconColor: t.statusDanger,
              title: l10n.legalDisclaimerTitle,
              content: l10n.legalDisclaimerContent,
            ),
            _buildSection(
              context: context,
              index: "07",
              icon: Icons.account_balance_rounded,
              iconColor: t.signalCoral,
              title: l10n.legalTaxTitle,
              content: l10n.legalTaxContent,
            ),
            _buildSection(
              context: context,
              index: "08",
              icon: Icons.refresh_rounded,
              iconColor: t.petrolTeal,
              title: l10n.legalRefundTitle,
              content: l10n.legalRefundContent,
            ),
            _buildSection(
              context: context,
              index: "09",
              icon: Icons.shield_rounded,
              iconColor: t.inkPrimary,
              title: l10n.legalUserRightsTitle,
              content: l10n.legalUserRightsContent,
            ),

            const SizedBox(height: 10),
            _buildFooter(context, l10n),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCard(BuildContext context, AppLocalizations l10n) {
    final t = context.folio;
    return FolioBentoCard(
      backgroundColor: t.contrastBlock,
      borderColor: t.contrastBlock,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: t.signalCoral,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.info_outline_rounded, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  l10n.onemliBilgilendirme,
                  style: FolioTypography.display(color: t.contrastInk, fontSize: 18),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            l10n.legalHeaderWarning,
            style: FolioTypography.body(
              color: t.contrastInk.withValues(alpha: 0.85),
              fontSize: 14,
              height: 1.55,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableOfContents(BuildContext context, AppLocalizations l10n) {
    final t = context.folio;
    final items = [
      {'icon': Icons.monetization_on_rounded, 'title': l10n.legalEarningMechTitle, 'color': t.statusSuccess},
      {'icon': Icons.card_giftcard_rounded, 'title': l10n.legalGiftSystemTitle, 'color': t.signalCoral},
      {'icon': Icons.lock_rounded, 'title': l10n.legalLockedContentTitle, 'color': t.signalCoral},
      {'icon': Icons.stars_rounded, 'title': l10n.legalSubscriptionTitle, 'color': t.statusWarning},
      {'icon': Icons.percent_rounded, 'title': l10n.legalCommissionTitle, 'color': t.petrolTeal},
      {'icon': Icons.gavel_rounded, 'title': l10n.legalDisclaimerTitle, 'color': t.statusDanger},
      {'icon': Icons.account_balance_rounded, 'title': l10n.legalTaxTitle, 'color': t.signalCoral},
      {'icon': Icons.refresh_rounded, 'title': l10n.legalRefundTitle, 'color': t.petrolTeal},
      {'icon': Icons.shield_rounded, 'title': l10n.legalUserRightsTitle, 'color': t.inkPrimary},
    ];

    return FolioBentoCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FolioSectionHeader(
            title: l10n.legalTableOfContents,
            padding: const EdgeInsets.only(bottom: 12),
          ),
          ...items.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            final color = item['color'] as Color;
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(item['icon'] as IconData, size: 16, color: color),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      '${index + 1}. ${item['title']}',
                      style: FolioTypography.body(
                        color: t.inkPrimary,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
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
    required String index,
    required IconData icon,
    required Color iconColor,
    required String title,
    required String content,
  }) {
    final t = context.folio;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: FolioBentoCard(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: iconColor.withValues(alpha: 0.25)),
                  ),
                  child: Icon(icon, color: iconColor, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: FolioTypography.display(
                      color: t.inkPrimary,
                      fontSize: 17,
                    ),
                  ),
                ),
                FolioMonoBadge(
                  label: index,
                  backgroundColor: t.surfaceElevated,
                  textColor: iconColor,
                  borderColor: t.borderSubtle,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              content,
              style: FolioTypography.body(
                color: t.inkSecondary,
                fontSize: 13.8,
                height: 1.65,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter(BuildContext context, AppLocalizations l10n) {
    final t = context.folio;
    return FolioBentoCard(
      backgroundColor: t.surfaceElevated,
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Icon(Icons.verified_user_rounded, size: 32, color: t.petrolTeal),
          const SizedBox(height: 10),
          Text(
            l10n.legalFooterText,
            textAlign: TextAlign.center,
            style: FolioTypography.body(
              color: t.inkSecondary,
              fontSize: 13,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 10),
          FolioMonoBadge(
            label: l10n.legalLastUpdated,
            backgroundColor: t.surfaceCard,
            textColor: t.inkMuted,
            borderColor: t.borderSubtle,
          ),
          const SizedBox(height: 14),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              FolioTactileButton(
                label: l10n.privacyPolicyTitle,
                leadingIcon: Icons.open_in_new_rounded,
                variant: FolioButtonVariant.outlineHairline,
                height: 36,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                onPressed: () => CodexLinks.openExternal(CodexLinks.privacyUrl),
              ),
              FolioTactileButton(
                label: l10n.termsOfUseTitle,
                leadingIcon: Icons.open_in_new_rounded,
                variant: FolioButtonVariant.outlineHairline,
                height: 36,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                onPressed: () => CodexLinks.openExternal(CodexLinks.termsUrl),
              ),
              FolioTactileButton(
                label: CodexLinks.domain,
                leadingIcon: Icons.language_rounded,
                variant: FolioButtonVariant.primaryCoral,
                height: 36,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                onPressed: () => CodexLinks.openExternal(CodexLinks.baseUrl),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
