import 'dart:async';
import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../providers/store_provider.dart';
import '../providers/premium_provider.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../services/notification_service.dart';
import '../services/user_session_stream.dart';

class CoinStoreScreen extends ConsumerStatefulWidget {
  final bool initialFocusPremium;
  const CoinStoreScreen({super.key, this.initialFocusPremium = false});

  @override
  ConsumerState<CoinStoreScreen> createState() => _CoinStoreScreenState();
}

class _CoinStoreScreenState extends ConsumerState<CoinStoreScreen> {
  StreamSubscription<List<PurchaseDetails>>? _subscription;

  bool get isLocalUser {
    final loc = WidgetsBinding.instance.platformDispatcher.locale;
    return loc.languageCode == 'tr' || loc.countryCode == 'TR';
  }
  String get currencySym => isLocalUser ? "₺" : "\$";
  bool get isApplePlatform => !kIsWeb && (Platform.isIOS || Platform.isMacOS);

  /// Keep store billing copy strictly platform-specific (App Store Guideline 2.3.10).
  String _platformSecurityDescription(String raw) {
    if (isApplePlatform) {
      return raw.replaceAll(
        RegExp(r'Google\s+Play\s*/\s*', caseSensitive: false),
        '',
      );
    }
    return raw.replaceAll(
      RegExp(
        r'\s*/\s*(?:Apple(?:\s+App)?\s*(?:Store|스토어)|ಆಪಲ್\s*ಸ್ಟೋರ್|ਐਪਲ\s*ਸਟੋਰ|ایپل\s*اسٹور)',
        caseSensitive: false,
      ),
      '',
    );
  }

  @override
  void initState() {
    super.initState();
    if (!kIsWeb) {
      final purchaseUpdated = InAppPurchase.instance.purchaseStream;
      _subscription = purchaseUpdated.listen(
        (purchaseDetailsList) {
          _listenToPurchaseUpdated(purchaseDetailsList);
        },
        onDone: () {
          _subscription?.cancel();
        },
        onError: (error) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("${AppLocalizations.of(context)!.paymentError}: $error")),
            );
          }
        },
      );
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  Future<void> _listenToPurchaseUpdated(List<PurchaseDetails> purchaseDetailsList) async {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;

    for (final PurchaseDetails purchaseDetails in purchaseDetailsList) {
      if (purchaseDetails.status == PurchaseStatus.pending) {
        // Pending status
      } else {
        if (purchaseDetails.status == PurchaseStatus.error) {
          ref.read(storeProvider.notifier).resetPurchasingState();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.paymentFailed),
              backgroundColor: Colors.red,
            ),
          );
        } else if (purchaseDetails.status == PurchaseStatus.canceled) {
          ref.read(storeProvider.notifier).resetPurchasingState();
          if (purchaseDetails.pendingCompletePurchase) {
            await InAppPurchase.instance.completePurchase(purchaseDetails);
          }
        } else if (purchaseDetails.status == PurchaseStatus.purchased ||
            purchaseDetails.status == PurchaseStatus.restored) {
          final delivered = await _deliverProduct(purchaseDetails);
          if (delivered && purchaseDetails.pendingCompletePurchase) {
            await InAppPurchase.instance.completePurchase(purchaseDetails);
          }
        }
      }
    }
  }

  Future<bool> _deliverProduct(PurchaseDetails purchaseDetails) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return false;
    final l10n = AppLocalizations.of(context)!;

    // Check if this is a subscription purchase
    if (purchaseDetails.productID == 'codex_premium_monthly') {
      try {
        String? token = await user.getIdToken(true);
        if (token == null) throw Exception(l10n.tokenError);

        await FirebaseFunctions.instanceFor(region: 'us-central1')
            .httpsCallable('verifySubscription')
            .call({
          'purchaseToken': purchaseDetails.verificationData.serverVerificationData,
          'productId': purchaseDetails.productID,
          'platform': isApplePlatform ? 'ios' : 'android',
        });

        ref.read(storeProvider.notifier).resetPurchasingState();
        ref.read(premiumProvider.notifier).checkPremiumStatus();

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.premiumActivated),
              backgroundColor: Colors.green,
            ),
          );

          await NotificationService.sendInAppNotification(
            targetUserId: user.uid,
            title: l10n.premiumActiveTitle,
            body: l10n.premiumActiveBody,
            type: "system",
            allowSelfNotification: true,
          );
        }
        return true;
      } catch (e) {
        ref.read(storeProvider.notifier).resetPurchasingState();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.error(e.toString()))),
          );
        }
        return false;
      }
    }

    // Handle coin package purchase
    final parts = purchaseDetails.productID.split('_');
    int coinAmount = parts.length > 1 ? (int.tryParse(parts.last) ?? 0) : 0;

    if (coinAmount == 0) return false;

    try {
      String? token = await user.getIdToken(true);
      if (token == null) throw Exception(l10n.tokenError);

      final result = await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('buyCoins')
          .call({
        'purchaseToken': purchaseDetails.verificationData.serverVerificationData,
        'productId': purchaseDetails.productID,
        'platform': isApplePlatform ? 'ios' : 'android',
      });

      if (result.data['success'] == true) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.coinsLoadedSuccess(coinAmount)),
              backgroundColor: Colors.green,
            ),
          );

          await NotificationService.sendInAppNotification(
            targetUserId: user.uid,
            title: l10n.coinsLoadedTitle,
            body: l10n.coinsLoadedBody(coinAmount),
            type: "system",
            allowSelfNotification: true,
          );
        }
        return true;
      }
      return false;
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.error(e.toString()))),
        );
      }
      return false;
    }
  }

  Future<void> _handleRestorePurchases() async {
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                l10n.coinStoreCheckingPurchases,
              ),
            ),
          ],
        ),
        duration: const Duration(seconds: 4),
        backgroundColor: const Color(0xFF1E1B2E),
      ),
    );

    try {
      await ref.read(premiumProvider.notifier).restorePurchases();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.error(e.toString())),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final codex = CodexTokens.of(context);
    if (kIsWeb) {
      return Scaffold(
        backgroundColor: codex.bgCanvas,
        appBar: AppBar(
          title: Text(l10n.codexStore,
              style: GoogleFonts.outfit(fontWeight: FontWeight.w800)),
        ),
        body: Center(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 40),
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: codex.surfaceCard,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: codex.borderSubtle),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.shopping_bag_outlined,
                    size: 64, color: codex.accentPrimary.withValues(alpha: 0.6)),
                const SizedBox(height: 20),
                Text(
                  l10n.webPaymentNotSupported,
                  style: GoogleFonts.outfit(
                      fontSize: 18, fontWeight: FontWeight.w700, color: codex.textPrimary),
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.useMobileForCoins,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                      color: codex.textSecondary, fontSize: 14),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final storeState = ref.watch(storeProvider);
    final storeNotifier = ref.read(storeProvider.notifier);
    final premiumState = ref.watch(premiumProvider);
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = kIsWeb || screenWidth >= 900;

    final defaultPackages = [
      {'amount': 50, 'price': isLocalUser ? "₺149,99" : "\$12.49", 'id': 'coin_50'},
      {'amount': 100, 'price': isLocalUser ? "₺284,99" : "\$23.99", 'id': 'coin_100'},
      {'amount': 500, 'price': isLocalUser ? "₺1.349,99" : "\$112.49", 'id': 'coin_500'},
      {'amount': 1000, 'price': isLocalUser ? "₺2.549,99" : "\$209.99", 'id': 'coin_1000'},
    ];

    final t = context.folio;
    final storeBody = CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        // App Bar
        SliverAppBar(
          expandedHeight: 112,
          pinned: true,
          stretch: true,
          backgroundColor: t.bgCanvas,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          leadingWidth: 58,
          leading: Padding(
            padding: const EdgeInsets.only(left: 14, top: 8, bottom: 8),
            child: FolioIconButton(
              icon: Icons.arrow_back_rounded,
              size: 40,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          flexibleSpace: FlexibleSpaceBar(
            titlePadding: const EdgeInsetsDirectional.only(
              start: 64,
              bottom: 14,
              end: 16,
            ),
            title: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: FolioMonoBadge(
                    label: folioUpper(context, l10n.codexStore),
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
            background: Container(color: t.bgCanvas),
          ),
        ),

        if (widget.initialFocusPremium) ...[
          // 1. VIP Codex Premium Subscription Card (Prioritized)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 8.0),
              child: _buildPremiumCard(
                context,
                l10n,
                storeState,
                storeNotifier,
                premiumState,
                isDark,
              ),
            ),
          ),
          // 2. Current Coin Balance Header
          SliverToBoxAdapter(
            child: _buildUserBalanceCard(context, isDark, premiumState.isActive, l10n),
          ),
        ] else ...[
          // 1. Current Coin Balance Header
          SliverToBoxAdapter(
            child: _buildUserBalanceCard(context, isDark, premiumState.isActive, l10n),
          ),
          // 2. VIP Codex Premium Subscription Card
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: _buildPremiumCard(
                context,
                l10n,
                storeState,
                storeNotifier,
                premiumState,
                isDark,
              ),
            ),
          ),
        ],

        // Section Title: Jeton Paketleri
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
            child: Row(
              children: [
                Expanded(
                  child: FolioSectionHeader(
                    title: l10n.jetonPaketleri,
                    padding: EdgeInsets.zero,
                  ),
                ),
                const SizedBox(width: 8),
                FolioMonoBadge(
                  label: folioUpper(
                    context,
                    l10n.coinStoreOneTime,
                  ),
                  backgroundColor: t.surfaceElevated,
                  textColor: t.inkMuted,
                  borderColor: t.borderSubtle,
                ),
              ],
            ),
          ),
        ),

        // 3. Coin Packages Grid (VERTICAL CARDS - Zero Overflow)
        if (storeState.isLoading)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: WalletSkeleton(),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isDesktop ? 4 : 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: isDesktop ? 0.72 : 0.61,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final coinProducts = storeState.products
                      .where((p) => p.id.startsWith('coin_'))
                      .toList()
                    ..sort((a, b) {
                      final aAmount = int.tryParse(a.id.replaceAll('coin_', '')) ?? 0;
                      final bAmount = int.tryParse(b.id.replaceAll('coin_', '')) ?? 0;
                      return aAmount.compareTo(bAmount);
                    });

                  if (coinProducts.isNotEmpty && index < coinProducts.length) {
                    final product = coinProducts[index];
                    final int amount = int.tryParse(product.id.replaceAll('coin_', '')) ?? 0;

                    return _buildCoinCard(
                      context: context,
                      l10n: l10n,
                      isDark: isDark,
                      amount: amount,
                      priceLabel: product.price,
                      onBuy: () => storeNotifier.buyProduct(product),
                    );
                  } else {
                    // Fallback package display
                    if (index >= defaultPackages.length) return const SizedBox.shrink();
                    final pkg = defaultPackages[index];
                    final amount = pkg['amount'] as int;
                    final priceStr = pkg['price'] as String;
                    final productId = pkg['id'] as String;

                    return _buildCoinCard(
                      context: context,
                      l10n: l10n,
                      isDark: isDark,
                      amount: amount,
                      priceLabel: priceStr,
                      onBuy: () async {
                        var found = storeState.products
                            .where((p) => p.id == productId)
                            .firstOrNull;
                        if (found == null) {
                          await storeNotifier.reloadProducts();
                          if (!context.mounted) return;
                          found = ref
                              .read(storeProvider)
                              .products
                              .where((p) => p.id == productId)
                              .firstOrNull;
                        }
                        if (found != null) {
                          storeNotifier.buyProduct(found);
                        } else if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(l10n.storeConnectionFailed),
                              backgroundColor: t.signalCoral,
                            ),
                          );
                        }
                      },
                    );
                  }
                },
                childCount: storeState.products.where((p) => p.id.startsWith('coin_')).isNotEmpty
                    ? storeState.products.where((p) => p.id.startsWith('coin_')).length
                    : defaultPackages.length,
              ),
            ),
          ),

        // 4. Platform Security & Trust Section
        SliverToBoxAdapter(
          child: _buildTrustInfoSection(context, isDark, l10n),
        ),

        const SliverToBoxAdapter(
          child: SizedBox(height: 40),
        ),
      ],
    );

    return Scaffold(
      backgroundColor: t.bgCanvas,
      body: isDesktop
          ? Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 960),
                child: storeBody,
              ),
            )
          : storeBody,
    );
  }

  /// 1. Current Coin Balance Card
  Widget _buildUserBalanceCard(
    BuildContext context,
    bool isDark,
    bool isPremium,
    AppLocalizations l10n,
  ) {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) return const SizedBox.shrink();
    final t = context.folio;

    return StreamBuilder<DocumentSnapshot>(
      stream: UserSessionStream.instance.streamFor(currentUser.uid),
      builder: (context, snapshot) {
        int paidCoins = 0;
        int bonusCoins = 0;
        if (snapshot.hasData && snapshot.data?.data() != null) {
          final data = snapshot.data!.data() as Map<String, dynamic>;
          paidCoins = (data['codexCoins'] as num?)?.toInt() ?? 0;
          bonusCoins = (data['bonusCoins'] as num?)?.toInt() ?? 0;
        }
        final int userCoins = paidCoins + bonusCoins;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: FolioBentoCard(
            padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 16.0),
            child: Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0E1017),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: const Color(0xFFF97316).withValues(alpha: 0.45),
                      width: 1.2,
                    ),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset(
                    'assets/images/store/codex_balance.png',
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        folioUpper(context, l10n.coinStoreCurrentBalance),
                        style: FolioTypography.mono(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.0,
                          color: t.inkMuted,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            "$userCoins",
                            style: FolioTypography.display(
                              fontSize: 26,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -0.6,
                              color: t.inkPrimary,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            l10n.codexCoin,
                            style: FolioTypography.mono(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: t.signalCoral,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (isPremium)
                  FolioMonoBadge(
                    label: 'VIP',
                    icon: Icons.workspace_premium,
                    backgroundColor: t.contrastBlock,
                    textColor: t.contrastInk,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// 2. VIP Codex Premium Card
  Widget _buildPremiumCard(
    BuildContext context,
    AppLocalizations l10n,
    StoreState storeState,
    Store storeNotifier,
    PremiumState premiumState,
    bool isDark,
  ) {
    final isPremium = premiumState.isActive;
    final subscription = storeState.subscriptionProduct;
    final t = context.folio;
    final accent = isPremium ? t.statusSuccess : t.signalCoral;

    return Container(
      decoration: BoxDecoration(
        color: t.contrastBlock,
        borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
        border: Border.all(
          color: accent.withValues(alpha: 0.45),
          width: 1.2,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            right: -24,
            top: -24,
            child: Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: accent.withValues(alpha: 0.22),
                  width: 14,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: const Color(0xFF0E1017),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: const Color(0xFFF59E0B).withValues(alpha: 0.5),
                          width: 1.2,
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Image.asset(
                        'assets/images/store/codex_premium.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  "Codex Premium",
                                  overflow: TextOverflow.ellipsis,
                                  style: FolioTypography.display(
                                    color: t.contrastInk,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 20,
                                    letterSpacing: -0.4,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              if (isPremium)
                                FolioMonoBadge(
                                  label: folioUpper(context, l10n.premiumActive),
                                  backgroundColor:
                                      t.statusSuccess.withValues(alpha: 0.2),
                                  textColor: t.statusSuccess,
                                  borderColor:
                                      t.statusSuccess.withValues(alpha: 0.4),
                                ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text(
                            isPremium && premiumState.premiumExpiryDate != null
                                ? l10n.premiumExpiryDate(
                                    _formatDate(premiumState.premiumExpiryDate!),
                                  )
                                : l10n.coinStorePremiumSubtitle,
                            style: FolioTypography.body(
                              color: t.contrastInk.withValues(alpha: 0.72),
                              fontSize: 12.5,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),

                // Feature rows
                _buildFeatureRow(Icons.block_rounded, l10n.premiumFeatureNoAds, true),
                const SizedBox(height: 8),
                _buildFeatureRow(Icons.diamond_rounded, l10n.premiumFeatureMonthlyCoins, true),
                const SizedBox(height: 8),
                _buildFeatureRow(Icons.verified_rounded, l10n.premiumFeatureBadge, true),
                const SizedBox(height: 8),
                _buildFeatureRow(
                  Icons.smart_toy_rounded,
                  l10n.coinStoreAiCharChatFeature,
                  true,
                ),

                const SizedBox(height: 18),

                if (!isPremium) ...[
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: t.contrastInk.withValues(alpha: 0.06),
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.midRadius),
                      border: Border.all(
                        color: t.contrastInk.withValues(alpha: 0.12),
                        width: FolioMetrics.hairline,
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.coinStoreMonthlyPassUpper,
                                style: FolioTypography.mono(
                                  color: t.signalCoral,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 10,
                                  letterSpacing: 1.0,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                subscription?.price ??
                                    (storeState.isLoading
                                        ? l10n.coinStoreLoadingPrice
                                        : l10n.coinStorePriceUnavailable),
                                style: FolioTypography.display(
                                  color: t.contrastInk,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 18,
                                  letterSpacing: -0.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        FolioTactileButton(
                          label: l10n.purchaseButton,
                          height: 44,
                          variant: FolioButtonVariant.primaryCoral,
                          phase: storeState.isPurchasing
                              ? FolioButtonPhase.loading
                              : FolioButtonPhase.idle,
                          onPressed: storeState.isPurchasing
                              ? null
                              : () async {
                                  if (subscription != null) {
                                    storeNotifier.purchaseSubscription();
                                    return;
                                  }
                                  await storeNotifier.reloadProducts();
                                  if (!context.mounted) return;
                                  final refreshedSub = ref
                                      .read(storeProvider)
                                      .subscriptionProduct;
                                  if (refreshedSub != null) {
                                    storeNotifier.purchaseSubscription();
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(l10n.storeConnectionFailed),
                                        backgroundColor: t.signalCoral,
                                      ),
                                    );
                                  }
                                },
                        ),
                      ],
                    ),
                  ),
                ] else
                  Center(
                    child: TextButton.icon(
                      onPressed: _handleRestorePurchases,
                      icon: Icon(
                        Icons.refresh_rounded,
                        size: 16,
                        color: t.contrastInk.withValues(alpha: 0.78),
                      ),
                      label: Text(
                        l10n.restorePurchases,
                        style: FolioTypography.body(
                          color: t.contrastInk.withValues(alpha: 0.78),
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureRow(IconData icon, String text, bool isLightText) {
    final t = context.folio;
    return Row(
      children: [
        Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            color: t.signalCoral.withValues(alpha: 0.16),
            borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
          ),
          child: Icon(Icons.check_rounded, color: t.signalCoral, size: 14),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: FolioTypography.body(
              color: t.contrastInk.withValues(alpha: 0.9),
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  /// 3. Vertical Coin Card (Zero Overflow Guaranteed)
  Widget _buildCoinCard({
    required BuildContext context,
    required AppLocalizations l10n,
    required bool isDark,
    required int amount,
    required String priceLabel,
    required VoidCallback onBuy,
  }) {
    final t = context.folio;
    final Color tierColor;
    final String tierBadge;
    final String tierAsset;
    final String tierDesc;

    if (amount >= 1000) {
      tierColor = t.signalCoral;
      tierBadge = 'VIP • -15%';
      tierAsset = 'assets/images/store/coin_1000.png';
      tierDesc = l10n.storePackDesc1000;
    } else if (amount >= 500) {
      tierColor = const Color(0xFFD97706);
      tierBadge = '${folioUpper(context, l10n.bestSeller)} • -10%';
      tierAsset = 'assets/images/store/coin_500.png';
      tierDesc = l10n.storePackDesc500;
    } else if (amount >= 100) {
      tierColor = t.statusSuccess;
      tierBadge = '${folioUpper(context, l10n.populer)} • -5%';
      tierAsset = 'assets/images/store/coin_100.png';
      tierDesc = l10n.storePackDesc100;
    } else {
      tierColor = t.inkSecondary;
      tierBadge = l10n.coinStoreStarterBadge;
      tierAsset = 'assets/images/store/coin_50.png';
      tierDesc = l10n.storePackDesc50;
    }

    return Container(
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
        border: Border.all(
          color: amount >= 500
              ? tierColor.withValues(alpha: 0.45)
              : t.borderSubtle,
          width: amount >= 500 ? 1.2 : FolioMetrics.hairline,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Top Tier Badge
          Container(
            padding: const EdgeInsets.symmetric(vertical: 7),
            decoration: BoxDecoration(
              color: tierColor.withValues(alpha: 0.1),
              border: Border(
                bottom: BorderSide(
                  color: t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
            ),
            child: Text(
              tierBadge,
              textAlign: TextAlign.center,
              style: FolioTypography.mono(
                color: tierColor,
                fontWeight: FontWeight.w800,
                fontSize: 10,
                letterSpacing: 0.9,
              ),
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    width: 78,
                    height: 78,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0E1017),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: tierColor.withValues(alpha: 0.48),
                        width: 1.2,
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(
                      tierAsset,
                      fit: BoxFit.cover,
                    ),
                  ),

                  // Coin amount + localized pack description
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "$amount",
                        style: FolioTypography.display(
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.4,
                          color: t.inkPrimary,
                        ),
                      ),
                      Text(
                        l10n.coinStoreUnitLabel,
                        style: FolioTypography.mono(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.7,
                          color: t.signalCoral,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        tierDesc,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: FolioTypography.body(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w400,
                          height: 1.3,
                          color: t.inkSecondary,
                        ),
                      ),
                    ],
                  ),

                  // Price Button
                  FolioTactileButton(
                    label: priceLabel,
                    expanded: true,
                    height: 38,
                    padding: EdgeInsets.zero,
                    variant: amount >= 1000
                        ? FolioButtonVariant.primaryCoral
                        : FolioButtonVariant.contrastSolid,
                    onPressed: onBuy,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 4. Platform Security & Restore Section
  Widget _buildTrustInfoSection(BuildContext context, bool isDark, AppLocalizations l10n) {
    final t = context.folio;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
      child: FolioBentoCard(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          children: [
          Row(
            children: [
              Icon(
                isApplePlatform ? Icons.apple : Icons.shop_two_rounded,
                size: 20,
                color: isApplePlatform ? t.inkPrimary : t.statusSuccess,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  isApplePlatform ? l10n.coinStoreAppleTrust : l10n.coinStorePlayTrust,
                  style: FolioTypography.display(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: t.inkPrimary,
                  ),
                ),
              ),
              Icon(Icons.verified_user_rounded, color: t.statusSuccess, size: 17),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            _platformSecurityDescription(l10n.coinStoreSecurityDesc),
            style: FolioTypography.body(
              fontSize: 11.5,
              height: 1.45,
              color: t.inkSecondary,
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: TextButton.icon(
              onPressed: _handleRestorePurchases,
              icon: Icon(Icons.restore_rounded, size: 16, color: t.signalCoral),
              label: Text(
                l10n.restorePurchases,
                style: FolioTypography.body(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: t.signalCoral,
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.coinStoreAutoRenewNote,
            textAlign: TextAlign.center,
            style: FolioTypography.body(
              fontSize: 10.5,
              height: 1.4,
              color: t.inkMuted,
            ),
          ),
          const SizedBox(height: 6),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 12,
            children: [
              TextButton(
                onPressed: () => _showLegalDialog(
                  context,
                  isDark,
                  l10n.privacyPolicyTitle,
                  l10n.privacyPolicyContent,
                  l10n.close,
                ),
                child: Text(
                  l10n.privacyPolicyTitle,
                  style: FolioTypography.body(
                    fontSize: 11,
                    color: t.inkSecondary,
                  ).copyWith(decoration: TextDecoration.underline),
                ),
              ),
              TextButton(
                onPressed: () => _showLegalDialog(
                  context,
                  isDark,
                  l10n.termsOfUseTitle,
                  l10n.termsOfUseContent,
                  l10n.close,
                ),
                child: Text(
                  l10n.termsOfUseTitle,
                  style: FolioTypography.body(
                    fontSize: 11,
                    color: t.inkSecondary,
                  ).copyWith(decoration: TextDecoration.underline),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
    );
  }

  void _showLegalDialog(
    BuildContext context,
    bool isDark,
    String title,
    String content,
    String closeLabel,
  ) {
    final t = context.folio;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        title: Text(
          title,
          style: FolioTypography.display(
            fontWeight: FontWeight.w800,
            fontSize: 17,
            color: t.inkPrimary,
          ),
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(
            child: Text(
              content,
              style: FolioTypography.body(
                fontSize: 13.5,
                height: 1.55,
                color: t.inkSecondary,
              ),
            ),
          ),
        ),
        actions: [
          FolioTactileButton(
            label: closeLabel.toUpperCase(),
            height: 38,
            variant: FolioButtonVariant.tonalSurface,
            onPressed: () => Navigator.pop(ctx),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}';
  }
}
