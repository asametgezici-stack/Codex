import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:flutter/foundation.dart' show kIsWeb, debugPrint;
import '../services/user_session_stream.dart';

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
  StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>? _premiumSub;
  String? _listeningUid;

  @override
  PremiumState build() {
    ref.onDispose(() {
      _premiumSub?.cancel();
      _premiumSub = null;
    });
    // Defer initialization to avoid "Tried to read the state of an uninitialized provider"
    Future.microtask(() => _initializePremiumStatus());
    return const PremiumState();
  }

  /// Initialize and listen to premium status via shared UserSessionStream
  Future<void> _initializePremiumStatus({bool forceRefresh = false}) async {
    if (kIsWeb) {
      state = state.copyWith(isLoading: false);
      return;
    }

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      await _premiumSub?.cancel();
      _premiumSub = null;
      _listeningUid = null;
      state = state.copyWith(isLoading: false, isPremium: false);
      return;
    }

    if (!forceRefresh && _listeningUid == user.uid && _premiumSub != null) {
      return;
    }

    try {
      await _premiumSub?.cancel();
      _listeningUid = user.uid;

      if (forceRefresh) {
        UserSessionStream.instance.refresh();
      }

      _premiumSub =
          UserSessionStream.instance.streamFor(user.uid).listen((snapshot) {
        if (!snapshot.exists || snapshot.data() == null) {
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
      }, onError: (Object e) {
        debugPrint('Premium status listener failed: $e');
        state = state.copyWith(
          isLoading: false,
          isPremium: false,
          error: e.toString(),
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
    await _initializePremiumStatus(forceRefresh: true);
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
