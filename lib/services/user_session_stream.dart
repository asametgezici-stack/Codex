import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

/// Maintains a single shared Firestore `users/{uid}` listener for the signed-in user
/// so multiple widgets and providers share one real-time subscription and latest cache.
class UserSessionStream {
  UserSessionStream._() {
    _authSub = FirebaseAuth.instance.authStateChanges().listen(_onAuthChanged);
    final current = FirebaseAuth.instance.currentUser;
    if (current != null && current.uid.isNotEmpty) {
      _bindToUser(current.uid);
    }
  }

  static final UserSessionStream instance = UserSessionStream._();

  StreamSubscription<User?>? _authSub;
  StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>? _docSub;
  final StreamController<DocumentSnapshot<Map<String, dynamic>>> _controller =
      StreamController<DocumentSnapshot<Map<String, dynamic>>>.broadcast();

  String? _activeUid;
  DocumentSnapshot<Map<String, dynamic>>? _latestSnapshot;
  final ValueNotifier<Map<String, dynamic>?> currentUserData =
      ValueNotifier<Map<String, dynamic>?>(null);

  String? get activeUid => _activeUid;
  DocumentSnapshot<Map<String, dynamic>>? get latestSnapshot => _latestSnapshot;
  Map<String, dynamic>? get latestData => currentUserData.value;

  void _onAuthChanged(User? user) {
    final nextUid = (user != null && user.uid.isNotEmpty) ? user.uid : null;
    if (nextUid == null) {
      _unbind();
    } else if (nextUid != _activeUid) {
      _bindToUser(nextUid);
    }
  }

  void _unbind() {
    _docSub?.cancel();
    _docSub = null;
    _activeUid = null;
    _latestSnapshot = null;
    currentUserData.value = null;
  }

  void _bindToUser(String uid) {
    if (_activeUid == uid && _docSub != null) return;
    _docSub?.cancel();
    _activeUid = uid;
    _latestSnapshot = null;
    currentUserData.value = null;

    _docSub = FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .snapshots()
        .listen(
      (snapshot) {
        if (_activeUid != uid) return;
        _latestSnapshot = snapshot;
        currentUserData.value = snapshot.data();
        if (!_controller.isClosed) {
          _controller.add(snapshot);
        }
      },
      onError: (Object e) {
        debugPrint('UserSessionStream error for $uid: $e');
        if (!_controller.isClosed) {
          _controller.addError(e);
        }
      },
    );
  }

  /// Ensures subscription is active for [uid] and returns a multi-subscriber
  /// broadcast stream that replays the latest cached snapshot to each listener.
  Stream<DocumentSnapshot<Map<String, dynamic>>> streamFor(String uid) {
    if (uid.isEmpty) {
      return const Stream<DocumentSnapshot<Map<String, dynamic>>>.empty();
    }

    final currentAuthUid = FirebaseAuth.instance.currentUser?.uid;
    if (currentAuthUid == null || uid != currentAuthUid) {
      return Stream<DocumentSnapshot<Map<String, dynamic>>>.multi(
        (controller) {
          final sub = FirebaseFirestore.instance
              .collection('users')
              .doc(uid)
              .snapshots()
              .listen(
            (snap) {
              if (!controller.isClosed) controller.add(snap);
            },
            onError: (Object err, StackTrace st) {
              if (!controller.isClosed) controller.addError(err, st);
            },
            onDone: () {
              if (!controller.isClosed) controller.close();
            },
          );
          controller.onCancel = () => sub.cancel();
        },
        isBroadcast: true,
      );
    }

    if (_activeUid != uid || _docSub == null) {
      _bindToUser(uid);
    }

    return Stream<DocumentSnapshot<Map<String, dynamic>>>.multi(
      (controller) {
        final cached = (_activeUid == uid) ? _latestSnapshot : null;
        if (cached != null && !controller.isClosed) {
          controller.add(cached);
        }
        final sub = _controller.stream.listen(
          (snap) {
            if (!controller.isClosed) controller.add(snap);
          },
          onError: (Object err, StackTrace st) {
            if (!controller.isClosed) controller.addError(err, st);
          },
        );
        controller.onCancel = () => sub.cancel();
      },
      isBroadcast: true,
    );
  }

  /// Forces a manual rebind (e.g., manual pull-to-refresh or status check).
  void refresh() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || uid.isEmpty) {
      _unbind();
      return;
    }
    _docSub?.cancel();
    _docSub = null;
    _bindToUser(uid);
  }

  void dispose() {
    _authSub?.cancel();
    _unbind();
    _controller.close();
    currentUserData.dispose();
  }
}
