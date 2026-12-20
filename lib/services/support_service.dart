import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform, TargetPlatform, kIsWeb;

const List<String> kSupportCategories = [
  'account',
  'billing_payout',
  'moderation_copyright',
  'technical_audio',
  'community_clubs',
  'general',
];

const List<String> kActiveTicketStatuses = [
  'waiting',
  'in_progress',
  'waiting_user',
];

String supportCategoryLabel(String category, AppLocalizations l10n) {
  switch (category) {
    case 'account':
      return l10n.liveSupportCatAccount;
    case 'billing_payout':
      return l10n.liveSupportCatBilling;
    case 'moderation_copyright':
      return l10n.liveSupportCatModeration;
    case 'technical_audio':
      return l10n.liveSupportCatTechnical;
    case 'community_clubs':
      return l10n.liveSupportCatCommunity;
    default:
      return l10n.liveSupportCatGeneral;
  }
}

String supportStatusLabel(String status, AppLocalizations l10n) {
  switch (status) {
    case 'waiting':
      return l10n.liveSupportStatusWaiting;
    case 'in_progress':
      return l10n.liveSupportStatusInProgress;
    case 'waiting_user':
      return l10n.liveSupportStatusWaitingUser;
    case 'resolved':
      return l10n.liveSupportStatusResolved;
    default:
      return l10n.liveSupportStatusClosed;
  }
}

class SupportService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseFunctions _functions =
      FirebaseFunctions.instanceFor(region: 'us-central1');

  String get _platformTag {
    if (kIsWeb) return 'web';
    if (defaultTargetPlatform == TargetPlatform.iOS) return 'ios';
    if (defaultTargetPlatform == TargetPlatform.android) return 'android';
    return 'mobile';
  }

  Future<Map<String, dynamic>> createTicket({
    required String category,
    required String subject,
    required String message,
    String appVersion = '',
  }) async {
    final callable = _functions.httpsCallable('createSupportTicket');
    final res = await callable.call({
      'category': category,
      'subject': subject.trim(),
      'message': message.trim(),
      'platform': _platformTag,
      'appVersion': appVersion,
    });
    return Map<String, dynamic>.from(res.data as Map);
  }

  Future<void> sendMessage({
    required String ticketId,
    required String text,
    bool isInternalNote = false,
  }) async {
    final callable = _functions.httpsCallable('sendSupportMessage');
    await callable.call({
      'ticketId': ticketId,
      'text': text.trim(),
      if (isInternalNote) 'isInternalNote': true,
    });
  }

  Future<List<Map<String, dynamic>>> fetchInternalNotes(String ticketId) async {
    try {
      final snap = await _db
          .collection('support_tickets')
          .doc(ticketId)
          .collection('internal_notes')
          .orderBy('createdAt', descending: false)
          .limitToLast(30)
          .get();
      return snap.docs.map((d) => {'id': d.id, ...d.data()}).toList();
    } catch (_) {
      return [];
    }
  }

  Future<List<QueryDocumentSnapshot<Map<String, dynamic>>>> fetchMessagesOnce(
    String ticketId, {
    int limit = 60,
  }) async {
    final snap = await _db
        .collection('support_tickets')
        .doc(ticketId)
        .collection('messages')
        .orderBy('createdAt', descending: false)
        .limitToLast(limit)
        .get();
    return snap.docs;
  }

  Future<void> closeTicket({
    required String ticketId,
    String resolutionNote = '',
  }) async {
    final callable = _functions.httpsCallable('closeSupportTicket');
    await callable.call({
      'ticketId': ticketId,
      'resolutionNote': resolutionNote.trim(),
    });
  }

  Future<void> rateTicket({
    required String ticketId,
    required int rating,
    String comment = '',
  }) async {
    final callable = _functions.httpsCallable('rateSupportTicket');
    await callable.call({
      'ticketId': ticketId,
      'rating': rating,
      'comment': comment.trim(),
    });
  }

  Future<Map<String, dynamic>> claimTicket(String ticketId) async {
    final callable = _functions.httpsCallable('claimSupportTicket');
    final res = await callable.call({'ticketId': ticketId});
    return Map<String, dynamic>.from(res.data as Map);
  }

  Future<void> transferTicket({
    required String ticketId,
    required String targetCategory,
    String note = '',
  }) async {
    final callable = _functions.httpsCallable('transferSupportTicket');
    await callable.call({
      'ticketId': ticketId,
      'targetCategory': targetCategory,
      'note': note.trim(),
    });
  }

  Future<Map<String, dynamic>> getScopedTicketContext(String ticketId) async {
    final callable = _functions.httpsCallable('getSupportTicketContext');
    final res = await callable.call({'ticketId': ticketId});
    final data = Map<String, dynamic>.from(res.data as Map);
    return Map<String, dynamic>.from((data['context'] as Map?) ?? {});
  }

  Future<List<Map<String, dynamic>>> fetchMyTickets({int limit = 25}) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return [];
    final snap = await _db
        .collection('support_tickets')
        .where('userId', isEqualTo: uid)
        .orderBy('updatedAt', descending: true)
        .limit(limit)
        .get();
    final rows = snap.docs.map((d) => {'id': d.id, ...d.data()}).toList();
    try {
      final fbSnap = await _db
          .collection('user_feedback')
          .where('userId', isEqualTo: uid)
          .orderBy('createdAt', descending: true)
          .limit(10)
          .get();
      for (final d in fbSnap.docs) {
        final fd = d.data();
        rows.add({
          'id': 'legacy_${d.id}',
          'isLegacyFeedback': true,
          'category': 'general',
          'subject': (fd['subject'] ?? 'Feedback').toString(),
          'status': fd['adminReply'] != null ? 'resolved' : 'closed',
          'lastMessageText': (fd['adminReply'] ?? fd['message'] ?? '').toString(),
          'updatedAt': fd['createdAt'],
        });
      }
    } catch (_) {}
    return rows;
  }

  Stream<DocumentSnapshot<Map<String, dynamic>>> streamTicket(String ticketId) {
    return _db.collection('support_tickets').doc(ticketId).snapshots();
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> streamMessages(
    String ticketId, {
    int limit = 60,
  }) {
    return _db
        .collection('support_tickets')
        .doc(ticketId)
        .collection('messages')
        .orderBy('createdAt', descending: false)
        .limitToLast(limit)
        .snapshots();
  }
}
