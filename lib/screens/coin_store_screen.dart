import 'dart:async';
import 'dart:io' show Platform;
import 'dart:ui';
import 'package:flutter/material.dart';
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

class CoinStoreScreen extends ConsumerStatefulWidget {
  const CoinStoreScreen({super.key});

  @override
  ConsumerState<CoinStoreScreen> createState() => _CoinStoreScreenState();
}

class _CoinStoreScreenState extends ConsumerState<CoinStoreScreen> {
  StreamSubscription<List<PurchaseDetails>>? _subscription;

  bool get isLocalUser =>
      WidgetsBinding.instance.platformDispatcher.locale.countryCode == 'TR';
  String get currencySym => isLocalUser ? "₺" : "\$";
  bool get isApplePlatform => !kIsWeb && (Platform.isIOS || Platform.isMacOS);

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

        await FirebaseFunctions.instance.httpsCallable('verifySubscription').call({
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

      final result = await FirebaseFunctions.instance.httpsCallable('buyCoins').call({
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
                l10n.localeName == 'tr'
                    ? "Satın alımlar taranıyor ve kontrol ediliyor..."
                    : "Checking for active purchases...",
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

    if (kIsWeb) {
      return Scaffold(
        backgroundColor: isDark ? const Color(0xFF0D0D1A) : Colors.grey.shade50,
        appBar: AppBar(
          title: Text(l10n.codexStore,
              style: GoogleFonts.outfit(fontWeight: FontWeight.w800)),
        ),
        body: Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 40),
                padding: const EdgeInsets.all(40),
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.05)
                      : Colors.white.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.08)
                        : Colors.black.withValues(alpha: 0.05),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.shopping_bag_outlined,
                        size: 64, color: Colors.orange.withValues(alpha: 0.4)),
                    const SizedBox(height: 20),
                    Text(
                      l10n.webPaymentNotSupported,
                      style: GoogleFonts.outfit(
                          fontSize: 18, fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      l10n.useMobileForCoins,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.outfit(
                          color: Colors.grey, fontSize: 14),
                    ),
                  ],
                ),
              ),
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
      {'amount': 50, 'price': isLocalUser ? "₺29.99" : "\$1.99", 'id': 'coin_50'},
      {'amount': 100, 'price': isLocalUser ? "₺49.99" : "\$3.49", 'id': 'coin_100'},
      {'amount': 500, 'price': isLocalUser ? "₺199.99" : "\$14.99", 'id': 'coin_500'},
      {'amount': 1000, 'price': isLocalUser ? "₺349.99" : "\$24.99", 'id': 'coin_1000'},
    ];

    final storeBody = CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        // App Bar
        SliverAppBar(
          expandedHeight: 120,
          pinned: true,
          stretch: true,
          backgroundColor: isDark
              ? const Color(0xFF0D0D1A).withValues(alpha: 0.95)
              : Colors.white.withValues(alpha: 0.95),
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: isDark ? Colors.white : Colors.black87,
              size: 20,
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
          flexibleSpace: FlexibleSpaceBar(
            titlePadding: const EdgeInsets.only(left: 56, bottom: 14, right: 16),
            title: Text(
              l10n.codexStore,
              style: GoogleFonts.outfit(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            background: Stack(
              fit: StackFit.expand,
              children: [
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.orange.withValues(alpha: isDark ? 0.18 : 0.08),
                        Colors.amber.withValues(alpha: isDark ? 0.08 : 0.03),
                        isDark ? const Color(0xFF0D0D1A) : Colors.white,
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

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

        // Section Title: Jeton Paketleri
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
            child: Row(
              children: [
                Container(
                  width: 4,
                  height: 18,
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  (l10n.localeName == 'tr' ? "Jeton Paketleri" : "Coin Packages").toUpperCase(),
                  style: GoogleFonts.outfit(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.0,
                    color: isDark ? Colors.white70 : Colors.black87,
                  ),
                ),
                const Spacer(),
                Text(
                  l10n.localeName == 'tr' ? "Tek Seferlik" : "One-Time",
                  style: GoogleFonts.outfit(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white38 : Colors.black38,
                  ),
                ),
              ],
            ),
          ),
        ),

        // 3. Coin Packages Grid (VERTICAL CARDS - Zero Overflow)
        if (storeState.isLoading)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Center(child: CircularProgressIndicator()),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isDesktop ? 4 : 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: isDesktop ? 0.85 : 0.68,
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
                      isDark: isDark,
                      amount: amount,
                      priceLabel: priceStr,
                      onBuy: () {
                        final found = storeState.products
                            .where((p) => p.id == productId)
                            .firstOrNull;
                        if (found != null) {
                          storeNotifier.buyProduct(found);
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(l10n.storeConnectionFailed),
                              backgroundColor: Colors.orange,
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
      backgroundColor: isDark ? const Color(0xFF0D0D1A) : const Color(0xFFF8F9FA),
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

    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance.collection('users').doc(currentUser.uid).snapshots(),
      builder: (context, snapshot) {
        int userCoins = 0;
        if (snapshot.hasData && snapshot.data?.data() != null) {
          final data = snapshot.data!.data() as Map<String, dynamic>;
          userCoins = (data['codexCoins'] as num?)?.toInt() ?? 0;
        }

        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 14.0),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? [const Color(0xFF1E1B2E), const Color(0xFF141220)]
                  : [Colors.white, const Color(0xFFFFF9F0)],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.amber.withValues(alpha: isDark ? 0.3 : 0.4),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.amber.withValues(alpha: isDark ? 0.08 : 0.12),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFFB300), Color(0xFFFF6F00)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.orange.withValues(alpha: 0.35),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: const Icon(Icons.diamond_rounded, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.localeName == 'tr' ? "Mevcut Bakiyeniz" : "Current Balance",
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white60 : Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          "$userCoins",
                          style: GoogleFonts.outfit(
                            fontSize: 24,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -0.5,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          l10n.localeName == 'tr' ? "Codex Jeton" : "Codex Coins",
                          style: GoogleFonts.outfit(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFFFF9800),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (isPremium)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFFD700), Color(0xFFFFA000)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.amber.withValues(alpha: 0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.workspace_premium, size: 14, color: Colors.black87),
                      const SizedBox(width: 4),
                      Text(
                        "VIP",
                        style: GoogleFonts.outfit(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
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

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isPremium
              ? [const Color(0xFF1B4332), const Color(0xFF081C15)]
              : isDark
                  ? [const Color(0xFF2E190E), const Color(0xFF1C1014), const Color(0xFF131024)]
                  : [const Color(0xFFFFF3E0), const Color(0xFFFFE0B2), Colors.white],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isPremium
              ? Colors.greenAccent.withValues(alpha: 0.4)
              : Colors.amber.withValues(alpha: isDark ? 0.35 : 0.5),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: (isPremium ? Colors.green : Colors.orange).withValues(alpha: isDark ? 0.2 : 0.15),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isPremium
                          ? [Colors.greenAccent, Colors.teal]
                          : [const Color(0xFFFFD700), const Color(0xFFFF8C00)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: (isPremium ? Colors.green : Colors.amber).withValues(alpha: 0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(
                    isPremium ? Icons.verified : Icons.workspace_premium,
                    color: isPremium ? Colors.white : Colors.black87,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            "Codex Premium",
                            style: GoogleFonts.outfit(
                              color: isDark || isPremium ? Colors.white : Colors.black87,
                              fontWeight: FontWeight.w900,
                              fontSize: 20,
                              letterSpacing: -0.5,
                            ),
                          ),
                          const SizedBox(width: 8),
                          if (isPremium)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: Colors.greenAccent.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.greenAccent, width: 0.8),
                              ),
                              child: Text(
                                l10n.premiumActive.toUpperCase(),
                                style: GoogleFonts.outfit(
                                  color: Colors.greenAccent,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        isPremium && premiumState.premiumExpiryDate != null
                            ? l10n.premiumExpiryDate(_formatDate(premiumState.premiumExpiryDate!))
                            : (l10n.localeName == 'tr' ? "Ayrıcalıklı okuma ve AI deneyimi" : "Exclusive reading & AI experience"),
                        style: GoogleFonts.outfit(
                          color: isDark || isPremium ? Colors.white70 : Colors.black54,
                          fontSize: 12,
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
            _buildFeatureRow(Icons.block_rounded, l10n.premiumFeatureNoAds, isDark || isPremium),
            const SizedBox(height: 8),
            _buildFeatureRow(Icons.diamond_rounded, l10n.premiumFeatureMonthlyCoins, isDark || isPremium),
            const SizedBox(height: 8),
            _buildFeatureRow(Icons.verified_rounded, l10n.premiumFeatureBadge, isDark || isPremium),
            const SizedBox(height: 8),
            _buildFeatureRow(Icons.smart_toy_rounded, l10n.localeName == 'tr' ? "Codex AI Karakter Sohbeti" : "Codex AI Character Chat", isDark || isPremium),

            const SizedBox(height: 18),

            if (!isPremium) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.04),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.localeName == 'tr' ? "AYLIK ABONELİK" : "MONTHLY PASS",
                            style: GoogleFonts.outfit(
                              color: isDark ? Colors.amber.shade300 : Colors.amber.shade900,
                              fontWeight: FontWeight.w800,
                              fontSize: 10,
                              letterSpacing: 1.0,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            subscription?.price ?? (isLocalUser ? '139,00 ₺ / ay' : '\$7.90 / mo'),
                            style: GoogleFonts.outfit(
                              color: isDark ? Colors.white : Colors.black87,
                              fontWeight: FontWeight.w900,
                              fontSize: 18,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: storeState.isPurchasing
                          ? null
                          : () {
                              if (subscription != null) {
                                storeNotifier.purchaseSubscription();
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(l10n.storeConnectionFailed),
                                    backgroundColor: Colors.orange,
                                  ),
                                );
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFB300),
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: storeState.isPurchasing
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.black),
                            )
                          : Text(
                              l10n.purchaseButton,
                              style: GoogleFonts.outfit(
                                fontWeight: FontWeight.w800,
                                fontSize: 13,
                              ),
                            ),
                    ),
                  ],
                ),
              ),
            ] else
              Center(
                child: TextButton.icon(
                  onPressed: _handleRestorePurchases,
                  icon: const Icon(Icons.refresh_rounded, size: 16, color: Colors.white70),
                  label: Text(
                    l10n.restorePurchases,
                    style: GoogleFonts.outfit(color: Colors.white70, fontWeight: FontWeight.w600, fontSize: 13),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureRow(IconData icon, String text, bool isLightText) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Colors.amber.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(6),
          ),
          child: const Icon(Icons.check_rounded, color: Colors.amber, size: 14),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.outfit(
              color: isLightText ? Colors.white.withValues(alpha: 0.9) : Colors.black87,
              fontSize: 12.5,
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
    required bool isDark,
    required int amount,
    required String priceLabel,
    required VoidCallback onBuy,
  }) {
    final Color tierColor;
    final Color tierBg;
    final String tierBadge;
    final IconData tierIcon;

    if (amount >= 1000) {
      tierColor = const Color(0xFFB388FF); // Royal Amethyst
      tierBg = const Color(0xFF7C4DFF);
      tierBadge = "+%40 BONUS";
      tierIcon = Icons.auto_awesome_rounded;
    } else if (amount >= 500) {
      tierColor = const Color(0xFFFFB300); // Gold
      tierBg = const Color(0xFFFF8F00);
      tierBadge = "ÇOK SATAN";
      tierIcon = Icons.stars_rounded;
    } else if (amount >= 100) {
      tierColor = const Color(0xFF00E676); // Emerald
      tierBg = const Color(0xFF00C853);
      tierBadge = "POPÜLER";
      tierIcon = Icons.diamond_rounded;
    } else {
      tierColor = const Color(0xFF00E5FF); // Cyan
      tierBg = const Color(0xFF00B0FF);
      tierBadge = "BAŞLANGIÇ";
      tierIcon = Icons.diamond_outlined;
    }

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF161524) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: tierColor.withValues(alpha: isDark ? 0.25 : 0.35),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: tierColor.withValues(alpha: isDark ? 0.08 : 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Top Tier Badge
          Container(
            padding: const EdgeInsets.symmetric(vertical: 6),
            decoration: BoxDecoration(
              color: tierColor.withValues(alpha: isDark ? 0.15 : 0.12),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            ),
            child: Text(
              tierBadge,
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                color: isDark ? tierColor : tierBg,
                fontWeight: FontWeight.w800,
                fontSize: 10,
                letterSpacing: 0.8,
              ),
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Icon with soft glowing background
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        colors: [
                          tierColor.withValues(alpha: 0.28),
                          tierColor.withValues(alpha: 0.04),
                        ],
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Icon(tierIcon, color: tierColor, size: 28),
                    ),
                  ),

                  // Coin amount
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "$amount",
                        style: GoogleFonts.outfit(
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.5,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      Text(
                        "CODEX JETON",
                        style: GoogleFonts.outfit(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.6,
                          color: isDark ? Colors.white54 : Colors.black54,
                        ),
                      ),
                    ],
                  ),

                  // Price Button
                  SizedBox(
                    width: double.infinity,
                    height: 38,
                    child: ElevatedButton(
                      onPressed: onBuy,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: tierColor.withValues(alpha: isDark ? 0.2 : 0.12),
                        foregroundColor: isDark ? tierColor : tierBg,
                        elevation: 0,
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: BorderSide(color: tierColor.withValues(alpha: 0.5), width: 1),
                        ),
                      ),
                      child: Text(
                        priceLabel,
                        style: GoogleFonts.outfit(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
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
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.black.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.05),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                isApplePlatform ? Icons.apple : Icons.shop_two_rounded,
                size: 20,
                color: isApplePlatform ? (isDark ? Colors.white : Colors.black) : Colors.green,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  isApplePlatform ? "Apple App Store Güvencesi" : "Google Play Güvenli Ödeme",
                  style: GoogleFonts.outfit(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
              ),
              const Icon(Icons.verified_user_rounded, color: Colors.green, size: 16),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            l10n.localeName == 'tr'
                ? "Tüm ödeme işlemleri doğrudan Google Play / Apple Store üzerinden uçtan uca şifrelenmiş olarak gerçekleşir. Jetonlar satın alma anında hesabınıza otomatik tanımlanır."
                : "All payments are processed securely through Google Play / Apple Store. Coins are automatically credited to your account upon purchase.",
            style: GoogleFonts.outfit(
              fontSize: 11,
              height: 1.4,
              color: isDark ? Colors.white60 : Colors.black54,
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: TextButton.icon(
              onPressed: _handleRestorePurchases,
              icon: const Icon(Icons.restore_rounded, size: 16),
              label: Text(
                l10n.restorePurchases,
                style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.w600),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.localeName == 'tr'
                ? "Aylık Premium abonelik (1 Ay) süre bitiminden en az 24 saat önce iptal edilmezse otomatik olarak yenilenir. Mağaza hesap ayarlarından yönetilebilir."
                : "Monthly Premium subscription (1 Month) auto-renews unless cancelled at least 24 hours before the end of the current period. Manage in your store account settings.",
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              fontSize: 10.5,
              height: 1.4,
              color: isDark ? Colors.white38 : Colors.black45,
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
                  style: GoogleFonts.outfit(
                    fontSize: 11,
                    decoration: TextDecoration.underline,
                    color: isDark ? Colors.white60 : Colors.black54,
                  ),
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
                  style: GoogleFonts.outfit(
                    fontSize: 11,
                    decoration: TextDecoration.underline,
                    color: isDark ? Colors.white60 : Colors.black54,
                  ),
                ),
              ),
            ],
          ),
        ],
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
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF161522) : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          title,
          style: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 17),
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(
            child: Text(
              content,
              style: GoogleFonts.outfit(
                fontSize: 13,
                height: 1.5,
                color: isDark ? Colors.white70 : Colors.black87,
              ),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              closeLabel.toUpperCase(),
              style: GoogleFonts.outfit(fontWeight: FontWeight.w700, color: Colors.orange),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}';
  }
}
