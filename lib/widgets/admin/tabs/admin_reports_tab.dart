import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/screens/discussion_detail_screen.dart';
import 'package:codex_app/screens/reading_screen.dart';
import 'package:codex_app/screens/story_detail_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../mobile/folio_bento.dart';
import '../../skeleton/skeleton_loaders.dart';

class AdminReportsTab extends StatefulWidget {
  const AdminReportsTab({super.key});

  @override
  State<AdminReportsTab> createState() => _AdminReportsTabState();
}

class _AdminReportsTabState extends State<AdminReportsTab> {
  static const int _pageSize = 30;

  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseFunctions _functions =
      FirebaseFunctions.instanceFor(region: 'us-central1');

  String _filter = 'pending'; // pending | urgent | dmca | ban_appeal | all | archives

  final List<QueryDocumentSnapshot<Map<String, dynamic>>> _reportDocs = [];
  DocumentSnapshot<Map<String, dynamic>>? _lastReportDoc;
  bool _loadingReports = true;
  bool _loadingMoreReports = false;
  bool _hasMoreReports = true;

  final List<QueryDocumentSnapshot<Map<String, dynamic>>> _archiveDocs = [];
  DocumentSnapshot<Map<String, dynamic>>? _lastArchiveDoc;
  bool _loadingArchives = false;
  bool _loadingMoreArchives = false;
  bool _hasMoreArchives = true;

  bool _actionBusy = false;

  @override
  void initState() {
    super.initState();
    _loadReports(reset: true);
  }

  Future<void> _loadReports({bool reset = false}) async {
    if (!reset && (_loadingMoreReports || !_hasMoreReports)) return;
    if (mounted) {
      setState(() {
        if (reset) {
          _loadingReports = true;
          _reportDocs.clear();
          _lastReportDoc = null;
          _hasMoreReports = true;
        } else {
          _loadingMoreReports = true;
        }
      });
    }
    try {
      Query<Map<String, dynamic>> q =
          _db.collection('reports').orderBy('createdAt', descending: true);
      if (!reset && _lastReportDoc != null) {
        q = q.startAfterDocument(_lastReportDoc!);
      }
      QuerySnapshot<Map<String, dynamic>> snap;
      try {
        snap = await q.limit(_pageSize).get();
      } catch (_) {
        Query<Map<String, dynamic>> fallback = _db.collection('reports');
        if (!reset && _lastReportDoc != null) {
          fallback = fallback.startAfterDocument(_lastReportDoc!);
        }
        snap = await fallback.limit(_pageSize).get();
      }
      if (!mounted) return;
      setState(() {
        if (reset) _reportDocs.clear();
        _reportDocs.addAll(snap.docs);
        _lastReportDoc = snap.docs.isNotEmpty ? snap.docs.last : _lastReportDoc;
        _hasMoreReports = snap.docs.length == _pageSize;
        _loadingReports = false;
        _loadingMoreReports = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loadingReports = false;
        _loadingMoreReports = false;
      });
    }
  }

  Future<void> _loadArchives({bool reset = false}) async {
    if (!reset && (_loadingMoreArchives || !_hasMoreArchives)) return;
    if (mounted) {
      setState(() {
        if (reset) {
          _loadingArchives = true;
          _archiveDocs.clear();
          _lastArchiveDoc = null;
          _hasMoreArchives = true;
        } else {
          _loadingMoreArchives = true;
        }
      });
    }
    try {
      Query<Map<String, dynamic>> q = _db
          .collection('moderation_archives')
          .orderBy('archivedAt', descending: true);
      if (!reset && _lastArchiveDoc != null) {
        q = q.startAfterDocument(_lastArchiveDoc!);
      }
      QuerySnapshot<Map<String, dynamic>> snap;
      try {
        snap = await q.limit(_pageSize).get();
      } catch (_) {
        Query<Map<String, dynamic>> fallback =
            _db.collection('moderation_archives');
        if (!reset && _lastArchiveDoc != null) {
          fallback = fallback.startAfterDocument(_lastArchiveDoc!);
        }
        snap = await fallback.limit(_pageSize).get();
      }
      if (!mounted) return;
      setState(() {
        if (reset) _archiveDocs.clear();
        _archiveDocs.addAll(snap.docs);
        _lastArchiveDoc =
            snap.docs.isNotEmpty ? snap.docs.last : _lastArchiveDoc;
        _hasMoreArchives = snap.docs.length == _pageSize;
        _loadingArchives = false;
        _loadingMoreArchives = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loadingArchives = false;
        _loadingMoreArchives = false;
      });
    }
  }

  String _formatDate(dynamic raw) {
    if (raw is Timestamp) {
      final d = raw.toDate();
      final mm = d.minute.toString().padLeft(2, '0');
      return '${d.day}/${d.month}/${d.year} ${d.hour}:$mm';
    }
    return '-';
  }

  String _targetType(Map<String, dynamic> data) {
    var type =
        (data['targetType'] ?? data['type'] ?? '').toString().toLowerCase();
    if (type.endsWith('_report')) type = type.substring(0, type.length - 7);
    if (type == 'post') type = 'discussion_post';
    if (type.isEmpty && data['postId'] != null) type = 'discussion_post';
    return type;
  }

  Future<void> _openTarget(Map<String, dynamic> report) async {
    final l10n = AppLocalizations.of(context)!;
    final type = _targetType(report);
    final targetId = (report['targetId'] ?? report['postId'] ?? '').toString();
    try {
      if (type == 'discussion_post' || type == 'discussion') {
        if (targetId.isEmpty) throw StateError('Report target is missing.');
        await Navigator.of(context).push(MaterialPageRoute<void>(
          builder: (_) => DiscussionDetailScreen(postId: targetId),
        ));
        return;
      }

      final storyId =
          (report['storyId'] ?? (type == 'story' ? targetId : '')).toString();
      if (storyId.isEmpty) throw StateError('Story target is missing.');
      final storyRef = _db.collection('stories').doc(storyId);
      final storySnapshot = await storyRef.get();
      final story = storySnapshot.data();
      if (story == null) throw StateError('Reported story was not found.');

      if (type == 'chapter') {
        final chapterId = (report['chapterId'] ?? targetId).toString();
        final chapterSnapshot =
            await storyRef.collection('chapters').orderBy('publishedDate').get();
        final chapterIndex = chapterSnapshot.docs.indexWhere(
          (chapter) => chapter.id == chapterId,
        );
        if (chapterIndex < 0) {
          throw StateError('Reported chapter was not found.');
        }
        final chapter = chapterSnapshot.docs[chapterIndex];
        final chapterData = chapter.data();
        if (!mounted) return;
        await Navigator.of(context).push(MaterialPageRoute<void>(
          builder: (_) => ReadingScreen(
            storyTitle: (story['title'] ?? '').toString(),
            chapterTitle: (chapterData['title'] ?? '').toString(),
            chapterContent: chapterData['content'] ?? '',
            storyId: storyId,
            chapterId: chapterId,
            imageUrl: (story['coverUrl'] ?? '').toString(),
            authorId: (story['authorId'] ?? '').toString(),
            authorName: (story['authorName'] ?? '').toString(),
            chapterIndex: chapterIndex < 0 ? 0 : chapterIndex,
            preloadedChapters: chapterSnapshot.docs,
            isAdminModerationPreview: true,
          ),
        ));
        return;
      }

      if (!mounted) return;
      await Navigator.of(context).push(MaterialPageRoute<void>(
        builder: (_) => StoryDetailScreen(
          storyId: storyId,
          storyTitle: (story['title'] ?? '').toString(),
          imageUrl: (story['coverUrl'] ?? '').toString(),
          isAdminModerationPreview: true,
        ),
      ));
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.error(error.toString()))),
      );
    }
  }

  Future<({String note, String labelTag})?> _promptModerationDetails({
    required String title,
    String? body,
    String initialTag = '',
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final noteCtrl = TextEditingController();
    String selectedTag = initialTag;

    try {
      final result = await showDialog<({String note, String labelTag})>(
        context: context,
        builder: (dialogCtx) => StatefulBuilder(
          builder: (ctx, setDialogState) => AlertDialog(
            title: Text(title),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (body != null && body.isNotEmpty) ...[
                    Text(body),
                    const SizedBox(height: 12),
                  ],
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      ChoiceChip(
                        label: Text(l10n.all),
                        selected: selectedTag.isEmpty,
                        onSelected: (_) =>
                            setDialogState(() => selectedTag = ''),
                      ),
                      ChoiceChip(
                        label: const Text('DMCA'),
                        selected: selectedTag == 'dmca',
                        onSelected: (_) =>
                            setDialogState(() => selectedTag = 'dmca'),
                      ),
                      ChoiceChip(
                        label: const Text('Ban Appeal'),
                        selected: selectedTag == 'ban_appeal',
                        onSelected: (_) =>
                            setDialogState(() => selectedTag = 'ban_appeal'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: noteCtrl,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: l10n.reason,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogCtx),
                child: Text(l10n.cancel),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(
                  dialogCtx,
                  (note: noteCtrl.text.trim(), labelTag: selectedTag),
                ),
                child: Text(l10n.approve),
              ),
            ],
          ),
        ),
      );
      return result;
    } finally {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        noteCtrl.dispose();
      });
    }
  }

  Future<void> _callAdminModerateReport({
    required String reportId,
    required String action,
    String note = '',
    String labelTag = '',
    String? successMessage,
  }) async {
    if (_actionBusy) return;
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _actionBusy = true);
    try {
      await _functions.httpsCallable('adminModerateReport').call({
        'reportId': reportId,
        'action': action,
        if (note.isNotEmpty) 'note': note,
        if (labelTag.isNotEmpty) 'labelTag': labelTag,
      });
      messenger.showSnackBar(
        SnackBar(
          content: Text(successMessage ?? l10n.success),
          backgroundColor: Colors.green,
        ),
      );
      if (_filter == 'archives') {
        await _loadArchives(reset: true);
      } else {
        await _loadReports(reset: true);
      }
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.error(e.toString())),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) setState(() => _actionBusy = false);
    }
  }

  Future<void> _moderateWithPrompt({
    required String reportId,
    required Map<String, dynamic> data,
    required String action,
    required String dialogTitle,
    String? dialogBody,
    String? successMsg,
  }) async {
    final existingTag = (data['labelTag'] ?? '').toString();
    final details = await _promptModerationDetails(
      title: dialogTitle,
      body: dialogBody,
      initialTag: existingTag,
    );
    if (details == null) return;
    await _callAdminModerateReport(
      reportId: reportId,
      action: action,
      note: details.note,
      labelTag: details.labelTag,
      successMessage: successMsg,
    );
  }

  Future<void> _banReportedUser(
    String reportId,
    Map<String, dynamic> data,
  ) async {
    if (_actionBusy) return;
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final targetUid =
        (data['reportedUserId'] ?? data['targetUserId'] ?? '').toString().trim();
    if (targetUid.isEmpty) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.error('No reported user ID found on this report.')),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Protect self & any staff/admin account from ban
    final currentUid = FirebaseAuth.instance.currentUser?.uid;
    if (targetUid == currentUid) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.adminCannotDeleteOwnAccount),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    try {
      final userSnap = await _db.collection('users').doc(targetUid).get();
      final ud = userSnap.data() ?? const <String, dynamic>{};
      final targetRoles = ud['adminRoles'];
      final isProtected = ud['isAdmin'] == true ||
          (ud['role'] ?? '').toString().toLowerCase() == 'admin' ||
          (targetRoles is List && targetRoles.isNotEmpty);
      if (isProtected) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(l10n.adminUsersCannotDeleteAdmin),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }
    } catch (_) {}

    final noteCtrl = TextEditingController(
      text: (data['reason'] ?? '').toString(),
    );
    int suspendDays = 7;
    String selectedTag = (data['labelTag'] ?? '').toString();

    try {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogCtx) => StatefulBuilder(
          builder: (ctx, setDialogState) => AlertDialog(
            title: Text(l10n.webAdminSuspendAccountTitle),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('UID: $targetUid',
                      style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final d in [3, 7, 30, 0])
                        ChoiceChip(
                          label: Text(d == 0 ? l10n.ban : '${d}d'),
                          selected: suspendDays == d,
                          onSelected: (_) =>
                              setDialogState(() => suspendDays = d),
                        ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 6,
                    children: [
                      ChoiceChip(
                        label: const Text('DMCA'),
                        selected: selectedTag == 'dmca',
                        onSelected: (v) => setDialogState(
                            () => selectedTag = v ? 'dmca' : ''),
                      ),
                      ChoiceChip(
                        label: const Text('Ban Appeal'),
                        selected: selectedTag == 'ban_appeal',
                        onSelected: (v) => setDialogState(
                            () => selectedTag = v ? 'ban_appeal' : ''),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: noteCtrl,
                    maxLines: 2,
                    decoration: InputDecoration(
                      labelText: l10n.reason,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogCtx, false),
                child: Text(l10n.cancel),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => Navigator.pop(dialogCtx, true),
                child: Text(l10n.ban),
              ),
            ],
          ),
        ),
      );
      if (confirmed != true) return;
      final reason = noteCtrl.text.trim();
      setState(() => _actionBusy = true);
      await _functions.httpsCallable('adminSetUserBanStatus').call({
        'targetUid': targetUid,
        'isBanned': true,
        'suspendDays': suspendDays,
        'reason': reason,
      });
      await _functions.httpsCallable('adminModerateReport').call({
        'reportId': reportId,
        'action': 'resolve',
        if (reason.isNotEmpty) 'note': 'Banned (${suspendDays}d): $reason',
        if (selectedTag.isNotEmpty) 'labelTag': selectedTag,
      });
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.webAdminUserSuspendedMsg),
          backgroundColor: Colors.green,
        ),
      );
      await _loadReports(reset: true);
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.error(e.toString())),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        noteCtrl.dispose();
      });
      if (mounted) setState(() => _actionBusy = false);
    }
  }

  Future<void> _restoreFromArchive(
    String archiveId,
    Map<String, dynamic> arc,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final reportId = (arc['reportId'] ?? '').toString().trim();

    if (reportId.isNotEmpty) {
      await _callAdminModerateReport(
        reportId: reportId,
        action: 'restore',
        successMessage: l10n.adminContentRestored,
      );
      return;
    }

    // Legacy fallback when archive predates reportId linking
    final rawType = (arc['targetType'] ?? 'story').toString().toLowerCase();
    final targetId = (arc['targetId'] ?? '').toString().trim();
    final col = (arc['targetCollection'] ??
            (rawType == 'story'
                ? 'stories'
                : (rawType == 'discussion' ||
                        rawType == 'discussion_post' ||
                        rawType == 'post'
                    ? 'discussions'
                    : (rawType == 'teaser' || rawType == 'story_teaser'
                        ? 'story_teasers'
                        : ''))))
        .toString();
    if (col.isEmpty || targetId.isEmpty) return;

    setState(() => _actionBusy = true);
    try {
      final targetRef = _db.collection(col).doc(targetId);
      final snap = await targetRef.get();
      if (snap.exists) {
        final prev = Map<String, dynamic>.from(
          (arc['previousState'] as Map?) ?? (arc['fields'] as Map?) ?? const {},
        );
        final payload = <String, dynamic>{
          'moderationHidden': false,
          'autoQuarantined': false,
          'restoredAt': FieldValue.serverTimestamp(),
        };
        if (col == 'stories' && prev['isPublished'] != false) {
          payload['isPublished'] = true;
        }
        if (prev['content'] != null &&
            prev['content'].toString().trim().isNotEmpty) {
          payload['content'] = prev['content'];
        }
        if (prev['title'] != null &&
            prev['title'].toString().trim().isNotEmpty) {
          payload['title'] = prev['title'];
        }
        await targetRef.update(payload);
      }
      await _db.collection('moderation_archives').doc(archiveId).delete();
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.adminContentRestored),
          backgroundColor: Colors.green,
        ),
      );
      await _loadArchives(reset: true);
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.error(e.toString())),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) setState(() => _actionBusy = false);
    }
  }

  Widget _buildArchivesView(AppLocalizations l10n, bool isDark) {
    if (_loadingArchives) return const NotificationListSkeleton();
    return RefreshIndicator(
      onRefresh: () => _loadArchives(reset: true),
      child: _archiveDocs.isEmpty
          ? ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                const SizedBox(height: 80),
                Center(child: Text(l10n.noRecordFound)),
              ],
            )
          : ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(12),
              itemCount: _archiveDocs.length + (_hasMoreArchives ? 1 : 0),
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                if (index >= _archiveDocs.length) {
                  return Center(
                    child: OutlinedButton.icon(
                      onPressed:
                          _loadingMoreArchives ? null : () => _loadArchives(),
                      icon: _loadingMoreArchives
                          ? const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.expand_more_rounded),
                      label: Text(l10n.loadMore),
                    ),
                  );
                }
                final d = _archiveDocs[index];
                final arc = d.data();
                final restored = arc['restored'] == true;
                final title =
                    (arc['title'] ?? arc['targetId'] ?? d.id).toString();
                final reason = (arc['reason'] ?? '').toString();
                final rawType = (arc['targetType'] ?? 'content').toString();
                final labelTag = (arc['labelTag'] ?? '').toString();

                return Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1A1A24) : Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: restored
                          ? Colors.green.withValues(alpha: 0.35)
                          : Colors.orange.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: Colors.orange.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              '${folioUpper(context, rawType)}${labelTag.isNotEmpty ? ' · ${folioUpper(context, labelTag)}' : ''}',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                color: restored ? Colors.green : Colors.orange,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            _formatDate(arc['archivedAt']),
                            style: const TextStyle(
                                fontSize: 11, color: Colors.grey),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (reason.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          reason,
                          style:
                              const TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        children: [
                          if (!restored)
                            OutlinedButton.icon(
                              onPressed: _actionBusy
                                  ? null
                                  : () => _restoreFromArchive(d.id, arc),
                              icon:
                                  const Icon(Icons.restore_rounded, size: 16),
                              label: Text(l10n.adminRestoreQuarantineBtn),
                            ),
                          TextButton.icon(
                            onPressed: _actionBusy
                                ? null
                                : () async {
                                    await _db
                                        .collection('moderation_archives')
                                        .doc(d.id)
                                        .delete();
                                    await _loadArchives(reset: true);
                                  },
                            icon: const Icon(Icons.delete_outline,
                                size: 16, color: Colors.redAccent),
                            label: Text(
                              l10n.delete,
                              style: const TextStyle(color: Colors.redAccent),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final filteredReports = _reportDocs.where((d) {
      final m = d.data();
      if (_filter == 'urgent') {
        return m['autoQuarantined'] == true || m['priority'] == 'urgent';
      }
      if (_filter == 'dmca') {
        return (m['labelTag'] ?? '').toString().toLowerCase() == 'dmca' ||
            (m['reason'] ?? '').toString().toLowerCase().contains('dmca') ||
            (m['reason'] ?? '').toString().toLowerCase().contains('copyright');
      }
      if (_filter == 'ban_appeal') {
        return (m['labelTag'] ?? '').toString().toLowerCase() == 'ban_appeal' ||
            (m['type'] ?? '').toString().toLowerCase() == 'ban_appeal';
      }
      if (_filter == 'pending') {
        final st = (m['status'] ?? 'pending').toString().toLowerCase();
        return st == 'pending' || st.isEmpty;
      }
      return true;
    }).toList()
      ..sort((a, b) {
        final ma = a.data();
        final mb = b.data();
        final ua =
            (ma['autoQuarantined'] == true || ma['priority'] == 'urgent')
                ? 1
                : 0;
        final ub =
            (mb['autoQuarantined'] == true || mb['priority'] == 'urgent')
                ? 1
                : 0;
        if (ua != ub) return ub.compareTo(ua);
        final ta = ma['createdAt'] ?? ma['timestamp'];
        final tb = mb['createdAt'] ?? mb['timestamp'];
        final msA = ta is Timestamp ? ta.millisecondsSinceEpoch : 0;
        final msB = tb is Timestamp ? tb.millisecondsSinceEpoch : 0;
        return msB.compareTo(msA);
      });

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                ChoiceChip(
                  label: Text(l10n.webStatusPending),
                  selected: _filter == 'pending',
                  onSelected: (_) => setState(() => _filter = 'pending'),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: Text(l10n.adminAutoQuarantineBadge),
                  selected: _filter == 'urgent',
                  selectedColor: Colors.redAccent.withValues(alpha: 0.2),
                  onSelected: (_) => setState(() => _filter = 'urgent'),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('DMCA'),
                  selected: _filter == 'dmca',
                  onSelected: (_) => setState(() => _filter = 'dmca'),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Ban Appeal'),
                  selected: _filter == 'ban_appeal',
                  onSelected: (_) => setState(() => _filter = 'ban_appeal'),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: Text(l10n.all),
                  selected: _filter == 'all',
                  onSelected: (_) => setState(() => _filter = 'all'),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: Text(l10n.adminModerationArchiveTitle),
                  selected: _filter == 'archives',
                  onSelected: (_) {
                    setState(() => _filter = 'archives');
                    if (_archiveDocs.isEmpty) _loadArchives(reset: true);
                  },
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: _filter == 'archives'
              ? _buildArchivesView(l10n, isDark)
              : _loadingReports
                  ? const NotificationListSkeleton()
                  : RefreshIndicator(
                      onRefresh: () => _loadReports(reset: true),
                      child: filteredReports.isEmpty
                          ? ListView(
                              physics: const AlwaysScrollableScrollPhysics(),
                              children: [
                                const SizedBox(height: 80),
                                Center(child: Text(l10n.noRecordFound)),
                              ],
                            )
                          : ListView.separated(
                              physics: const AlwaysScrollableScrollPhysics(),
                              padding: const EdgeInsets.all(12),
                              itemCount: filteredReports.length +
                                  (_hasMoreReports ? 1 : 0),
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 10),
                              itemBuilder: (context, index) {
                                if (index >= filteredReports.length) {
                                  return Center(
                                    child: OutlinedButton.icon(
                                      onPressed: _loadingMoreReports
                                          ? null
                                          : () => _loadReports(),
                                      icon: _loadingMoreReports
                                          ? const SizedBox(
                                              width: 14,
                                              height: 14,
                                              child: CircularProgressIndicator(
                                                  strokeWidth: 2),
                                            )
                                          : const Icon(
                                              Icons.expand_more_rounded),
                                      label: Text(l10n.loadMore),
                                    ),
                                  );
                                }
                                final doc = filteredReports[index];
                                final data = doc.data();
                                final status =
                                    (data['status'] ?? 'pending').toString();
                                final isPending =
                                    status.toLowerCase() == 'pending' ||
                                        status.isEmpty;
                                final isAutoQuarantined =
                                    data['autoQuarantined'] == true ||
                                        data['priority'] == 'urgent';
                                final uniqueReporters =
                                    (data['uniqueReporterCount'] as num?)
                                        ?.toInt();
                                final targetType = _targetType(data);
                                final isHidden =
                                    data['moderationAction'] == 'hidden' ||
                                        isAutoQuarantined;
                                final targetId = (data['targetId'] ??
                                        data['postId'] ??
                                        data['reportedUserId'] ??
                                        data['storyId'] ??
                                        '')
                                    .toString();
                                final reportedUserId =
                                    (data['reportedUserId'] ??
                                            data['targetUserId'] ??
                                            '')
                                        .toString()
                                        .trim();
                                final reporterId = (data['reporterId'] ??
                                        data['userId'] ??
                                        l10n.statusUnknown)
                                    .toString();
                                final reason =
                                    (data['reason'] ?? data['details'] ?? '')
                                        .toString();
                                final labelTag =
                                    (data['labelTag'] ?? '').toString().trim();
                                final ts =
                                    data['createdAt'] ?? data['timestamp'];

                                return Container(
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? const Color(0xFF1A1A24)
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: isPending
                                          ? Colors.redAccent
                                              .withValues(alpha: 0.4)
                                          : Colors.grey.withValues(alpha: 0.25),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Wrap(
                                        spacing: 6,
                                        runSpacing: 6,
                                        crossAxisAlignment:
                                            WrapCrossAlignment.center,
                                        children: [
                                          if (isAutoQuarantined)
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 3),
                                              decoration: BoxDecoration(
                                                color: Colors.redAccent,
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                              child: Text(
                                                '${l10n.adminAutoQuarantineBadge}${uniqueReporters != null ? ' ($uniqueReporters)' : ''}',
                                                style: const TextStyle(
                                                  fontSize: 9.5,
                                                  fontWeight: FontWeight.w900,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8, vertical: 3),
                                            decoration: BoxDecoration(
                                              color: isPending
                                                  ? Colors.redAccent
                                                      .withValues(alpha: 0.14)
                                                  : Colors.green
                                                      .withValues(alpha: 0.14),
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                            ),
                                            child: Text(
                                              '${folioUpper(context, targetType)} · ${isHidden ? folioUpper(context, l10n.hideItem) : isPending ? folioUpper(context, l10n.webStatusPending) : folioUpper(context, status)}',
                                              style: TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.w800,
                                                color: isPending
                                                    ? Colors.redAccent
                                                    : Colors.green,
                                              ),
                                            ),
                                          ),
                                          if (labelTag.isNotEmpty)
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 7,
                                                      vertical: 3),
                                              decoration: BoxDecoration(
                                                color: Colors.deepPurple
                                                    .withValues(alpha: 0.16),
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                              child: Text(
                                                folioUpper(context, labelTag),
                                                style: const TextStyle(
                                                  fontSize: 9.5,
                                                  fontWeight: FontWeight.w800,
                                                  color: Colors.deepPurple,
                                                ),
                                              ),
                                            ),
                                          Text(
                                            _formatDate(ts),
                                            style: const TextStyle(
                                                fontSize: 11,
                                                color: Colors.grey),
                                          ),
                                        ],
                                      ),
                                      if (reason.isNotEmpty) ...[
                                        const SizedBox(height: 8),
                                        Text(
                                          reason,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                      const SizedBox(height: 6),
                                      Text(
                                        '${l10n.webAdminTargetLabel}: $targetId  ·  ${l10n.user}: $reporterId',
                                        style: const TextStyle(
                                            fontSize: 11, color: Colors.grey),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 10),
                                      Wrap(
                                        spacing: 8,
                                        runSpacing: 6,
                                        children: [
                                          if (const {
                                            'story',
                                            'chapter',
                                            'discussion_post',
                                            'discussion',
                                          }.contains(targetType))
                                            OutlinedButton.icon(
                                              onPressed: () =>
                                                  _openTarget(data),
                                              icon: const Icon(
                                                  Icons.open_in_new_rounded,
                                                  size: 16),
                                              label: Text(l10n.openAction),
                                            ),
                                          if (isHidden)
                                            OutlinedButton.icon(
                                              onPressed: _actionBusy
                                                  ? null
                                                  : () => _moderateWithPrompt(
                                                        reportId: doc.id,
                                                        data: data,
                                                        action: 'restore',
                                                        dialogTitle: l10n
                                                            .adminModerationRestore,
                                                        successMsg: l10n
                                                            .adminContentRestored,
                                                      ),
                                              icon: const Icon(
                                                  Icons.visibility_outlined,
                                                  size: 16),
                                              label: Text(
                                                  l10n.adminModerationRestore),
                                            )
                                          else if (isPending)
                                            OutlinedButton.icon(
                                              onPressed: _actionBusy
                                                  ? null
                                                  : () => _moderateWithPrompt(
                                                        reportId: doc.id,
                                                        data: data,
                                                        action: 'hide',
                                                        dialogTitle:
                                                            l10n.adminHideAndArchiveBtn,
                                                        dialogBody: l10n
                                                            .adminModerationHideConfirm,
                                                        successMsg: l10n
                                                            .adminContentHiddenArchived,
                                                      ),
                                              icon: const Icon(
                                                  Icons.visibility_off_outlined,
                                                  size: 16),
                                              label: Text(
                                                  l10n.adminHideAndArchiveBtn),
                                            ),
                                          if (reportedUserId.isNotEmpty) ...[
                                            OutlinedButton.icon(
                                              onPressed: _actionBusy
                                                  ? null
                                                  : () => _moderateWithPrompt(
                                                        reportId: doc.id,
                                                        data: data,
                                                        action: 'warn_user',
                                                        dialogTitle:
                                                            l10n.reportUser,
                                                      ),
                                              icon: const Icon(
                                                Icons.warning_amber_rounded,
                                                size: 16,
                                                color: Colors.amber,
                                              ),
                                              label: Text(l10n.reportUser),
                                            ),
                                            OutlinedButton.icon(
                                              onPressed: _actionBusy
                                                  ? null
                                                  : () => _banReportedUser(
                                                      doc.id, data),
                                              icon: const Icon(
                                                Icons.block_rounded,
                                                size: 16,
                                                color: Colors.redAccent,
                                              ),
                                              label: Text(
                                                l10n.ban,
                                                style: const TextStyle(
                                                    color: Colors.redAccent),
                                              ),
                                            ),
                                          ],
                                          if (isPending) ...[
                                            OutlinedButton.icon(
                                              onPressed: _actionBusy
                                                  ? null
                                                  : () => _moderateWithPrompt(
                                                        reportId: doc.id,
                                                        data: data,
                                                        action: 'resolve',
                                                        dialogTitle:
                                                            l10n.webStatusApproved,
                                                      ),
                                              icon: const Icon(
                                                  Icons.check_circle_outline,
                                                  size: 16),
                                              label:
                                                  Text(l10n.webStatusApproved),
                                            ),
                                            OutlinedButton.icon(
                                              onPressed: _actionBusy
                                                  ? null
                                                  : () => _moderateWithPrompt(
                                                        reportId: doc.id,
                                                        data: data,
                                                        action: 'dismiss',
                                                        dialogTitle:
                                                            l10n.dismiss,
                                                      ),
                                              icon: const Icon(
                                                  Icons.close_rounded,
                                                  size: 16),
                                              label: Text(l10n.dismiss),
                                            ),
                                          ],
                                          if (!isHidden)
                                            TextButton.icon(
                                              onPressed: _actionBusy
                                                  ? null
                                                  : () =>
                                                      _callAdminModerateReport(
                                                        reportId: doc.id,
                                                        action: 'delete_report',
                                                      ),
                                              icon: const Icon(
                                                  Icons.delete_outline,
                                                  size: 16,
                                                  color: Colors.redAccent),
                                              label: Text(
                                                l10n.delete,
                                                style: const TextStyle(
                                                    color: Colors.redAccent),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                    ),
        ),
      ],
    );
  }
}
