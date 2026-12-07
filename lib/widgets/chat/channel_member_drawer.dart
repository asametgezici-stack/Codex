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

class _ChannelMemberDrawerState extends State<ChannelMemberDrawer> {
  String _searchQuery = "";
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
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
                  FolioMonoBadge(
                    label: folioUpper(context, l10n.members),
                    fontSize: 12,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 5,
                    ),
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
                      setState(() {
                        _searchQuery = val.toLowerCase();
                      });
                    },
                  ),
                ],
              ),
            );
          }),
          Expanded(
            child: StreamBuilder(
              // Simple timer to refresh online status UI effectively?
              // Actually, we should stream Users collection is best but too many reads.
              // Let's use a FutureBuilder that re-runs occasionally or just on load?
              // Ideally we want real-time. Let's try to Stream the collection 'members' and then FutureBuilder inner?
              // The user wants "Real Data".
              // A good compromise: Stream 'members' so joins/leaves updates.
              // Inside, we fetch user data.
              stream: widget.roomId != null
                  ? FirebaseFirestore.instance
                      .collection('channels')
                      .doc(widget.channelId)
                      .collection('rooms')
                      .doc(widget.roomId)
                      .collection('members')
                      .snapshots()
                  : FirebaseFirestore.instance
                      .collection('channels')
                      .doc(widget.channelId)
                      .collection('members')
                      .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData)
                  return const NotificationListSkeleton(count: 5);

                // We have members list. Now we need to fetch User Data for each to sort.
                // This is asynchronous. We can't sort inside 'build' easily without waiting.
                // We'll use a FutureBuilder here wrapping the processing.

                return FutureBuilder<List<Map<String, dynamic>>>(
                  future: _resolveUsers(snapshot.data!.docs),
                  builder: (context,
                      AsyncSnapshot<List<Map<String, dynamic>>>
                          resolvedSnapshot) {
                    if (!resolvedSnapshot.hasData)
                      return const NotificationListSkeleton(count: 5);

                    var allMembers = resolvedSnapshot.data!;

                    // Filter
                    if (_searchQuery.isNotEmpty) {
                      allMembers = allMembers.where((m) {
                        final name =
                            (m['user']['name'] ?? m['user']['username'] ?? '')
                                .toString()
                                .toLowerCase();
                        return name.contains(_searchQuery);
                      }).toList();
                    }

                    // Sort: Online first, then Role (Owner/Admin), then Name
                    allMembers.sort((a, b) {
                      final aOnline = _isOnline(a['user']);
                      final bOnline = _isOnline(b['user']);
                      if (aOnline && !bOnline) return -1;
                      if (!aOnline && bOnline) return 1;

                      // Keep Owner at top?
                      final aRole = a['role'];
                      final bRole = b['role'];
                      if (aRole == 'admin' && bRole != 'admin') return -1;
                      if (aRole != 'admin' && bRole == 'admin') return 1;

                      return 0;
                    });

                    final onlineMembers =
                        allMembers.where((m) => _isOnline(m['user'])).toList();
                    final offlineMembers =
                        allMembers.where((m) => !_isOnline(m['user'])).toList();

                    return ListView(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8), // Cozy padding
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
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<List<Map<String, dynamic>>> _resolveUsers(
      List<QueryDocumentSnapshot> memberDocs) async {
    List<Future<Map<String, dynamic>?>> futures = [];
    for (var doc in memberDocs) {
      final data = doc.data() as Map<String, dynamic>;
      futures.add(FirebaseFirestore.instance
          .collection('users')
          .doc(data['userId'])
          .get()
          .then((snap) {
        if (!snap.exists) return null;
        final userData = snap.data() as Map<String, dynamic>;
        userData['uid'] = data['userId']; // Critical: Ensure uid is in the map
        return {
          'member': data,
          'user': userData,
          'role': data['role'],
          'id': data['userId']
        };
      }));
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
    final user = data['user'];
    final role = data['role'];
    final isOnline = _isOnline(user);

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
