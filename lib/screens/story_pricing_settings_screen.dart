import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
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

  @override
  Widget build(BuildContext context) {
    final user = _auth.currentUser;
    final l10n = AppLocalizations.of(context)!;
    final bool isTurkish = Localizations.localeOf(context).languageCode == 'tr';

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
            return _buildEmptyState(context, isTurkish);
          }

          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 32),
            physics: const BouncingScrollPhysics(),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final doc = docs[index];
              final data = doc.data() as Map<String, dynamic>;
              final String storyId = doc.id;
              final String title = data['title'] ?? 'Untitled';
              final String? coverUrl = data['coverUrl'];
              final int chapterPrice = data['customChapterPrice'] ?? 5;
              final int discount = data['buyAllDiscount'] ?? 20;

              return _buildStoryPricingCard(
                context: context,
                storyId: storyId,
                title: title,
                coverUrl: coverUrl,
                chapterPrice: chapterPrice,
                discount: discount,
                isTurkish: isTurkish,
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, bool isTurkish) {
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
                  isTurkish ? 'Orijinal Katalog' : 'Original Catalog',
                ),
                backgroundColor: t.surfaceElevated,
                textColor: t.inkMuted,
                borderColor: t.borderSubtle,
              ),
              const SizedBox(height: 12),
              Text(
                isTurkish ? 'Premium Eseriniz Bulunmuyor' : 'No Premium Stories Yet',
                textAlign: TextAlign.center,
                style: FolioTypography.display(
                  fontSize: 20,
                  color: t.inkPrimary,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                isTurkish
                    ? 'Fiyatlandırma ayarlarını düzenlemek için öncelikle yazar portalından ücretli bir orijinal eser yayınlamış olmalısınız.'
                    : 'To configure custom pricing, you must first publish a paid original story from the writer portal.',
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
    required int chapterPrice,
    required int discount,
    required bool isTurkish,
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
          currentPrice: chapterPrice,
          currentDiscount: discount,
          isTurkish: isTurkish,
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
                    children: [
                      FolioMonoBadge(
                        icon: Icons.offline_bolt_rounded,
                        label: isTurkish
                            ? '$chapterPrice COIN / BÖLÜM'
                            : '$chapterPrice COINS / CH',
                        backgroundColor: t.signalCoral.withValues(alpha: 0.12),
                        textColor: t.signalCoral,
                        borderColor: t.signalCoral.withValues(alpha: 0.28),
                      ),
                      FolioMonoBadge(
                        icon: Icons.percent_rounded,
                        label: isTurkish
                            ? '%$discount TOPLU İNDİRİM'
                            : '%$discount BULK',
                        backgroundColor: t.petrolTeal.withValues(alpha: 0.12),
                        textColor: t.petrolTeal,
                        borderColor: t.petrolTeal.withValues(alpha: 0.28),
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
    required int currentPrice,
    required int currentDiscount,
    required bool isTurkish,
  }) {
    int localPrice = currentPrice;
    int localDiscount = currentDiscount;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (sheetCtx, setSheetState) {
          final t = sheetCtx.folio;
          final int calculatedPricePerChapterWithDiscount =
              (localPrice * (1.0 - (localDiscount / 100.0))).round();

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
                    isTurkish ? 'Eser Ücretlendirmesi' : 'Story Pricing',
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
                const SizedBox(height: 22),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isTurkish ? 'Bölüm Başına Ücret' : 'Price per Chapter',
                      style: FolioTypography.body(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: t.inkPrimary,
                      ),
                    ),
                    FolioMonoBadge(
                      label: isTurkish ? '$localPrice COIN' : '$localPrice COINS',
                      backgroundColor: t.signalCoral.withValues(alpha: 0.12),
                      textColor: t.signalCoral,
                      borderColor: t.signalCoral.withValues(alpha: 0.3),
                      fontSize: 12,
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
                    min: 1,
                    max: 50,
                    divisions: 49,
                    value: localPrice.toDouble(),
                    onChanged: (val) {
                      setSheetState(() {
                        localPrice = val.round();
                      });
                    },
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isTurkish ? 'Toplu Alım İndirimi (Tüm Kitap)' : 'Bulk Discount (Full Book)',
                      style: FolioTypography.body(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: t.inkPrimary,
                      ),
                    ),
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
                    value: localDiscount.toDouble(),
                    onChanged: (val) {
                      setSheetState(() {
                        localDiscount = val.round();
                      });
                    },
                  ),
                ),
                const SizedBox(height: 20),
                FolioBentoCard(
                  backgroundColor: t.surfaceElevated,
                  borderRadius: FolioMetrics.midRadius,
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            isTurkish ? 'Normal Bölüm Ücreti' : 'Chapter Price',
                            style: FolioTypography.body(
                              fontSize: 13,
                              color: t.inkSecondary,
                            ),
                          ),
                          Text(
                            isTurkish ? '$localPrice Coin' : '$localPrice Coins',
                            style: FolioTypography.mono(
                              fontSize: 13,
                              color: t.inkPrimary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            isTurkish ? 'Toplu Alımda Bölüm Ücreti' : 'Effective Price with Discount',
                            style: FolioTypography.body(
                              fontSize: 13,
                              color: t.inkSecondary,
                            ),
                          ),
                          Text(
                            isTurkish
                                ? '~$calculatedPricePerChapterWithDiscount Coin'
                                : '~$calculatedPricePerChapterWithDiscount Coins',
                            style: FolioTypography.mono(
                              fontSize: 13,
                              color: t.petrolTeal,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                FolioTactileButton(
                  label: isTurkish ? 'KAYDET VE UYGULA' : 'SAVE AND APPLY',
                  variant: FolioButtonVariant.primaryCoral,
                  leadingIcon: Icons.check_rounded,
                  expanded: true,
                  height: 52,
                  onPressed: () async {
                    Navigator.pop(ctx);
                    _showSavingProgress();
                    try {
                      await _firestore.collection('stories').doc(storyId).update({
                        'customChapterPrice': localPrice,
                        'buyAllDiscount': localDiscount,
                      });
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
          );
        },
      ),
    );
  }

  void _showSavingProgress() {
    final t = context.folio;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => Center(
        child: CircularProgressIndicator(color: t.signalCoral),
      ),
    );
    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) Navigator.pop(context);
    });
  }
}
