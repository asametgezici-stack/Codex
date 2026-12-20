import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'store_provider.g.dart';

class StoreState {
  final List<ProductDetails> products;
  final bool isStoreAvailable;
  final bool isLoading;
  final bool isPurchasing;

  StoreState({
    this.products = const [],
    this.isStoreAvailable = false,
    this.isLoading = true,
    this.isPurchasing = false,
  });

  StoreState copyWith({
    List<ProductDetails>? products,
    bool? isStoreAvailable,
    bool? isLoading,
    bool? isPurchasing,
  }) {
    return StoreState(
      products: products ?? this.products,
      isStoreAvailable: isStoreAvailable ?? this.isStoreAvailable,
      isLoading: isLoading ?? this.isLoading,
      isPurchasing: isPurchasing ?? this.isPurchasing,
    );
  }

  /// Get subscription product
  ProductDetails? get subscriptionProduct {
    try {
      return products.firstWhere((p) => p.id == 'codex_premium_monthly');
    } catch (_) {
      return null;
    }
  }

  /// Get coin packages (non-subscription products)
  List<ProductDetails> get coinPackages {
    return products.where((p) => p.id != 'codex_premium_monthly').toList();
  }
}

@Riverpod(keepAlive: true)
class Store extends _$Store {
  // In-app purchases enabled for Google Play and Apple App Store
  static const bool purchasesEnabled = true;
  final InAppPurchase _inAppPurchase = InAppPurchase.instance;
  
  /// All product IDs including subscription and coin packages
  static const Set<String> _productIds = {
    'coin_50',
    'coin_100',
    'coin_500',
    'coin_1000',
    'codex_premium_monthly',
  };

  @override
  StoreState build() {
    if (!kIsWeb) {
      _initializeStore();
    } else {
      return StoreState(isLoading: false);
    }
    return StoreState();
  }

  Future<void> _initializeStore({int attempt = 1}) async {
    final bool isAvailable = await _inAppPurchase.isAvailable();
    if (!isAvailable) {
      state = state.copyWith(isStoreAvailable: false, isLoading: false);
      return;
    }

    final ProductDetailsResponse response =
        await _inAppPurchase.queryProductDetails(_productIds);

    if (response.error != null) {
      debugPrint("Store query error (attempt $attempt): ${response.error}");
    }
    if (response.notFoundIDs.isNotEmpty) {
      debugPrint("Store notFoundIDs (attempt $attempt): ${response.notFoundIDs}");
    }

    state = state.copyWith(
      isStoreAvailable: true,
      products: response.productDetails,
      isLoading: false,
    );

    // Retry once automatically if StoreKit returned an incomplete product list
    // (common transient state on cold sandbox launch).
    final missingSub = !response.productDetails
        .any((p) => p.id == 'codex_premium_monthly');
    if (attempt == 1 && (response.productDetails.isEmpty || missingSub)) {
      await Future<void>.delayed(const Duration(milliseconds: 1500));
      if (!ref.mounted) return;
      await _initializeStore(attempt: 2);
    }
  }

  /// Manually reload store product catalog from App Store / Google Play
  Future<void> reloadProducts() async {
    if (kIsWeb) return;
    state = state.copyWith(isLoading: true);
    await _initializeStore(attempt: 2);
  }

  /// Buy a consumable coin package
  void buyProduct(ProductDetails product) {
    if (!purchasesEnabled) return;
    final PurchaseParam purchaseParam = PurchaseParam(productDetails: product);
    _inAppPurchase.buyConsumable(purchaseParam: purchaseParam);
  }

  /// Purchase premium subscription
  void purchaseSubscription() {
    if (!purchasesEnabled) return;
    final subscription = state.subscriptionProduct;
    if (subscription == null) {
      debugPrint('Premium subscription product not found');
      return;
    }

    state = state.copyWith(isPurchasing: true);
    final PurchaseParam purchaseParam = PurchaseParam(productDetails: subscription);
    _inAppPurchase.buyNonConsumable(purchaseParam: purchaseParam);
  }

  /// Reset purchasing state
  void resetPurchasingState() {
    state = state.copyWith(isPurchasing: false);
  }
}
