import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../mobile/folio_buttons.dart';

class ChapterLockedView extends StatelessWidget {
  final String chapterTitle;
  final VoidCallback onUnlock;
  final bool isLoading;
  final int coinCost;

  const ChapterLockedView({
    super.key,
    required this.chapterTitle,
    required this.onUnlock,
    this.isLoading = false,
    this.coinCost = 5,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bool isTurkish = Localizations.localeOf(context).languageCode == 'tr';
    final String buttonLabel =
        isTurkish ? '$coinCost Coin ile Kilidi Aç' : 'Unlock with $coinCost Coins';
    final t = context.folio;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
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
              backgroundColor: t.surfaceCard,
              iconColor: t.inkPrimary,
            ),
          ),
        ),
        title: Text(
          chapterTitle,
          style: FolioTypography.display(fontSize: 17, color: t.inkPrimary),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: FolioMetrics.hairline, color: t.borderSubtle),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: FolioBentoCard(
              borderRadius: FolioMetrics.outerRadius,
              padding: const EdgeInsets.all(28),
              backgroundColor: t.surfaceCard,
              borderColor: t.borderSubtle,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 68,
                    height: 68,
                    decoration: BoxDecoration(
                      color: t.signalCoral.withValues(alpha: 0.14),
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                    child: Icon(Icons.lock_outline_rounded,
                        size: 34, color: t.signalCoral),
                  ),
                  const SizedBox(height: 20),
                  FolioMonoBadge(
                    label: '$coinCost COIN',
                    backgroundColor: t.contrastBlock,
                    textColor: t.contrastInk,
                  ),
                  const SizedBox(height: 14),
                  Text(
                    l10n.chapterLockedTitle,
                    style: FolioTypography.display(
                        fontSize: 22, color: t.inkPrimary),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    l10n.chapterLockedDesc,
                    textAlign: TextAlign.center,
                    style: FolioTypography.body(
                      color: t.inkSecondary,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 26),
                  FolioTactileButton(
                    label: buttonLabel,
                    leadingIcon: Icons.lock_open_rounded,
                    variant: FolioButtonVariant.primaryCoral,
                    expanded: true,
                    trailingArrow: true,
                    phase: isLoading
                        ? FolioButtonPhase.loading
                        : FolioButtonPhase.idle,
                    onPressed: isLoading ? null : onUnlock,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
