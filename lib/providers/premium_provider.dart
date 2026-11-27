import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:flutter/foundation.dart' show kIsWeb, debugPrint;

part 'premium_provider.g.dart';

/// Premium subscription state
class PremiumState {
  final bool isPremium;
  final DateTime? premiumExpiryDate;
  final String? subscriptionId;
  final bool isLoading;
  final String? error;

  const PremiumState({
    this.isPremium = false,
    this.premiumExpiryDate,
    this.subscriptionId,
    this.isLoading = true,
    this.error,
  });

  PremiumState copyWith({
    bool? isPremium,
    DateTime? premiumExpiryDate,
    String? subscriptionId,
    bool? isLoading,
    String? error,
  }) {
    return PremiumState(
      isPremium: isPremium ?? this.isPremium,
      premiumExpiryDate: premiumExpiryDate ?? this.premiumExpiryDate,
      subscriptionId: subscriptionId ?? this.subscriptionId,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  /// Check if premium is still valid (not expired)
  bool get isActive {
    if (!isPremium) return false;
    if (premiumExpiryDate == null) return false;
    return premiumExpiryDate!.isAfter(DateTime.now());
  }
}

@Riverpod(keepAlive: true)
class Premium extends _$Premium {
  @override
  PremiumState build() {
    // Defer initialization to avoid "Tried to read the state of an uninitialized provider"
    Future.microtask(() => _initializePremiumStatus());
    return const PremiumState();
  }

  /// Initialize and listen to premium status from Firestore
  Future<void> _initializePremiumStatus() async {
    if (kIsWeb) {
      state = state.copyWith(isLoading: false);
      return;
    }

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      state = state.copyWith(isLoading: false, isPremium: false);
      return;
    }

    try {
      // Listen to user document for real-time premium updates
      FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .snapshots()
          .listen((snapshot) {
        if (!snapshot.exists) {
          state = state.copyWith(isLoading: false, isPremium: false);
          return;
        }

        final data = snapshot.data()!;
        final isPremium = data['isPremium'] as bool? ?? false;
        final expiryTimestamp = data['premiumExpiryDate'] as Timestamp?;
        final subscriptionId = data['subscriptionId'] as String?;

        DateTime? expiryDate;
        if (expiryTimestamp != null) {
          expiryDate = expiryTimestamp.toDate();
        }

        // Check if premium has expired
        final isStillPremium = isPremium &&
            expiryDate != null &&
            expiryDate.isAfter(DateTime.now());

        state = state.copyWith(
          isPremium: isStillPremium,
          premiumExpiryDate: expiryDate,
          subscriptionId: subscriptionId,
          isLoading: false,
        );
      });
    } catch (e) {
      debugPrint('Premium status check failed: $e');
      state = state.copyWith(
        isLoading: false,
        isPremium: false,
        error: e.toString(),
      );
    }
  }

  /// Manually refresh premium status
  Future<void> checkPremiumStatus() async {
    state = state.copyWith(isLoading: true);
    await _initializePremiumStatus();
  }

  /// Restore previous purchases (for subscription restoration)
  Future<void> restorePurchases() async {
    if (kIsWeb) return;

    try {
      await InAppPurchase.instance.restorePurchases();
    } catch (e) {
      debugPrint('Restore purchases failed: $e');
      state = state.copyWith(error: 'Satın almalar geri yüklenemedi: $e');
    }
  }
}
