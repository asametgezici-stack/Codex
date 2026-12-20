import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:flutter/foundation.dart' show kIsWeb, debugPrint;
import '../services/user_session_stream.dart';

part 'premium_provider.g.dart';

/// Premium subscription & ad-free state (includes Verified Founding Authors).
class PremiumState {
  final bool isPremium;
  final bool isFoundingAuthor;
  final int? foundingAuthorNumber;
  final DateTime? premiumExpiryDate;
  final String? subscriptionId;
  final bool isLoading;
  final String? error;

  const PremiumState({
    this.isPremium = false,
    this.isFoundingAuthor = false,
    this.foundingAuthorNumber,
    this.premiumExpiryDate,
    this.subscriptionId,
    this.isLoading = true,
    this.error,
  });

  PremiumState copyWith({
    bool? isPremium,
    bool? isFoundingAuthor,
    int? foundingAuthorNumber,
    DateTime? premiumExpiryDate,
    String? subscriptionId,
    bool? isLoading,
    String? error,
  }) {
    return PremiumState(
      isPremium: isPremium ?? this.isPremium,
      isFoundingAuthor: isFoundingAuthor ?? this.isFoundingAuthor,
      foundingAuthorNumber: foundingAuthorNumber ?? this.foundingAuthorNumber,
      premiumExpiryDate: premiumExpiryDate ?? this.premiumExpiryDate,
      subscriptionId: subscriptionId ?? this.subscriptionId,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  /// Check if paid Codex Premium subscription is still valid (not expired).
  /// Matches backend `hasActivePremium`: `premiumExpiryDate == null` is treated
  /// as an admin lifetime pass when `isPremium == true`.
  bool get isActive {
    if (!isPremium) return false;
    if (premiumExpiryDate == null) return true;
    return premiumExpiryDate!.isAfter(DateTime.now());
  }

  /// Ad-free entitlement: granted automatically to active Codex Premium members
  /// AND Verified Founding Authors (`isFoundingAuthor == true`) without falsely
  /// claiming a paid subscription expiry date.
  bool get isAdFree => isActive || isFoundingAuthor;
}

DateTime? parsePremiumExpiryDate(dynamic raw) {
  if (raw == null) return null;
  if (raw is Timestamp) return raw.toDate();
  if (raw is DateTime) return raw;
  if (raw is int) return DateTime.fromMillisecondsSinceEpoch(raw);
  if (raw is num) return DateTime.fromMillisecondsSinceEpoch(raw.toInt());
  if (raw is String && raw.trim().isNotEmpty) {
    return DateTime.tryParse(raw.trim());
  }
  return null;
}

@Riverpod(keepAlive: true)
class Premium extends _$Premium {
  StreamSubscription<User?>? _authSub;
  StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>? _premiumSub;
  Timer? _expiryTimer;
  String? _listeningUid;

  @override
  PremiumState build() {
    ref.onDispose(() {
      _authSub?.cancel();
      _authSub = null;
      _premiumSub?.cancel();
      _premiumSub = null;
      _expiryTimer?.cancel();
      _expiryTimer = null;
    });
    // Defer initialization to avoid "Tried to read the state of an uninitialized provider"
    Future.microtask(() {
      _attachAuthListener();
      _initializePremiumStatus();
    });
    return const PremiumState();
  }

  void _attachAuthListener() {
    if (kIsWeb || _authSub != null) return;
    _authSub = FirebaseAuth.instance.authStateChanges().listen((user) {
      if (user == null) {
        _premiumSub?.cancel();
        _premiumSub = null;
        _expiryTimer?.cancel();
        _expiryTimer = null;
        _listeningUid = null;
        state = const PremiumState(isLoading: false, isPremium: false);
      } else if (_listeningUid != user.uid) {
        state = const PremiumState(isLoading: true);
        _initializePremiumStatus(forceRefresh: true);
      }
    });
  }

  void _scheduleExpiryTimer(DateTime? expiryDate, String? subscriptionId) {
    _expiryTimer?.cancel();
    _expiryTimer = null;
    if (expiryDate == null) return;

    final now = DateTime.now();
    final remaining = expiryDate.difference(now);
    if (remaining <= Duration.zero) {
      if (state.isPremium) {
        state = state.copyWith(
          isPremium: false,
          premiumExpiryDate: expiryDate,
          subscriptionId: subscriptionId,
          isLoading: false,
        );
      }
      return;
    }

    // Cap single timer chunk at 24h so long subscriptions stay reliable without overflow.
    const maxChunk = Duration(hours: 24);
    final delay = remaining > maxChunk
        ? maxChunk
        : remaining + const Duration(seconds: 1);

    _expiryTimer = Timer(delay, () {
      if (!expiryDate.isAfter(DateTime.now())) {
        state = state.copyWith(
          isPremium: false,
          premiumExpiryDate: expiryDate,
          subscriptionId: subscriptionId,
          isLoading: false,
        );
      } else {
        _scheduleExpiryTimer(expiryDate, subscriptionId);
      }
    });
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
      _expiryTimer?.cancel();
      _expiryTimer = null;
      _listeningUid = null;
      state = const PremiumState(isLoading: false, isPremium: false);
      return;
    }

    if (!forceRefresh && _listeningUid == user.uid && _premiumSub != null) {
      return;
    }

    try {
      await _premiumSub?.cancel();
      _expiryTimer?.cancel();
      _expiryTimer = null;
      _listeningUid = user.uid;

      if (forceRefresh) {
        UserSessionStream.instance.refresh();
      }

      _premiumSub =
          UserSessionStream.instance.streamFor(user.uid).listen((snapshot) {
        if (!snapshot.exists || snapshot.data() == null) {
          _expiryTimer?.cancel();
          _expiryTimer = null;
          state = const PremiumState(isLoading: false, isPremium: false);
          return;
        }

        final data = snapshot.data()!;
        final rawIsPremium = data['isPremium'] == true;
        final isFoundingAuthor = data['isFoundingAuthor'] == true;
        final rawFoundingNum = data['foundingAuthorNumber'];
        final int? foundingNum = rawFoundingNum is num
            ? rawFoundingNum.toInt()
            : (rawFoundingNum is String ? int.tryParse(rawFoundingNum) : null);
        final expiryDate = parsePremiumExpiryDate(data['premiumExpiryDate']);
        final subscriptionId = data['subscriptionId'] as String?;

        // Active when isPremium == true and expiryDate is either null (admin lifetime)
        // or strictly in the future.
        final isStillPremium = rawIsPremium &&
            (expiryDate == null || expiryDate.isAfter(DateTime.now()));

        state = PremiumState(
          isPremium: isStillPremium,
          isFoundingAuthor: isFoundingAuthor,
          foundingAuthorNumber: foundingNum,
          premiumExpiryDate: expiryDate,
          subscriptionId: subscriptionId,
          isLoading: false,
        );

        if (isStillPremium && expiryDate != null) {
          _scheduleExpiryTimer(expiryDate, subscriptionId);
        } else {
          _expiryTimer?.cancel();
          _expiryTimer = null;
        }
      }, onError: (Object e) {
        debugPrint('Premium status listener failed: $e');
        _expiryTimer?.cancel();
        _expiryTimer = null;
        state = state.copyWith(
          isLoading: false,
          isPremium: false,
          error: e.toString(),
        );
      });
    } catch (e) {
      debugPrint('Premium status check failed: $e');
      _expiryTimer?.cancel();
      _expiryTimer = null;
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
      state = state.copyWith(error: 'RESTORE_PURCHASES_FAILED:$e');
    }
  }
}
