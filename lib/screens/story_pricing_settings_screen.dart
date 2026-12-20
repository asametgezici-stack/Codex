import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../services/economy_config_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';

class StoryPricingSettingsScreen extends StatefulWidget {
  const StoryPricingSettingsScreen({super.key});

  @override
  State<StoryPricingSettingsScreen> createState() => _StoryPricingSettingsScreenState();
}

class _StoryPricingSettingsScreenState extends State<StoryPricingSettingsScreen> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;
  EconomyConfig _economy = EconomyConfigService.current;

  @override
  void initState() {
    super.initState();
    EconomyConfigService.load().then((cfg) {
      if (mounted) setState(() => _economy = cfg);
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = _auth.currentUser;
    final l10n = AppLocalizations.of(context)!;

    final t = context.folio;

    if (user == null) {
      return Scaffold(
        backgroundColor: t.bgCanvas,
        body: Center(
          child: Text(
            l10n.pleaseLogin,
            style: FolioTypography.body(color: t.inkSecondary),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Center(
            child: FolioIconButton(
              icon: Icons.arrow_back_rounded,
              size: 40,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ),
        title: Row(
          children: [
            Flexible(
              child: FolioMonoBadge(
                label: folioUpper(context, l10n.storyPricingSettings),
                backgroundColor: t.signalCoral.withValues(alpha: 0.12),
                textColor: t.signalCoral,
                borderColor: t.signalCoral.withValues(alpha: 0.3),
                fontSize: 12,
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 5,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: t.borderSubtle),
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: _firestore
            .collection('stories')
            .where('authorId', isEqualTo: user.uid)
            .where('isOriginal', isEqualTo: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const SingleChildScrollView(child: SearchResultSkeleton(count: 4));
          }

          if (snapshot.hasError) {
            return Center(child: Text(l10n.error(snapshot.error.toString())));
          }

          final docs = snapshot.data?.docs ?? [];

          if (docs.isEmpty) {
            return _buildEmptyState(context);
          }

          final bool isTrCurrency =
              Localizations.localeOf(context).languageCode == 'tr';
          final String coinPriceStr = isTrCurrency
              ? '${_economy.baseCoinPriceTL.toStringAsFixed(2)} ₺'
              : '\$${_economy.baseCoinPriceUSD.toStringAsFixed(2)}';
          final String payoutUnitStr = isTrCurrency
              ? '${_economy.netCoinPayoutTL.toStringAsFixed(2)} ₺'
              : '\$${_economy.netCoinPayoutUSD.toStringAsFixed(3)}';
          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 32),
            physics: const BouncingScrollPhysics(),
            itemCount: docs.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: FolioBentoCard(
                    backgroundColor: t.surfaceElevated,
                    borderColor: t.signalCoral.withValues(alpha: 0.28),
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.shield_outlined,
                                size: 18, color: t.signalCoral),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                l10n.pricingRulesUpper,
                                style: FolioTypography.mono(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  color: t.signalCoral,
                                ),
                              ),
                            ),
                            FolioMonoBadge(
                              label: l10n.pricingMaxCoinsBadge(
                                  _economy.maxChapterPrice),
                              backgroundColor:
                                  t.signalCoral.withValues(alpha: 0.14),
                              textColor: t.signalCoral,
                              borderColor:
                                  t.signalCoral.withValues(alpha: 0.35),
                              fontSize: 10.5,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n.pricingRulesSummary(
                            coinPriceStr,
                            _economy.maxChapterPrice,
                            _economy.minChapterPrice,
                            payoutUnitStr,
                          ),
                          style: FolioTypography.body(
                            fontSize: 12,
                            color: t.inkSecondary,
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
              final doc = docs[index - 1];
              final data = doc.data() as Map<String, dynamic>;
              final String storyId = doc.id;
              final String title = data['title'] ?? l10n.untitled;
              final String? coverUrl = data['coverUrl'];
              final bool isPaid = data['isPaid'] != false;
              final int freeChapters =
                  ((data['freeChapters'] as num?)?.toInt() ?? 3).clamp(0, 50);
              final int chapterPrice =
                  ((data['customChapterPrice'] as num?)?.toInt() ?? 5)
                      .clamp(_economy.minChapterPrice, _economy.maxChapterPrice);
              final int discount =
                  ((data['buyAllDiscount'] as num?)?.toInt() ?? 20).clamp(0, 50);

              return _buildStoryPricingCard(
                context: context,
                storyId: storyId,
                title: title,
                coverUrl: coverUrl,
                isPaid: isPaid,
                freeChapters: freeChapters,
                chapterPrice: chapterPrice,
                discount: discount,
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final t = context.folio;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: FolioBentoCard(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: t.petrolTeal.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  border: Border.all(
                    color: t.petrolTeal.withValues(alpha: 0.3),
                    width: FolioMetrics.hairline,
                  ),
                ),
                child: Icon(
                  Icons.price_change_rounded,
                  size: 36,
                  color: t.petrolTeal,
                ),
              ),
              const SizedBox(height: 20),
              FolioMonoBadge(
                label: folioUpper(
                  context,
                  l10n.pricingOriginalCatalog,
                ),
                backgroundColor: t.surfaceElevated,
                textColor: t.inkMuted,
                borderColor: t.borderSubtle,
              ),
              const SizedBox(height: 12),
              Text(
                l10n.noPremiumStoriesYet,
                textAlign: TextAlign.center,
                style: FolioTypography.display(
                  fontSize: 20,
                  color: t.inkPrimary,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                l10n.fiyatlandirmaAyarlariniDuzenlemekIcin,
                textAlign: TextAlign.center,
                style: FolioTypography.body(
                  fontSize: 14,
                  color: t.inkSecondary,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStoryPricingCard({
    required BuildContext context,
    required String storyId,
    required String title,
    required String? coverUrl,
    required bool isPaid,
    required int freeChapters,
    required int chapterPrice,
    required int discount,
  }) {
    final t = context.folio;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: FolioBentoCard(
        padding: const EdgeInsets.all(14),
        borderRadius: FolioMetrics.outerRadius,
        onTap: () => _showEditPricingSheet(
          storyId: storyId,
          title: title,
          currentIsPaid: isPaid,
          currentFreeChapters: freeChapters,
          currentPrice: chapterPrice,
          currentDiscount: discount,
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              child: coverUrl != null
                  ? CachedNetworkImage(
                      imageUrl: coverUrl,
                      width: 60,
                      height: 82,
                      fit: BoxFit.cover,
                    )
                  : Container(
                      width: 60,
                      height: 82,
                      decoration: BoxDecoration(
                        color: t.petrolTeal.withValues(alpha: 0.12),
                        border: Border.all(
                          color: t.borderSubtle,
                          width: FolioMetrics.hairline,
                        ),
                      ),
                      child: Icon(Icons.book_rounded, color: t.petrolTeal),
                    ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: FolioTypography.display(
                      fontSize: 16,
                      color: t.inkPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: isPaid
                        ? [
                            FolioMonoBadge(
                              icon: Icons.offline_bolt_rounded,
                              label: l10n.pricingCoinsPerChapterBadge(
                                  chapterPrice.toString()),
                              backgroundColor:
                                  t.signalCoral.withValues(alpha: 0.12),
                              textColor: t.signalCoral,
                              borderColor:
                                  t.signalCoral.withValues(alpha: 0.28),
                            ),
                            FolioMonoBadge(
                              icon: Icons.lock_open_rounded,
                              label: '${l10n.freeChapters}: $freeChapters',
                              backgroundColor: t.surfaceElevated,
                              textColor: t.inkSecondary,
                              borderColor: t.borderSubtle,
                            ),
                            FolioMonoBadge(
                              icon: Icons.percent_rounded,
                              label: l10n.pricingBulkDiscountBadge(
                                  discount.toString()),
                              backgroundColor:
                                  t.petrolTeal.withValues(alpha: 0.12),
                              textColor: t.petrolTeal,
                              borderColor: t.petrolTeal.withValues(alpha: 0.28),
                            ),
                          ]
                        : [
                            FolioMonoBadge(
                              icon: Icons.volunteer_activism_rounded,
                              label: folioUpper(context, l10n.ucretsizEser),
                              backgroundColor:
                                  t.statusSuccess.withValues(alpha: 0.12),
                              textColor: t.statusSuccess,
                              borderColor:
                                  t.statusSuccess.withValues(alpha: 0.3),
                            ),
                          ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: t.surfaceElevated,
                borderRadius: BorderRadius.circular(FolioMetrics.innerRadius + 4),
                border: Border.all(
                  color: t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
              child: Icon(
                Icons.tune_rounded,
                color: t.inkSecondary,
                size: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditPricingSheet({
    required String storyId,
    required String title,
    required bool currentIsPaid,
    required int currentFreeChapters,
    required int currentPrice,
    required int currentDiscount,
  }) {
    final int minPrice = _economy.minChapterPrice;
    final int maxPrice = _economy.maxChapterPrice;
    bool localIsPaid = currentIsPaid;
    int localFreeChapters = currentFreeChapters.clamp(0, 50);
    int localPrice = currentPrice.clamp(minPrice, maxPrice);
    int localDiscount = currentDiscount.clamp(0, 50);
    final bool isTR = Localizations.localeOf(context).languageCode == 'tr';
    final TextEditingController priceCtrl =
        TextEditingController(text: localPrice.toString());

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (sheetCtx, setSheetState) {
          final t = sheetCtx.folio;
          final int calculatedPricePerChapterWithDiscount =
              (localPrice * (1.0 - (localDiscount / 100.0))).round();
          final double readerPriceTL = localPrice * _economy.baseCoinPriceTL;
          final double readerPriceUSD = localPrice * _economy.baseCoinPriceUSD;
          final double discountedPriceTL =
              calculatedPricePerChapterWithDiscount * _economy.baseCoinPriceTL;
          final double discountedPriceUSD =
              calculatedPricePerChapterWithDiscount * _economy.baseCoinPriceUSD;

          void applyPrice(int nextVal, {bool syncController = true}) {
            final clamped = nextVal.clamp(minPrice, maxPrice);
            setSheetState(() {
              localPrice = clamped;
              if (syncController) {
                priceCtrl.text = clamped.toString();
                priceCtrl.selection = TextSelection.collapsed(
                  offset: priceCtrl.text.length,
                );
              }
            });
          }

          return Container(
            padding: EdgeInsets.fromLTRB(
              22,
              14,
              22,
              MediaQuery.of(sheetCtx).viewInsets.bottom + 24,
            ),
            decoration: BoxDecoration(
              color: t.surfaceCard,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(FolioMetrics.outerRadius),
              ),
              border: Border.all(
                color: t.borderSubtle,
                width: FolioMetrics.hairline,
              ),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: t.inkMuted.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  FolioMonoBadge(
                    label: folioUpper(
                      context,
                      l10n.eserUcretlendirmesi,
                    ),
                    backgroundColor: t.signalCoral.withValues(alpha: 0.12),
                    textColor: t.signalCoral,
                    borderColor: t.signalCoral.withValues(alpha: 0.3),
                    fontSize: 12.5,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    title,
                    style: FolioTypography.mono(
                      fontSize: 12,
                      color: t.petrolTeal,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 14),
                  FolioBentoCard(
                    backgroundColor: t.surfaceElevated,
                    borderColor: localIsPaid
                        ? t.signalCoral.withValues(alpha: 0.35)
                        : t.borderSubtle,
                    borderRadius: FolioMetrics.midRadius,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.ucretliHikayeOlarakYayinlayin,
                                style: FolioTypography.body(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                  color: t.inkPrimary,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                localIsPaid
                                    ? l10n.pricingCoinsPerChapterBadge(
                                        localPrice.toString())
                                    : l10n.ucretsizEser,
                                style: FolioTypography.mono(
                                  fontSize: 11,
                                  color: localIsPaid
                                      ? t.signalCoral
                                      : t.statusSuccess,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Switch.adaptive(
                          value: localIsPaid,
                          activeThumbColor: t.signalCoral,
                          onChanged: (val) =>
                              setSheetState(() => localIsPaid = val),
                        ),
                      ],
                    ),
                  ),
                  if (localIsPaid) ...[
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          l10n.bolumBasinaUcret,
                          style: FolioTypography.body(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: t.inkPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FolioMonoBadge(
                        label: l10n.pricingCoinLimitBadge(maxPrice, minPrice),
                        backgroundColor: t.surfaceElevated,
                        textColor: t.inkSecondary,
                        borderColor: t.borderSubtle,
                        fontSize: 10.5,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      FolioIconButton(
                        icon: Icons.remove_rounded,
                        size: 38,
                        onPressed: localPrice > minPrice
                            ? () => applyPrice(localPrice - 1)
                            : null,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: priceCtrl,
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          style: FolioTypography.mono(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: t.signalCoral,
                          ),
                          decoration: InputDecoration(
                            isDense: true,
                            suffixText: 'Coin',
                            suffixStyle: FolioTypography.mono(
                              fontSize: 11.5,
                              color: t.inkMuted,
                            ),
                            filled: true,
                            fillColor: t.surfaceElevated,
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                            border: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.circular(FolioMetrics.midRadius),
                              borderSide: BorderSide(color: t.borderSubtle),
                            ),
                          ),
                          onChanged: (raw) {
                            final parsed = int.tryParse(raw.trim());
                            if (parsed == null) return;
                            if (parsed > maxPrice) {
                              applyPrice(maxPrice, syncController: true);
                            } else if (parsed >= minPrice) {
                              applyPrice(parsed, syncController: false);
                            }
                          },
                          onEditingComplete: () {
                            final parsed =
                                int.tryParse(priceCtrl.text.trim()) ?? minPrice;
                            applyPrice(parsed, syncController: true);
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      FolioIconButton(
                        icon: Icons.add_rounded,
                        size: 38,
                        onPressed: localPrice < maxPrice
                            ? () => applyPrice(localPrice + 1)
                            : null,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  SliderTheme(
                    data: SliderThemeData(
                      activeTrackColor: t.signalCoral,
                      inactiveTrackColor: t.borderSubtle,
                      thumbColor: t.signalCoral,
                      overlayColor: t.signalCoral.withValues(alpha: 0.14),
                    ),
                    child: Slider(
                      min: minPrice.toDouble(),
                      max: maxPrice.toDouble(),
                      divisions: (maxPrice - minPrice).clamp(1, 200),
                      value: localPrice.clamp(minPrice, maxPrice).toDouble(),
                      onChanged: (val) => applyPrice(val.round()),
                    ),
                  ),
                  Text(
                    l10n.pricingMaxCapWarning(
                      maxPrice,
                      isTR
                          ? '${(maxPrice * _economy.baseCoinPriceTL).toStringAsFixed(0)} ₺'
                          : '\$${(maxPrice * _economy.baseCoinPriceUSD).toStringAsFixed(2)}',
                    ),
                    style: FolioTypography.body(
                      fontSize: 11.5,
                      color: t.inkMuted,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          l10n.freeChaptersCount,
                          style: FolioTypography.body(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: t.inkPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FolioMonoBadge(
                        label: '$localFreeChapters',
                        backgroundColor: t.surfaceElevated,
                        textColor: t.inkPrimary,
                        borderColor: t.borderSubtle,
                        fontSize: 12,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  SliderTheme(
                    data: SliderThemeData(
                      activeTrackColor: t.signalCoral,
                      inactiveTrackColor: t.borderSubtle,
                      thumbColor: t.signalCoral,
                      overlayColor: t.signalCoral.withValues(alpha: 0.14),
                    ),
                    child: Slider(
                      min: 0,
                      max: 50,
                      divisions: 50,
                      value: localFreeChapters.toDouble(),
                      onChanged: (val) => setSheetState(
                        () => localFreeChapters = val.round().clamp(0, 50),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          l10n.topluAlimIndirimiTum,
                          style: FolioTypography.body(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: t.inkPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FolioMonoBadge(
                        label: '%$localDiscount',
                        backgroundColor: t.petrolTeal.withValues(alpha: 0.12),
                        textColor: t.petrolTeal,
                        borderColor: t.petrolTeal.withValues(alpha: 0.3),
                        fontSize: 12,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  SliderTheme(
                    data: SliderThemeData(
                      activeTrackColor: t.petrolTeal,
                      inactiveTrackColor: t.borderSubtle,
                      thumbColor: t.petrolTeal,
                      overlayColor: t.petrolTeal.withValues(alpha: 0.14),
                    ),
                    child: Slider(
                      min: 0,
                      max: 50,
                      divisions: 10,
                      value: localDiscount.clamp(0, 50).toDouble(),
                      onChanged: (val) {
                        setSheetState(() {
                          localDiscount = val.round().clamp(0, 50);
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 18),
                  FolioBentoCard(
                    backgroundColor: t.surfaceElevated,
                    borderRadius: FolioMetrics.midRadius,
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                l10n.normalBolumUcreti,
                                style: FolioTypography.body(
                                  fontSize: 13,
                                  color: t.inkSecondary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              l10n.pricingCoinsApprox(
                                localPrice,
                                isTR
                                    ? '${readerPriceTL.toStringAsFixed(2)} ₺'
                                    : '\$${readerPriceUSD.toStringAsFixed(2)}',
                              ),
                              style: FolioTypography.mono(
                                fontSize: 12.5,
                                color: t.inkPrimary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                l10n.topluAlimdaBolumUcreti,
                                style: FolioTypography.body(
                                  fontSize: 13,
                                  color: t.inkSecondary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              l10n.pricingCoinsApproxTilde(
                                calculatedPricePerChapterWithDiscount,
                                isTR
                                    ? '${discountedPriceTL.toStringAsFixed(2)} ₺'
                                    : '\$${discountedPriceUSD.toStringAsFixed(2)}',
                              ),
                              style: FolioTypography.mono(
                                fontSize: 12.5,
                                color: t.petrolTeal,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 18),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                l10n.pricingNetPayoutLabel(
                                    (_economy.authorShare * 100).round()),
                                style: FolioTypography.body(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: t.inkPrimary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              l10n.pricingEarnedCoinsAmount(
                                _economy
                                    .authorEarnedCoinsForChapter(localPrice)
                                    .toStringAsFixed(2),
                                isTR
                                    ? '${_economy.authorNetTLForChapter(localPrice).toStringAsFixed(2)} ₺'
                                    : '\$${_economy.authorNetUSDForChapter(localPrice).toStringAsFixed(3)}',
                              ),
                              style: FolioTypography.mono(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                color: t.statusSuccess,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            l10n.pricingPayoutFootnote(
                              isTR
                                  ? '${_economy.netCoinPayoutTL.toStringAsFixed(2)} ₺'
                                  : '\$${_economy.netCoinPayoutUSD.toStringAsFixed(3)}',
                              isTR
                                  ? '${readerPriceTL.toStringAsFixed(2)} ₺'
                                  : '\$${readerPriceUSD.toStringAsFixed(2)}',
                            ),
                            style: FolioTypography.body(
                              fontSize: 11,
                              color: t.inkMuted,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  ],
                  const SizedBox(height: 22),
                  FolioTactileButton(
                    label: l10n.kaydetVeUygula,
                    variant: FolioButtonVariant.primaryCoral,
                    leadingIcon: Icons.check_rounded,
                    expanded: true,
                    height: 52,
                    onPressed: () async {
                      final safePrice = localPrice.clamp(minPrice, maxPrice);
                      final safeDiscount = localDiscount.clamp(0, 50);
                      final safeFree = localFreeChapters.clamp(0, 50);
                      try {
                        await _firestore.collection('stories').doc(storyId).update({
                          'isPaid': localIsPaid,
                          'freeChapters': safeFree,
                          'customChapterPrice': safePrice,
                          'buyAllDiscount': safeDiscount,
                        });
                        if (ctx.mounted) Navigator.pop(ctx);
                        if (mounted) {
                          final l10n = AppLocalizations.of(context)!;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(l10n.fiyatlandirmaGuncellendi),
                              backgroundColor: t.petrolTeal,
                            ),
                          );
                        }
                      } catch (e) {
                        if (mounted) {
                          final l10n = AppLocalizations.of(context)!;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(l10n.error(e.toString()))),
                          );
                        }
                      }
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ).whenComplete(() {
      Future.delayed(const Duration(milliseconds: 350), priceCtrl.dispose);
    });
  }
}
