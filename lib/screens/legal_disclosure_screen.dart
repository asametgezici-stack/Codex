import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../theme/mobile_folio_theme.dart';
import '../utils/codex_links.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';

class LegalDisclosureScreen extends StatefulWidget {
  const LegalDisclosureScreen({super.key});

  @override
  State<LegalDisclosureScreen> createState() => _LegalDisclosureScreenState();
}

class _LegalDisclosureScreenState extends State<LegalDisclosureScreen> {
  final List<GlobalKey> _sectionKeys = List.generate(9, (_) => GlobalKey());

  void _scrollToSection(int index) {
    final ctx = _sectionKeys[index].currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 380),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    final sections = [
      (
        '01',
        Icons.monetization_on_rounded,
        t.statusSuccess,
        l10n.legalEarningMechTitle,
        l10n.legalEarningMechContent,
      ),
      (
        '02',
        Icons.card_giftcard_rounded,
        t.signalCoral,
        l10n.legalGiftSystemTitle,
        l10n.legalGiftSystemContent,
      ),
      (
        '03',
        Icons.lock_rounded,
        t.signalCoral,
        l10n.legalLockedContentTitle,
        l10n.legalLockedContentContent,
      ),
      (
        '04',
        Icons.stars_rounded,
        t.statusWarning,
        l10n.legalSubscriptionTitle,
        l10n.legalSubscriptionContent,
      ),
      (
        '05',
        Icons.percent_rounded,
        t.petrolTeal,
        l10n.legalCommissionTitle,
        l10n.legalCommissionContent,
      ),
      (
        '06',
        Icons.gavel_rounded,
        t.statusDanger,
        l10n.legalDisclaimerTitle,
        l10n.legalDisclaimerContent,
      ),
      (
        '07',
        Icons.account_balance_rounded,
        t.signalCoral,
        l10n.legalTaxTitle,
        l10n.legalTaxContent,
      ),
      (
        '08',
        Icons.refresh_rounded,
        t.petrolTeal,
        l10n.legalRefundTitle,
        l10n.legalRefundContent,
      ),
      (
        '09',
        Icons.shield_rounded,
        t.inkPrimary,
        l10n.legalUserRightsTitle,
        l10n.legalUserRightsContent,
      ),
    ];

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
                padding:
                    const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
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
            _buildTableOfContents(context, l10n, sections),
            const SizedBox(height: 20),
            ...sections.asMap().entries.map((entry) {
              final idx = entry.key;
              final (numStr, icon, color, title, content) = entry.value;
              return Container(
                key: _sectionKeys[idx],
                child: _buildSection(
                  context: context,
                  index: numStr,
                  icon: icon,
                  iconColor: color,
                  title: title,
                  content: content,
                ),
              );
            }),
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
                child: const Icon(Icons.info_outline_rounded,
                    color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  l10n.onemliBilgilendirme,
                  style: FolioTypography.display(
                      color: t.contrastInk, fontSize: 18),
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

  Widget _buildTableOfContents(
    BuildContext context,
    AppLocalizations l10n,
    List<(String, IconData, Color, String, String)> sections,
  ) {
    final t = context.folio;
    return FolioBentoCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FolioSectionHeader(
            title: l10n.legalTableOfContents,
            padding: const EdgeInsets.only(bottom: 12),
          ),
          ...sections.asMap().entries.map((entry) {
            final index = entry.key;
            final (_, icon, color, title, _) = entry.value;
            return InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: () => _scrollToSection(index),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                child: Row(
                  children: [
                    Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(icon, size: 16, color: color),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        '${index + 1}. $title',
                        style: FolioTypography.body(
                          color: t.inkPrimary,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Icon(Icons.arrow_downward_rounded,
                        size: 14, color: t.inkMuted),
                  ],
                ),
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
                    border:
                        Border.all(color: iconColor.withValues(alpha: 0.25)),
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

/// Full-screen readable Monofolio legal document screen (replaces cramped AlertDialogs).
class LegalDocumentViewerScreen extends StatelessWidget {
  final String title;
  final String content;
  final String? webUrl;

  const LegalDocumentViewerScreen({
    super.key,
    required this.title,
    required this.content,
    this.webUrl,
  });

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
                label: folioUpper(context, title),
                fontSize: 11.5,
                padding:
                    const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
              ),
            ),
          ],
        ),
        actions: [
          if (webUrl != null)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Center(
                child: FolioIconButton(
                  icon: Icons.open_in_new_rounded,
                  tooltip: l10n.openOnWebBtn,
                  iconColor: t.signalCoral,
                  onPressed: () => CodexLinks.openExternal(webUrl!),
                ),
              ),
            ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 40),
        child: FolioBentoCard(
          padding: const EdgeInsets.all(20),
          child: SelectableText(
            content,
            style: FolioTypography.body(
              color: t.inkPrimary,
              fontSize: 14.2,
              height: 1.72,
            ),
          ),
        ),
      ),
    );
  }
}
