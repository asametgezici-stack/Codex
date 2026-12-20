import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/economy_config_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../mobile/folio_buttons.dart';

class ManageSubscriptionDialog extends StatefulWidget {
  final String userId;
  final Map<String, dynamic> userData;

  const ManageSubscriptionDialog({
    super.key,
    required this.userId,
    required this.userData,
  });

  @override
  State<ManageSubscriptionDialog> createState() =>
      _ManageSubscriptionDialogState();
}

class _ManageSubscriptionDialogState extends State<ManageSubscriptionDialog> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  EconomyConfig _economy = EconomyConfigService.current;
  late int _selectedPrice;
  final TextEditingController _benefitsController = TextEditingController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    final rawPrice = widget.userData['subscriptionPriceCoins'] ??
        widget.userData['subscriptionPrice'];
    _selectedPrice =
        _economy.clampWriterSubPrice(rawPrice is num ? rawPrice : null);
    final parsedBenefits = EconomyConfig.parseBenefitsList(
      widget.userData['subscriptionBenefits'] ??
          widget.userData['subscriptionBenefitsText'],
    );
    _benefitsController.text = parsedBenefits.join('\n');

    EconomyConfigService.load().then((cfg) {
      if (!mounted) return;
      setState(() {
        _economy = cfg;
        _selectedPrice = cfg.clampWriterSubPrice(_selectedPrice);
      });
    });
  }

  @override
  void dispose() {
    _benefitsController.dispose();
    super.dispose();
  }

  Future<void> _saveSubscriptionSettings() async {
    final l10n = AppLocalizations.of(context)!;
    final int clampedPrice = _economy.clampWriterSubPrice(_selectedPrice);
    final List<String> benefitsList =
        EconomyConfig.parseBenefitsList(_benefitsController.text);

    final localeCode = Localizations.localeOf(context).languageCode;
    setState(() => _isLoading = true);
    try {
      await FirebaseFunctions.instance
          .httpsCallable('updateWriterSubscriptionSettings')
          .call({
        'coinPrice': clampedPrice,
        'benefits': benefitsList,
        'locale': localeCode,
      });
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.updated)),
        );
      }
    } on FirebaseFunctionsException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message ?? l10n.error(e.code))),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.error(e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Widget _buildPriceControls(BuildContext context, FolioTokens t) {
    final l10n = AppLocalizations.of(context)!;
    final bool isTrCurrency = Localizations.localeOf(context).languageCode == 'tr';
    final int minCoins = _economy.minWriterSubCoins;
    final int maxCoins = _economy.effectiveMaxWriterSubCoins;
    final double netEarnedCoins =
        _economy.authorEarnedCoinsForChapter(_selectedPrice);
    final double netTL = _economy.authorNetTLForChapter(_selectedPrice);
    final double netUSD = _economy.authorNetUSDForChapter(_selectedPrice);
    final double approxReaderTL = _selectedPrice * _economy.baseCoinPriceTL;
    final double approxReaderUSD = _selectedPrice * _economy.baseCoinPriceUSD;
    final String netCurrencyStr = isTrCurrency
        ? '${netTL.toStringAsFixed(2)} ₺'
        : '\$${netUSD.toStringAsFixed(3)}';
    final String maxCurrencyStr = isTrCurrency
        ? '${_economy.effectiveMaxWriterSubTL.toStringAsFixed(0)} ₺'
        : '\$${_economy.effectiveMaxWriterSubUSD.toStringAsFixed(2)}';

    final List<int> quickPresets = [15, 30, 50, maxCoins]
        .where((p) => p >= minCoins && p <= maxCoins)
        .toSet()
        .toList()
      ..sort();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.subCoinsPerMonth(_selectedPrice),
              style: FolioTypography.display(
                color: t.signalCoral,
                fontSize: 18,
              ),
            ),
            Text(
              isTrCurrency
                  ? '≈ ${approxReaderTL.toStringAsFixed(0)} ₺'
                  : '≈ \$${approxReaderUSD.toStringAsFixed(2)}',
              style: FolioTypography.mono(
                color: t.inkSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: t.signalCoral,
            thumbColor: t.signalCoral,
            inactiveTrackColor: t.borderSubtle,
          ),
          child: Slider(
            value: _selectedPrice.clamp(minCoins, maxCoins).toDouble(),
            min: minCoins.toDouble(),
            max: maxCoins.toDouble(),
            divisions: (maxCoins - minCoins).clamp(1, 200),
            label: '$_selectedPrice Coin',
            onChanged: (val) => setState(() => _selectedPrice = val.round()),
          ),
        ),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: quickPresets.map((preset) {
            final bool selected = _selectedPrice == preset;
            return ChoiceChip(
              label: Text('$preset Coin'),
              selected: selected,
              selectedColor: t.signalCoral.withValues(alpha: 0.18),
              labelStyle: FolioTypography.mono(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: selected ? t.signalCoral : t.inkSecondary,
              ),
              side: BorderSide(
                color: selected ? t.signalCoral : t.borderSubtle,
              ),
              onSelected: (_) => setState(() => _selectedPrice = preset),
            );
          }).toList(),
        ),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF10B981).withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            border: Border.all(
              color: const Color(0xFF10B981).withValues(alpha: 0.30),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.subNetPayoutLabel((_economy.authorShare * 100).round()),
                style: FolioTypography.mono(
                  color: t.inkSecondary,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                l10n.pricingEarnedCoinsAmount(
                  netEarnedCoins.toStringAsFixed(2),
                  netCurrencyStr,
                ),
                style: FolioTypography.mono(
                  color: const Color(0xFF059669),
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.subSafetyLimitNote(maxCoins, maxCurrencyStr),
                style: FolioTypography.body(
                  color: t.inkMuted,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    if (!kIsWeb) {
      return AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle),
        ),
        title: Align(
          alignment: Alignment.centerLeft,
          child: FolioMonoBadge(
            label: folioUpper(context, l10n.abonelikAyarlariniYonet),
            backgroundColor: t.signalCoral.withValues(alpha: 0.14),
            textColor: t.signalCoral,
            fontSize: 12,
            padding: const EdgeInsets.symmetric(
              horizontal: 11,
              vertical: 5,
            ),
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                folioUpper(context, l10n.aylikAbonelikUcretiCodex),
                style: FolioTypography.mono(
                  fontSize: 10.5,
                  color: t.inkSecondary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              _buildPriceControls(context, t),
              const SizedBox(height: 16),
              Text(
                folioUpper(context, l10n.abonelereSunulanAvantajlar),
                style: FolioTypography.mono(
                  fontSize: 10.5,
                  color: t.inkSecondary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _benefitsController,
                maxLines: 4,
                style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
                decoration: InputDecoration(
                  hintText: l10n.ornekYeniBolumlere1,
                  hintStyle: FolioTypography.body(color: t.inkMuted),
                  filled: true,
                  fillColor: t.surfaceElevated,
                  enabledBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.midRadius),
                    borderSide: BorderSide(color: t.borderSubtle),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.midRadius),
                    borderSide: BorderSide(color: t.signalCoral),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          FolioTactileButton(
            label: folioUpper(context, l10n.cancel),
            variant: FolioButtonVariant.outlineHairline,
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            onPressed: _isLoading ? null : () => Navigator.pop(context),
          ),
          FolioTactileButton(
            label: l10n.editorPicksSave,
            variant: FolioButtonVariant.primaryCoral,
            phase: _isLoading
                ? FolioButtonPhase.loading
                : FolioButtonPhase.idle,
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            onPressed: _isLoading ? null : _saveSubscriptionSettings,
          ),
        ],
      );
    }

    return AlertDialog(
      title: Text(l10n.abonelikAyarlariniYonet),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.aylikAbonelikUcretiCodex),
            const SizedBox(height: 8),
            _buildPriceControls(context, t),
            const SizedBox(height: 16),
            Text(l10n.abonelereSunulanAvantajlar),
            const SizedBox(height: 8),
            TextField(
              controller: _benefitsController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: l10n.ornekYeniBolumlere1,
                border: const OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isLoading ? null : () => Navigator.pop(context),
          child: Text(folioUpper(context, l10n.cancel)),
        ),
        ElevatedButton(
          onPressed: _isLoading ? null : _saveSubscriptionSettings,
          child: _isLoading
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(l10n.editorPicksSave),
        ),
      ],
    );
  }
}
