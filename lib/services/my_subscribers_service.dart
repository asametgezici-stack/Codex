import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

/// Tracks ONLY the currently signed-in writer's own active subscribers (`users/{me}/subscribers`).
///
/// Privacy & UI design guarantee:
/// - Firestore rules restrict `users/{writerId}/subscribers` so only the writer can list it.
/// - `isMyActiveSubscriber(targetUserId)` therefore returns true EXCLUSIVELY when the logged-in
///   viewer IS the writer whom `targetUserId` is actively subscribed to.
/// - No other user ever sees writer-subscriber badges next to anyone's name (zero badge clutter).
class MySubscribersService {
  MySubscribersService._();
  static final MySubscribersService instance = MySubscribersService._();

  final ValueNotifier<int> _version = ValueNotifier<int>(0);
  ValueListenable<int> get version => _version;

  bool _started = false;
  String? _activeUid;
  StreamSubscription<User?>? _authSub;
  StreamSubscription<QuerySnapshot>? _subsSub;
  Timer? _expiryRefreshTimer;

  // Map of subscriber readerId -> active expiry DateTime
  final Map<String, DateTime> _activeSubscribers = <String, DateTime>{};

  void ensureStarted() {
    if (_started) return;
    _started = true;
    _bindUser(FirebaseAuth.instance.currentUser?.uid);
    _authSub = FirebaseAuth.instance.authStateChanges().listen((user) {
      _bindUser(user?.uid);
    });
  }

  void _bindUser(String? uid) {
    final cleanUid = (uid ?? '').trim();
    if (_activeUid == cleanUid) return;
    _activeUid = cleanUid.isEmpty ? null : cleanUid;

    _subsSub?.cancel();
    _subsSub = null;
    _expiryRefreshTimer?.cancel();
    _expiryRefreshTimer = null;
    _activeSubscribers.clear();
    _bumpVersion();

    if (_activeUid == null) return;

    _subsSub = FirebaseFirestore.instance
        .collection('users')
        .doc(_activeUid)
        .collection('subscribers')
        .where('expiryDate', isGreaterThan: Timestamp.now())
        .limit(200)
        .snapshots()
        .listen(
      (snap) {
        _activeSubscribers.clear();
        final now = DateTime.now();
        DateTime? nearestExpiry;
        for (final doc in snap.docs) {
          final data = doc.data();
          final rawExp = data['expiryDate'];
          DateTime? exp;
          if (rawExp is Timestamp) {
            exp = rawExp.toDate();
          } else if (rawExp is String) {
            exp = DateTime.tryParse(rawExp);
          }
          if (exp != null && exp.isAfter(now)) {
            _activeSubscribers[doc.id] = exp;
            if (nearestExpiry == null || exp.isBefore(nearestExpiry)) {
              nearestExpiry = exp;
            }
          }
        }
        _scheduleNextExpiry(nearestExpiry);
        _bumpVersion();
      },
      onError: (_) {
        // Silent fallback if offline or unauthenticated
      },
    );
  }

  void _scheduleNextExpiry(DateTime? nearestExpiry) {
    _expiryRefreshTimer?.cancel();
    _expiryRefreshTimer = null;
    if (nearestExpiry == null) return;
    final diff = nearestExpiry.difference(DateTime.now());
    if (diff.isNegative) {
      _pruneExpired();
      return;
    }
    // Cap timer chunk to 6h to avoid long-duration drift
    final delay = diff.inHours > 6 ? const Duration(hours: 6) : diff + const Duration(seconds: 2);
    _expiryRefreshTimer = Timer(delay, _pruneExpired);
  }

  void _pruneExpired() {
    final now = DateTime.now();
    bool removedAny = false;
    DateTime? nearestExpiry;
    final toRemove = <String>[];
    _activeSubscribers.forEach((uid, exp) {
      if (!exp.isAfter(now)) {
        toRemove.add(uid);
      } else if (nearestExpiry == null || exp.isBefore(nearestExpiry!)) {
        nearestExpiry = exp;
      }
    });
    for (final uid in toRemove) {
      _activeSubscribers.remove(uid);
      removedAny = true;
    }
    _scheduleNextExpiry(nearestExpiry);
    if (removedAny) _bumpVersion();
  }

  void _bumpVersion() {
    _version.value = _version.value + 1;
  }

  /// Returns true ONLY if `targetUserId` currently holds an unexpired subscription
  /// to the currently signed-in writer.
  bool isMyActiveSubscriber(String? targetUserId) {
    ensureStarted();
    final tid = (targetUserId ?? '').trim();
    if (tid.isEmpty || _activeUid == null || tid == _activeUid) return false;
    final exp = _activeSubscribers[tid];
    if (exp == null) return false;
    if (!exp.isAfter(DateTime.now())) {
      _activeSubscribers.remove(tid);
      return false;
    }
    return true;
  }

  void dispose() {
    _authSub?.cancel();
    _subsSub?.cancel();
    _expiryRefreshTimer?.cancel();
  }
}
