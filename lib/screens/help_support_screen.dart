import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../services/app_version_service.dart';
import '../utils/codex_links.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';

class HelpSupportScreen extends StatefulWidget {
  const HelpSupportScreen({super.key});

  @override
  State<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> {
  String _appVersion = '';

  @override
  void initState() {
    super.initState();
    _loadVersion();
  }

  Future<void> _loadVersion() async {
    final info = await AppVersionService.instance.load();
    if (mounted && info.version.isNotEmpty) {
      setState(() => _appVersion = info.buildNumber.isNotEmpty
          ? '${info.version} (${info.buildNumber})'
          : info.version);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    final isApple = !kIsWeb && (Platform.isIOS || Platform.isMacOS);
    final String storeName = isApple ? 'App Store' : 'Google Play';
    final List<Map<String, String>> faqItems = [
      {'q': l10n.helpFaq01Q, 'a': l10n.helpFaq01A},
      {'q': l10n.helpFaq02Q, 'a': l10n.helpFaq02A},
      {'q': l10n.helpFaq03Q, 'a': l10n.helpFaq03A},
      {'q': l10n.helpFaq04Q, 'a': l10n.helpFaq04A},
      {'q': l10n.helpFaq05Q, 'a': l10n.helpFaq05A},
      {'q': l10n.helpFaq06Q, 'a': l10n.helpFaq06A},
      {'q': l10n.helpFaq07Q, 'a': l10n.helpFaq07A},
      {'q': l10n.helpFaq08Q, 'a': l10n.helpFaq08A},
      {'q': l10n.helpFaq09Q, 'a': l10n.helpFaq09A(storeName)},
      {'q': l10n.helpFaq10Q, 'a': l10n.helpFaq10A},
      {'q': l10n.helpFaq11Q, 'a': l10n.helpFaq11A},
      {'q': l10n.helpFaq12Q, 'a': l10n.helpFaq12A},
      {'q': l10n.helpFaq13Q, 'a': l10n.helpFaq13A},
      {'q': l10n.helpFaq14Q, 'a': l10n.helpFaq14A},
      {'q': l10n.helpFaq15Q, 'a': l10n.helpFaq15A},
      {'q': l10n.helpFaq16Q, 'a': l10n.helpFaq16A},
      {'q': l10n.helpFaq17Q, 'a': l10n.helpFaq17A},
      {'q': l10n.helpFaq18Q, 'a': l10n.helpFaq18A},
      {'q': l10n.helpFaq19Q, 'a': l10n.helpFaq19A},
      {'q': l10n.helpFaq20Q, 'a': l10n.helpFaq20A},
      {'q': l10n.helpFaq21Q, 'a': l10n.helpFaq21A},
      {'q': l10n.helpFaq22Q, 'a': l10n.helpFaq22A},
      {'q': l10n.helpFaq23Q, 'a': l10n.helpFaq23A},
      {'q': l10n.helpFaq24Q, 'a': l10n.helpFaq24A(storeName)},
      {'q': l10n.helpFaq25Q, 'a': l10n.helpFaq25A},
      {'q': l10n.helpFaq26Q, 'a': l10n.helpFaq26A},
      {'q': l10n.helpFaq27Q, 'a': l10n.helpFaq27A},
      {'q': l10n.helpFaq28Q, 'a': l10n.helpFaq28A},
      {'q': l10n.helpFaq29Q, 'a': l10n.helpFaq29A},
      {'q': l10n.helpFaq30Q, 'a': l10n.helpFaq30A},
    ];

    final t = context.folio;
    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leadingWidth: 58,
        leading: Padding(
          padding: const EdgeInsets.only(left: 14, top: 8, bottom: 8),
          child: FolioIconButton(
            icon: Icons.arrow_back_rounded,
            size: 40,
            onPressed: () => Navigator.pop(context),
          ),
        ),
        title: Row(
          children: [
            Flexible(
              child: FolioMonoBadge(
                label: folioUpper(
                  context,
                  l10n.helpSupport,
                ),
                backgroundColor: t.surfaceElevated,
                textColor: t.inkPrimary,
                borderColor: t.borderSubtle,
                fontSize: 12.5,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Contact Section
            _buildContactCard(context, isDark, l10n),
            const SizedBox(height: 24),

            // FAQ Header
            FolioSectionHeader(
              title: l10n.sikSorulanSorular,
              padding: const EdgeInsets.only(bottom: 12),
            ),

            // FAQ Items
            ...faqItems.map((faq) => _FaqTile(
                  question: faq['q']!,
                  answer: faq['a']!,
                  isDark: isDark,
                )),

            const SizedBox(height: 28),

            // App info footer
            Center(
              child: Column(
                children: [
                  Image.asset('assets/images/logo.png', height: 48),
                  const SizedBox(height: 8),
                  Text(
                    l10n.appName,
                    style: FolioTypography.display(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: t.inkSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  if (_appVersion.isNotEmpty)
                    Text(
                      '${l10n.versiyon}: $_appVersion',
                      style: FolioTypography.mono(
                        fontSize: 11.5,
                        color: t.inkMuted,
                      ),
                    ),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: () => CodexLinks.openExternal(CodexLinks.baseUrl),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: t.signalCoral.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(99),
                        border: Border.all(
                          color: t.signalCoral.withValues(alpha: 0.35),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.language_rounded,
                              size: 14, color: t.signalCoral),
                          const SizedBox(width: 6),
                          Text(
                            CodexLinks.domain,
                            style: FolioTypography.mono(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: t.signalCoral,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactCard(BuildContext context, bool isDark, AppLocalizations l10n) {
    final t = context.folio;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: t.contrastBlock,
        borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
        border: Border.all(
          color: t.contrastInk.withValues(alpha: 0.1),
          width: FolioMetrics.hairline,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: t.petrolTeal.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  border: Border.all(
                    color: t.petrolTeal.withValues(alpha: 0.4),
                    width: FolioMetrics.hairline,
                  ),
                ),
                child: Icon(
                  Icons.headset_mic_rounded,
                  color: t.petrolTeal,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.bizeUlasin,
                      style: FolioTypography.display(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: t.contrastInk,
                      ),
                    ),
                    Text(
                      l10n.herTurluSoruVe,
                      style: FolioTypography.body(
                        fontSize: 12.5,
                        color: t.contrastInk.withValues(alpha: 0.72),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Email button
          FolioTactileButton(
            label: l10n.epostaGonder,
            leadingIcon: Icons.email_outlined,
            expanded: true,
            height: 48,
            variant: FolioButtonVariant.primaryCoral,
            onPressed: () => _sendEmail(l10n),
          ),
          const SizedBox(height: 10),
          Center(
            child: Text(
              'hello@codexstories.com',
              style: FolioTypography.mono(
                fontSize: 11.5,
                color: t.contrastInk.withValues(alpha: 0.65),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _sendEmail(AppLocalizations l10n) async {
    final uri = Uri(
      scheme: 'mailto',
      path: 'hello@codexstories.com',
      queryParameters: {
        'subject': l10n.helpEmailSubject,
        'body': l10n.helpEmailBodyGreeting(_appVersion),
      },
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}

class _FaqTile extends StatefulWidget {
  final String question;
  final String answer;
  final bool isDark;

  const _FaqTile({
    required this.question,
    required this.answer,
    required this.isDark,
  });

  @override
  State<_FaqTile> createState() => _FaqTileState();
}

class _FaqTileState extends State<_FaqTile> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          border: Border.all(
            color: _expanded
                ? t.signalCoral.withValues(alpha: 0.45)
                : t.borderSubtle,
            width: _expanded ? 1.2 : FolioMetrics.hairline,
          ),
        ),
        child: InkWell(
          onTap: () => setState(() => _expanded = !_expanded),
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.question,
                        style: FolioTypography.display(
                          fontWeight: FontWeight.w700,
                          fontSize: 14.5,
                          color: t.inkPrimary,
                        ),
                      ),
                    ),
                    AnimatedRotation(
                      turns: _expanded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 220),
                      child: Icon(
                        Icons.expand_more_rounded,
                        color: _expanded ? t.signalCoral : t.inkMuted,
                      ),
                    ),
                  ],
                ),
                AnimatedCrossFade(
                  firstChild: const SizedBox.shrink(),
                  secondChild: Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(
                      widget.answer,
                      style: FolioTypography.body(
                        fontSize: 13.5,
                        height: 1.6,
                        color: t.inkSecondary,
                      ),
                    ),
                  ),
                  crossFadeState: _expanded
                      ? CrossFadeState.showSecond
                      : CrossFadeState.showFirst,
                  duration: const Duration(milliseconds: 220),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
