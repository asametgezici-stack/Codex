import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/theme/channel_theme.dart';
import 'package:codex_app/theme/mobile_folio_theme.dart';
import 'package:codex_app/widgets/common/codex_cached_image.dart';
import 'package:codex_app/widgets/mobile/folio_bento.dart';
import 'package:codex_app/widgets/skeleton/skeleton_loaders.dart';
import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class ChannelMemberDrawer extends StatefulWidget {
  final String channelId;
  final String ownerId;
  final String? roomId; // Optional: Show room members
  final Function(Map<String, dynamic> user, String? role) onUserTap;

  const ChannelMemberDrawer({
    super.key,
    required this.channelId,
    required this.ownerId,
    this.roomId,
    required this.onUserTap,
  });

  @override
  State<ChannelMemberDrawer> createState() => _ChannelMemberDrawerState();
}

class _CachedDrawerUser {
  final Map<String, dynamic> data;
  final DateTime fetchedAt;
  _CachedDrawerUser(this.data, this.fetchedAt);
  bool get isFresh =>
      DateTime.now().difference(fetchedAt) < const Duration(minutes: 5);
}

class _ChannelMemberDrawerState extends State<ChannelMemberDrawer> {
  static final Map<String, _CachedDrawerUser> _userCache = {};
  static const int _memberLimit = 40;

  String _searchQuery = "";
  final TextEditingController _searchController = TextEditingController();
  Timer? _searchDebounce;
  List<Map<String, dynamic>> _members = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadMembers();
  }

  @override
  void didUpdateWidget(covariant ChannelMemberDrawer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.channelId != widget.channelId ||
        oldWidget.roomId != widget.roomId) {
      _loadMembers();
    }
  }

  Future<void> _loadMembers({bool forceRefresh = false}) async {
    if (!mounted) return;
    setState(() => _loading = true);
    try {
      final Query<Map<String, dynamic>> query = widget.roomId != null
          ? FirebaseFirestore.instance
              .collection('channels')
              .doc(widget.channelId)
              .collection('rooms')
              .doc(widget.roomId)
              .collection('members')
              .limit(_memberLimit)
          : FirebaseFirestore.instance
              .collection('channels')
              .doc(widget.channelId)
              .collection('members')
              .limit(_memberLimit);
      final snap = await query.get();
      final resolved = await _resolveUsers(snap.docs, forceRefresh: forceRefresh);
      if (mounted) {
        setState(() {
          _members = resolved;
          _loading = false;
        });
      }
    } catch (e) {
      debugPrint('Member drawer load error: $e');
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  bool _isOnline(Map<String, dynamic> user) {
    // Check 'lastSeen'
    if (user['lastSeen'] == null) return false;
    final lastSeen = (user['lastSeen'] as Timestamp).toDate();
    final difference = DateTime.now().difference(lastSeen);
    return difference.inMinutes < 5; // 5 minute threshold for "Online"
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    return Drawer(
      backgroundColor: t.bgCanvas,
      child: Column(
        children: [
          Builder(builder: (context) {
            final l10n = AppLocalizations.of(context)!;
            return Container(
              padding: EdgeInsets.fromLTRB(
                16,
                MediaQuery.of(context).padding.top + 18,
                16,
                16,
              ),
              decoration: BoxDecoration(
                color: t.surfaceCard,
                border: Border(
                  bottom: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      FolioMonoBadge(
                        label: folioUpper(context, l10n.members),
                        fontSize: 12,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 5,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: Icon(Icons.refresh_rounded,
                            size: 18, color: t.inkMuted),
                        visualDensity: VisualDensity.compact,
                        onPressed: () => _loadMembers(forceRefresh: true),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _searchController,
                    style: FolioTypography.body(color: t.inkPrimary, fontSize: 13.5),
                    decoration: ChannelTheme.inputDecoration(
                      label: l10n.searchMembers,
                      icon: Icons.search_rounded,
                      context: context,
                    ),
                    onChanged: (val) {
                      _searchDebounce?.cancel();
                      _searchDebounce = Timer(const Duration(milliseconds: 350), () {
                        if (mounted) {
                          setState(() {
                            _searchQuery = val.trim().toLowerCase();
                          });
                        }
                      });
                    },
                  ),
                ],
              ),
            );
          }),
          Expanded(
            child: _loading
                ? const NotificationListSkeleton(count: 5)
                : Builder(
                    builder: (context) {
                      var allMembers = List<Map<String, dynamic>>.from(_members);

                      if (_searchQuery.isNotEmpty) {
                        allMembers = allMembers.where((m) {
                          final name =
                              (m['user']['name'] ?? m['user']['username'] ?? '')
                                  .toString()
                                  .toLowerCase();
                          return name.contains(_searchQuery);
                        }).toList();
                      }

                      int roleRank(Map<String, dynamic> m) {
                        if (m['id'] == widget.ownerId) return 0;
                        final r = (m['role'] ?? 'member').toString();
                        if (r == 'admin') return 1;
                        if (r == 'moderator') return 2;
                        return 3;
                      }

                      allMembers.sort((a, b) {
                        final aOnline = _isOnline(a['user']);
                        final bOnline = _isOnline(b['user']);
                        if (aOnline && !bOnline) return -1;
                        if (!aOnline && bOnline) return 1;

                        final rankDiff = roleRank(a).compareTo(roleRank(b));
                        if (rankDiff != 0) return rankDiff;
                        final aName = (a['user']['name'] ?? '').toString();
                        final bName = (b['user']['name'] ?? '').toString();
                        return aName.compareTo(bName);
                      });

                      final onlineMembers = allMembers
                          .where((m) => _isOnline(m['user']))
                          .toList();
                      final offlineMembers = allMembers
                          .where((m) => !_isOnline(m['user']))
                          .toList();

                      return RefreshIndicator(
                        color: t.signalCoral,
                        onRefresh: () => _loadMembers(forceRefresh: true),
                        child: ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          children: [
                            if (onlineMembers.isNotEmpty) ...[
                              _buildSectionHeader(
                                  "${AppLocalizations.of(context)!.online} — ${onlineMembers.length}"),
                              ...onlineMembers.map((m) => _buildMemberTile(m)),
                            ],
                            if (offlineMembers.isNotEmpty) ...[
                              _buildSectionHeader(
                                  "${AppLocalizations.of(context)!.offline} — ${offlineMembers.length}"),
                              ...offlineMembers.map((m) => _buildMemberTile(m)),
                            ],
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

  /// BILLING-SAFE: Cached 5-min user lookup (ZERO Firestore reads when searching!)
  Future<List<Map<String, dynamic>>> _resolveUsers(
    List<QueryDocumentSnapshot<Map<String, dynamic>>> memberDocs, {
    bool forceRefresh = false,
  }) async {
    final List<Future<Map<String, dynamic>?>> futures = [];
    for (final doc in memberDocs) {
      final data = doc.data();
      final uid = (data['userId'] ?? doc.id).toString();
      if (uid.isEmpty) continue;
      final cached = _userCache[uid];
      if (!forceRefresh && cached != null && cached.isFresh) {
        futures.add(Future.value({
          'member': data,
          'user': cached.data,
          'role': data['role'],
          'id': uid,
        }));
      } else {
        futures.add(FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .get()
            .then((snap) {
          if (!snap.exists) return null;
          final userData = Map<String, dynamic>.from(snap.data() ?? {});
          userData['uid'] = uid;
          _userCache[uid] = _CachedDrawerUser(userData, DateTime.now());
          return {
            'member': data,
            'user': userData,
            'role': data['role'],
            'id': uid,
          };
        }).catchError((_) => null));
      }
    }
    final results = await Future.wait(futures);
    return results.whereType<Map<String, dynamic>>().toList();
  }

  Widget _buildSectionHeader(String title) {
    final t = context.folio;
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 8, left: 10),
      child: Text(
        title.toUpperCase(),
        style: FolioTypography.mono(
          color: t.inkMuted,
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.9,
        ),
      ),
    );
  }

  Widget _buildMemberTile(Map<String, dynamic> data) {
    final t = context.folio;
    final user = Map<String, dynamic>.from(data['user'] as Map);
    final member = data['member'] is Map
        ? Map<String, dynamic>.from(data['member'] as Map)
        : const <String, dynamic>{};
    final role = (data['role'] ?? 'member').toString();
    final isOnline = _isOnline(user);
    final mutedTs = member['mutedUntil'];
    final DateTime? mutedUntil =
        mutedTs is Timestamp ? mutedTs.toDate() : null;
    final bool isMuted =
        mutedUntil != null && mutedUntil.isAfter(DateTime.now());
    if (isMuted) {
      user['_mutedUntil'] = mutedUntil;
    }
    final bool isTr = Localizations.localeOf(context).languageCode == 'tr';

    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => widget.onUserTap(user, role),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
          child: Row(
            children: [
              Stack(
                children: [
                  CodexAvatar(
                    imageUrl: (user['profilePic'] ?? user['photoUrl'] ?? '').toString(),
                    name: (user['name'] ?? user['username'] ?? '').toString(),
                    radius: 18,
                  ),
                  Positioned(
                    right: -1,
                    bottom: -1,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: isOnline ? t.statusSuccess : t.inkMuted,
                        shape: BoxShape.circle,
                        border: Border.all(color: t.bgCanvas, width: 2),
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
                    Text(
                      user['name'] ?? user['username'] ?? AppLocalizations.of(context)!.statusUnknown,
                      style: FolioTypography.body(
                        color: isOnline ? t.inkPrimary : t.inkSecondary,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Wrap(
                      spacing: 6,
                      runSpacing: 2,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        if (user['uid'] == widget.ownerId)
                          Text(
                            AppLocalizations.of(context)!.owner.toUpperCase(),
                            style: FolioTypography.mono(
                              color: t.signalCoral,
                              fontSize: 9.5,
                              fontWeight: FontWeight.w700,
                            ),
                          )
                        else if (role == 'admin')
                          Text(
                            AppLocalizations.of(context)!.admin.toUpperCase(),
                            style: FolioTypography.mono(
                              color: t.petrolTeal,
                              fontSize: 9.5,
                              fontWeight: FontWeight.w700,
                            ),
                          )
                        else if (role == 'moderator')
                          Text(
                            isTr ? 'MODERATÖR' : 'MODERATOR',
                            style: FolioTypography.mono(
                              color: t.statusWarning,
                              fontSize: 9.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        if (isMuted)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 5, vertical: 1),
                            decoration: BoxDecoration(
                              color: t.statusDanger.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              isTr ? 'SUSTURULDU' : 'MUTED',
                              style: FolioTypography.mono(
                                color: t.statusDanger,
                                fontSize: 8.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
