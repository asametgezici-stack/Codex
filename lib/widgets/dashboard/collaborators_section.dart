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
  bool _busy = false;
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
      await FirebaseFunctions.instance.httpsCallable('inviteCoAuthor').call({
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
      await FirebaseFunctions.instance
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
      await FirebaseFunctions.instance.httpsCallable('removeCoAuthor').call({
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
                                  Row(
                                    children: [
                                      Flexible(
                                        child: Text(
                                          entry.name,
                                          style: FolioTypography.display(
                                            fontSize: 14.5,
                                            color: t.inkPrimary,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      const SizedBox(width: 6),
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
