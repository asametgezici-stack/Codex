import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/user_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../utils/co_author_helper.dart';
import '../mobile/folio_bento.dart';
import '../mobile/folio_buttons.dart';

class CollaboratorsSection extends StatefulWidget {
  final String storyId;
  final List<String> coAuthorIds;
  final String authorId;
  final String currentUserId;

  const CollaboratorsSection({
    super.key,
    required this.storyId,
    required this.coAuthorIds,
    required this.authorId,
    required this.currentUserId,
  });

  @override
  State<CollaboratorsSection> createState() => _CollaboratorsSectionState();
}

class _CollaboratorsSectionState extends State<CollaboratorsSection> {
  final UserService _userService = UserService.instance;
  final FirebaseFunctions _functions =
      FirebaseFunctions.instanceFor(region: 'us-central1');
  bool _busy = false;
  bool _savingSplits = false;
  Map<String, int>? _draftSplits;
  Map<String, Map<String, dynamic>> _userCache = {};

  Future<void> _ensureUsersLoaded(List<String> uids) async {
    final missing = uids.where((id) => id.isNotEmpty && !_userCache.containsKey(id)).toList();
    if (missing.isEmpty) return;
    try {
      final fetched = await _userService.getUsersByIds(missing);
      if (!mounted) return;
      setState(() {
        final next = Map<String, Map<String, dynamic>>.from(_userCache);
        for (final u in fetched) {
          final id = (u['uid'] ?? '').toString();
          if (id.isNotEmpty) next[id] = u;
        }
        _userCache = next;
      });
    } catch (_) {}
  }

  Future<void> _inviteCollaborator(String targetUid, String displayName) async {
    if (_busy) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    try {
      await _functions.httpsCallable('inviteCoAuthor').call({
        'storyId': widget.storyId,
        'targetUserId': targetUid,
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.coAuthorInviteSent(displayName)),
          backgroundColor: const Color(0xFF0F766E),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceAll(RegExp(r'^\[.*?\]\s*'), '')),
          backgroundColor: Colors.redAccent,
        ),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _cancelInvite(String inviteId) async {
    if (_busy) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    try {
      await _functions
          .httpsCallable('cancelCoAuthorInvite')
          .call({'inviteId': inviteId});
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.coAuthorInviteCancelled),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString()), backgroundColor: Colors.redAccent),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _removeCollaborator(String targetUid, {bool isSelfLeave = false}) async {
    if (_busy) return;
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          isSelfLeave ? l10n.coAuthorLeaveTitle : l10n.coAuthorRemoveTitle,
        ),
        content: Text(
          isSelfLeave ? l10n.coAuthorLeaveConfirm : l10n.coAuthorRemoveConfirm,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              isSelfLeave ? l10n.coAuthorLeaveBtn : l10n.remove,
              style: const TextStyle(color: Colors.redAccent),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _busy = true);
    try {
      await _functions.httpsCallable('removeCoAuthor').call({
        'storyId': widget.storyId,
        'targetUserId': targetUid,
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isSelfLeave ? l10n.coAuthorLeftSuccess : l10n.coAuthorRemovedSuccess,
          ),
        ),
      );
      if (isSelfLeave && Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString()), backgroundColor: Colors.redAccent),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Map<String, int> _parseServerSplits(
    Map<String, dynamic> storyData,
    List<String> coIds,
  ) {
    final raw = storyData['coAuthorRevenueSplits'];
    final result = <String, int>{};
    int runningTotal = 0;
    for (final uid in coIds) {
      if (uid == widget.authorId) continue;
      int pct = 0;
      if (raw is Map && raw[uid] is num) {
        pct = (raw[uid] as num).round().clamp(0, 90);
      }
      final capped = pct.clamp(0, (90 - runningTotal).clamp(0, 90));
      result[uid] = capped;
      runningTotal += capped;
    }
    return result;
  }

  Map<String, int> _resolveEffectiveSplits(
    Map<String, int> serverSplits,
    List<String> coIds,
  ) {
    if (_draftSplits == null) return serverSplits;
    final out = <String, int>{};
    int runningTotal = 0;
    for (final uid in coIds) {
      if (uid == widget.authorId) continue;
      final raw = _draftSplits![uid] ?? serverSplits[uid] ?? 0;
      final capped = raw.clamp(0, (90 - runningTotal).clamp(0, 90));
      out[uid] = capped;
      runningTotal += capped;
    }
    return out;
  }

  bool _hasUnsavedSplitChanges(
    Map<String, int> serverSplits,
    Map<String, int> effectiveSplits,
  ) {
    for (final entry in effectiveSplits.entries) {
      if ((serverSplits[entry.key] ?? 0) != entry.value) return true;
    }
    return false;
  }

  void _updateDraftSplit(
    String targetUid,
    int nextPct,
    Map<String, int> currentEffective,
  ) {
    int otherSum = 0;
    for (final e in currentEffective.entries) {
      if (e.key != targetUid) otherSum += e.value;
    }
    final maxAllowed = (90 - otherSum).clamp(0, 90);
    final clamped = nextPct.clamp(0, maxAllowed);
    setState(() {
      _draftSplits = {
        ...currentEffective,
        targetUid: clamped,
      };
    });
  }

  Future<void> _saveRevenueSplits(
    List<String> liveCoIds,
    Map<String, int> effectiveSplits,
  ) async {
    if (_savingSplits) return;
    final l10n = AppLocalizations.of(context)!;
    final splitsToSave = <String, int>{};
    int running = 0;
    for (final uid in liveCoIds) {
      if (uid == widget.authorId) continue;
      final rawPct = (effectiveSplits[uid] ?? 0).clamp(0, 90);
      final allowed = rawPct.clamp(0, (90 - running).clamp(0, 90));
      if (allowed > 0) {
        splitsToSave[uid] = allowed;
        running += allowed;
      }
    }

    setState(() => _savingSplits = true);
    try {
      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .update({
        'coAuthorRevenueSplits': splitsToSave,
        'updatedAt': FieldValue.serverTimestamp(),
      });
      if (!mounted) return;
      setState(() {
        _draftSplits = null;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.updated),
          backgroundColor: const Color(0xFF0F766E),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceAll(RegExp(r'^\[.*?\]\s*'), '')),
          backgroundColor: Colors.redAccent,
        ),
      );
    } finally {
      if (mounted) setState(() => _savingSplits = false);
    }
  }

  Widget _buildRevenueSplitCard({
    required BuildContext context,
    required FolioTokens t,
    required AppLocalizations l10n,
    required bool isOwner,
    required List<String> liveCoIds,
    required List<CoAuthorEntry> roster,
    required Map<String, int> serverSplits,
  }) {
    final isTr = Localizations.localeOf(context).languageCode == 'tr';
    final effectiveSplits = _resolveEffectiveSplits(serverSplits, liveCoIds);
    final coEntries = roster.where((e) => !e.isPrimary).toList();
    if (coEntries.isEmpty) return const SizedBox.shrink();

    final leadEntry = roster.where((e) => e.isPrimary).firstOrNull;
    final totalCoShare =
        effectiveSplits.values.fold<int>(0, (acc, v) => acc + v).clamp(0, 90);
    final leadShare = (100 - totalCoShare).clamp(10, 100);
    final hasUnsaved =
        isOwner && _hasUnsavedSplitChanges(serverSplits, effectiveSplits);

    return FolioBentoCard(
      padding: const EdgeInsets.all(14),
      borderRadius: FolioMetrics.midRadius,
      borderColor: t.signalCoral.withValues(alpha: 0.32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: t.signalCoral.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.pie_chart_rounded,
                  size: 17,
                  color: t.signalCoral,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.ecoV2StudioCoAuthorSplit,
                  style: FolioTypography.display(
                    fontSize: 14.5,
                    color: t.inkPrimary,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              FolioMonoBadge(
                label: '${l10n.coAuthorLeadBadge} $leadShare%',
                backgroundColor:
                    (leadEntry?.color ?? t.signalCoral).withValues(alpha: 0.14),
                textColor: leadEntry?.color ?? t.signalCoral,
                borderColor:
                    (leadEntry?.color ?? t.signalCoral).withValues(alpha: 0.35),
                fontSize: 9.5,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            isTr
                ? 'Ortak yazarlara toplam %0–90 gelir payı atayabilirsin. Kalan pay (%$leadShare) ana yazara aktarılır.'
                : 'Assign 0–90% total revenue share to co-authors. The remaining $leadShare% goes to the lead author.',
            style: FolioTypography.body(fontSize: 12, color: t.inkSecondary),
          ),
          const SizedBox(height: 12),
          // Stacked visual split allocation bar
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              height: 10,
              child: Row(
                children: [
                  if (leadShare > 0)
                    Expanded(
                      flex: leadShare,
                      child: Container(
                        color: leadEntry?.color ?? t.signalCoral,
                      ),
                    ),
                  ...coEntries.map((co) {
                    final pct = effectiveSplits[co.uid] ?? 0;
                    if (pct <= 0) return const SizedBox.shrink();
                    return Expanded(
                      flex: pct,
                      child: Container(color: co.color),
                    );
                  }),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          ...coEntries.map((co) {
            final pct = effectiveSplits[co.uid] ?? 0;
            final otherSum = totalCoShare - pct;
            final maxForThis = (90 - otherSum).clamp(0, 90);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 6),
                decoration: BoxDecoration(
                  color: t.surfaceElevated,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: co.color.withValues(alpha: 0.3),
                    width: FolioMetrics.hairline,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 9,
                          height: 9,
                          decoration: BoxDecoration(
                            color: co.color,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            co.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: FolioTypography.body(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: t.inkPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        FolioMonoBadge(
                          label: '$pct%',
                          backgroundColor: co.color.withValues(alpha: 0.14),
                          textColor: co.color,
                          borderColor: co.color.withValues(alpha: 0.35),
                          fontSize: 10.5,
                        ),
                      ],
                    ),
                    if (isOwner) ...[
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          FolioIconButton(
                            icon: Icons.remove_rounded,
                            size: 30,
                            onPressed: (!_savingSplits && pct > 0)
                                ? () => _updateDraftSplit(
                                      co.uid,
                                      (pct - 5).clamp(0, maxForThis),
                                      effectiveSplits,
                                    )
                                : null,
                          ),
                          Expanded(
                            child: SliderTheme(
                              data: SliderThemeData(
                                activeTrackColor: co.color,
                                inactiveTrackColor: t.borderSubtle,
                                thumbColor: co.color,
                                overlayColor: co.color.withValues(alpha: 0.14),
                                trackHeight: 3.5,
                              ),
                              child: Slider(
                                min: 0,
                                max: 90,
                                divisions: 90,
                                value: pct.toDouble(),
                                onChanged: _savingSplits
                                    ? null
                                    : (val) => _updateDraftSplit(
                                          co.uid,
                                          val.round(),
                                          effectiveSplits,
                                        ),
                              ),
                            ),
                          ),
                          FolioIconButton(
                            icon: Icons.add_rounded,
                            size: 30,
                            onPressed: (!_savingSplits && pct < maxForThis)
                                ? () => _updateDraftSplit(
                                      co.uid,
                                      (pct + 5).clamp(0, maxForThis),
                                      effectiveSplits,
                                    )
                                : null,
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
          if (totalCoShare > 50)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(
                isTr
                    ? 'Not: Bölüm kilidi ve toplu satın alma dağıtımları sunucuda en fazla %50, patronaj dağıtımları en fazla %80 ortak payı uygular.'
                    : 'Note: Server payouts cap co-author splits at 50% for chapter unlocks/bundles and 80% for patronage.',
                style: FolioTypography.body(
                  fontSize: 11,
                  color: t.statusWarning,
                ),
              ),
            ),
          if (isOwner)
            Row(
              children: [
                if (hasUnsaved)
                  TextButton(
                    onPressed: _savingSplits
                        ? null
                        : () => setState(() => _draftSplits = null),
                    child: Text(
                      l10n.reset,
                      style: FolioTypography.mono(
                        fontSize: 11.5,
                        color: t.inkMuted,
                      ),
                    ),
                  ),
                const Spacer(),
                FolioTactileButton(
                  label: _savingSplits ? l10n.saving : l10n.save,
                  leadingIcon: Icons.check_rounded,
                  variant: FolioButtonVariant.primaryCoral,
                  height: 38,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  onPressed: (hasUnsaved && !_savingSplits)
                      ? () => _saveRevenueSplits(liveCoIds, effectiveSplits)
                      : null,
                ),
              ],
            ),
        ],
      ),
    );
  }

  void _showUserSearch(List<String> excludeIds) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _UserSearchSheet(
        excludeIds: excludeIds,
        onUserSelected: (userData) {
          Navigator.pop(ctx);
          final uid = (userData['uid'] ?? '').toString();
          final name = (userData['name'] ?? userData['username'] ?? AppLocalizations.of(context)!.author).toString();
          if (uid.isNotEmpty) {
            _inviteCollaborator(uid, name);
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final isOwner = widget.currentUserId == widget.authorId;

    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .snapshots(),
      builder: (context, storySnap) {
        final storyData =
            (storySnap.data?.data() as Map<String, dynamic>?) ??
                {
                  'authorId': widget.authorId,
                  'coAuthorIds': widget.coAuthorIds,
                };
        final liveCoIds = CoAuthorHelper.parseCoAuthorIds(storyData);
        final roster = CoAuthorHelper.getAuthorsRoster(storyData);
        final serverSplits = _parseServerSplits(storyData, liveCoIds);
        final serverTotalCoShare =
            serverSplits.values.fold<int>(0, (acc, v) => acc + v).clamp(0, 90);
        final isCoAuthor = liveCoIds.contains(widget.currentUserId);
        if (liveCoIds.isNotEmpty) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _ensureUsersLoaded([widget.authorId, ...liveCoIds]);
          });
        }

        return StreamBuilder<QuerySnapshot>(
          stream: isOwner
              ? FirebaseFirestore.instance
                  .collection('coauthor_invites')
                  .where('storyId', isEqualTo: widget.storyId)
                  .snapshots()
              : const Stream.empty(),
          builder: (context, inviteSnap) {
            final pendingInvites = (inviteSnap.data?.docs ?? []).where((d) {
              final m = d.data() as Map<String, dynamic>?;
              return m != null && m['status'] == 'pending';
            }).toList();
            final pendingUids = pendingInvites
                .map((d) => ((d.data() as Map<String, dynamic>)['inviteeId'] ?? '').toString())
                .where((s) => s.isNotEmpty)
                .toList();

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FolioSectionHeader(title: l10n.coAuthors),
                  const SizedBox(height: 6),
                  Text(
                    l10n.coAuthorIntroDesc,
                    style: FolioTypography.body(fontSize: 13, color: t.inkSecondary),
                  ),
                  if (isOwner) ...[
                    const SizedBox(height: 14),
                    FolioTactileButton(
                      label: l10n.coAuthorInviteBtn,
                      leadingIcon: Icons.person_add_rounded,
                      variant: FolioButtonVariant.primaryCoral,
                      expanded: true,
                      onPressed: _busy
                          ? null
                          : () => _showUserSearch([
                                widget.authorId,
                                ...liveCoIds,
                                ...pendingUids,
                              ]),
                    ),
                  ],
                  if (!isOwner && isCoAuthor) ...[
                    const SizedBox(height: 14),
                    FolioTactileButton(
                      label: l10n.coAuthorLeaveTitle,
                      leadingIcon: Icons.exit_to_app_rounded,
                      variant: FolioButtonVariant.outlineHairline,
                      expanded: true,
                      onPressed: _busy
                          ? null
                          : () => _removeCollaborator(
                                widget.currentUserId,
                                isSelfLeave: true,
                              ),
                    ),
                  ],

                  // Active Authors & Assigned Colors
                  const SizedBox(height: 20),
                  Text(
                    l10n.coAuthorRosterColorsUpper,
                    style: FolioTypography.mono(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w800,
                      color: t.inkMuted,
                      letterSpacing: 1.1,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...roster.map((entry) {
                    final cached = _userCache[entry.uid];
                    final pic = (cached?['profilePic'] ?? entry.photoUrl).toString();
                    final username = (cached?['username'] ?? '').toString();
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: FolioBentoCard(
                        padding: const EdgeInsets.all(12),
                        borderRadius: FolioMetrics.midRadius,
                        borderColor: entry.color.withValues(alpha: 0.4),
                        child: Row(
                          children: [
                            Stack(
                              children: [
                                CircleAvatar(
                                  radius: 22,
                                  backgroundColor: entry.color.withValues(alpha: 0.14),
                                  backgroundImage: (pic.startsWith('http') &&
                                          !pic.contains('picsum.photos'))
                                      ? NetworkImage(pic)
                                      : null,
                                  child: (!pic.startsWith('http') ||
                                          pic.contains('picsum.photos'))
                                      ? Icon(Icons.person_rounded,
                                          size: 18, color: entry.color)
                                      : null,
                                ),
                                Positioned(
                                  right: 0,
                                  bottom: 0,
                                  child: Container(
                                    width: 12,
                                    height: 12,
                                    decoration: BoxDecoration(
                                      color: entry.color,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: t.surfaceCard,
                                        width: 2,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Wrap(
                                    spacing: 6,
                                    runSpacing: 4,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    children: [
                                      Text(
                                        entry.name,
                                        style: FolioTypography.display(
                                          fontSize: 14.5,
                                          color: t.inkPrimary,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      FolioMonoBadge(
                                        label: entry.isPrimary
                                            ? l10n.coAuthorLeadBadge
                                            : l10n.coAuthorBadgeUpper,
                                        backgroundColor:
                                            entry.color.withValues(alpha: 0.14),
                                        textColor: entry.color,
                                        borderColor:
                                            entry.color.withValues(alpha: 0.38),
                                        fontSize: 9,
                                      ),
                                      if (liveCoIds.isNotEmpty)
                                        FolioMonoBadge(
                                          label: entry.isPrimary
                                              ? '${100 - serverTotalCoShare}%'
                                              : '${serverSplits[entry.uid] ?? 0}%',
                                          backgroundColor: t.surfaceElevated,
                                          textColor: t.inkSecondary,
                                          borderColor: t.borderSubtle,
                                          fontSize: 9,
                                        ),
                                    ],
                                  ),
                                  if (username.isNotEmpty) ...[
                                    const SizedBox(height: 2),
                                    Text(
                                      username.startsWith('@')
                                          ? username
                                          : '@$username',
                                      style: FolioTypography.mono(
                                          fontSize: 11, color: t.inkMuted),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            if (isOwner && !entry.isPrimary)
                              FolioIconButton(
                                icon: Icons.remove_circle_outline_rounded,
                                size: 36,
                                iconColor: t.statusDanger,
                                tooltip: l10n.ortakliktanCikar,
                                onPressed: _busy
                                    ? null
                                    : () => _removeCollaborator(entry.uid),
                              ),
                          ],
                        ),
                      ),
                    );
                  }),

                  // Co-Author Revenue Splits Control (Lead Author editable, Co-Author read-only)
                  if (liveCoIds.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    _buildRevenueSplitCard(
                      context: context,
                      t: t,
                      l10n: l10n,
                      isOwner: isOwner,
                      liveCoIds: liveCoIds,
                      roster: roster,
                      serverSplits: serverSplits,
                    ),
                  ],

                  // Pending Invites List (Owner View)
                  if (isOwner && pendingInvites.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Text(
                      l10n.coAuthorPendingInvitesUpper,
                      style: FolioTypography.mono(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        color: t.inkMuted,
                        letterSpacing: 1.1,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ...pendingInvites.map((doc) {
                      final data = doc.data() as Map<String, dynamic>;
                      final name = (data['inviteeName'] ?? l10n.author).toString();
                      final pic = (data['inviteePic'] ?? '').toString();
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: FolioBentoCard(
                          padding: const EdgeInsets.all(12),
                          borderRadius: FolioMetrics.midRadius,
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 18,
                                backgroundColor: t.surfaceElevated,
                                backgroundImage: pic.startsWith('http')
                                    ? NetworkImage(pic)
                                    : null,
                                child: !pic.startsWith('http')
                                    ? Icon(Icons.mail_outline_rounded,
                                        size: 16, color: t.inkMuted)
                                    : null,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      name,
                                      style: FolioTypography.display(
                                        fontSize: 14,
                                        color: t.inkPrimary,
                                      ),
                                    ),
                                    Text(
                                      l10n.coAuthorAwaitingAcceptance,
                                      style: FolioTypography.mono(
                                        fontSize: 10.5,
                                        color: t.statusWarning,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              TextButton(
                                onPressed: _busy ? null : () => _cancelInvite(doc.id),
                                child: Text(
                                  l10n.cancel,
                                  style: FolioTypography.mono(
                                    fontSize: 11,
                                    color: t.statusDanger,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _UserSearchSheet extends StatefulWidget {
  final Function(Map<String, dynamic>) onUserSelected;
  final List<String> excludeIds;

  const _UserSearchSheet({required this.onUserSelected, required this.excludeIds});

  @override
  State<_UserSearchSheet> createState() => _UserSearchSheetState();
}

class _UserSearchSheetState extends State<_UserSearchSheet> {
  final UserService _userService = UserService.instance;
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>> _results = [];
  bool _isSearching = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _onSearch(String val) async {
    final clean = val.trim().replaceAll('@', '').toLowerCase();
    if (clean.length < 2) {
      if (mounted) setState(() => _results = []);
      return;
    }
    setState(() => _isSearching = true);
    try {
      final byName = await _userService.searchUsers(clean);
      final byUsernameSnap = await FirebaseFirestore.instance
          .collection('users')
          .where('username', isGreaterThanOrEqualTo: clean)
          .where('username', isLessThanOrEqualTo: '$clean\uf8ff')
          .limit(10)
          .get()
          .catchError((_) => throw Exception('skip'));
      final merged = <String, Map<String, dynamic>>{};
      for (final u in byName) {
        final uid = (u['uid'] ?? '').toString();
        if (uid.isNotEmpty && !widget.excludeIds.contains(uid)) {
          merged[uid] = u;
        }
      }
      for (final d in byUsernameSnap.docs) {
        if (!widget.excludeIds.contains(d.id) && !merged.containsKey(d.id)) {
          final m = Map<String, dynamic>.from(d.data());
          m['uid'] = d.id;
          merged[d.id] = m;
        }
      }
      if (mounted) {
        setState(() {
          _results = merged.values.toList();
          _isSearching = false;
        });
      }
    } catch (_) {
      final byName = await _userService.searchUsers(clean);
      if (mounted) {
        setState(() {
          _results = byName
              .where((u) => !widget.excludeIds.contains(u['uid']))
              .toList();
          _isSearching = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    return Container(
      height: 520,
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(FolioMetrics.outerRadius),
        ),
        border: Border.all(
          color: t.borderSubtle,
          width: FolioMetrics.hairline,
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 10),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: t.inkMuted.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 16, 10),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.ortakYazarAraEkle,
                    style: FolioTypography.display(
                      fontSize: 18,
                      color: t.inkPrimary,
                    ),
                  ),
                ),
                FolioIconButton(
                  icon: Icons.close_rounded,
                  size: 36,
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearch,
              autofocus: true,
              style: FolioTypography.body(color: t.inkPrimary),
              decoration: InputDecoration(
                hintText: l10n.searchUserHint,
                hintStyle: FolioTypography.body(color: t.inkMuted),
                prefixIcon: Icon(Icons.search_rounded, color: t.signalCoral),
                filled: true,
                fillColor: t.surfaceElevated,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  borderSide: BorderSide(color: t.borderSubtle),
                ),
              ),
            ),
          ),
          Expanded(
            child: _isSearching
                ? Center(child: CircularProgressIndicator(color: t.signalCoral))
                : _results.isEmpty
                    ? Center(
                        child: Text(
                          _searchController.text.trim().length < 2
                              ? l10n.searchUserHint
                              : l10n.noResultsFound,
                          style: FolioTypography.body(color: t.inkMuted),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: _results.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final u = _results[index];
                          final pic = (u['profilePic'] ?? '').toString();
                          final name = (u['name'] ?? u['username'] ?? l10n.author).toString();
                          final handle = (u['username'] ?? '').toString();
                          return FolioBentoCard(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                            borderRadius: FolioMetrics.midRadius,
                            onTap: () => widget.onUserSelected(u),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 20,
                                  backgroundColor: t.surfaceElevated,
                                  backgroundImage: pic.startsWith('http')
                                      ? NetworkImage(pic)
                                      : null,
                                  child: !pic.startsWith('http')
                                      ? Icon(Icons.person_rounded,
                                          size: 18, color: t.inkMuted)
                                      : null,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        name,
                                        style: FolioTypography.display(
                                          fontSize: 14,
                                          color: t.inkPrimary,
                                        ),
                                      ),
                                      if (handle.isNotEmpty)
                                        Text(
                                          handle.startsWith('@')
                                              ? handle
                                              : '@$handle',
                                          style: FolioTypography.mono(
                                            fontSize: 11,
                                            color: t.inkMuted,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                Icon(Icons.send_rounded,
                                    size: 18, color: t.signalCoral),
                              ],
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}
