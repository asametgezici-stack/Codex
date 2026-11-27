import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/theme/channel_theme.dart';
import 'package:google_fonts/google_fonts.dart';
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
    final l10n = AppLocalizations.of(context)!;
    return Drawer(
      backgroundColor: ChannelTheme.darkBackground,
      child: Column(
        children: [
          // Access l10n
          // Note: We need to access l10n from context. Since build method has context, we can use it.
          // However, inside the list builder later, we need to be careful.
          Builder(builder: (context) {
              final l10n = AppLocalizations.of(context)!;
            return Container(
              padding: const EdgeInsets.fromLTRB(16, 50, 16, 16),
              color: ChannelTheme.darkBackground,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.members.toUpperCase(),
                      style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                          letterSpacing: 1.0)),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _searchController,
                    style: GoogleFonts.outfit(color: Colors.white, fontSize: 13),
                    decoration: ChannelTheme.inputDecoration(
                      label: l10n.searchMembers,
                      icon: Icons.search_rounded,
                    ),
                    onChanged: (val) {
                      setState(() {
                        _searchQuery = val.toLowerCase();
                      });
                    },
                  )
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
                  return const Center(child: CircularProgressIndicator());

                // We have members list. Now we need to fetch User Data for each to sort.
                // This is asynchronous. We can't sort inside 'build' easily without waiting.
                // We'll use a FutureBuilder here wrapping the processing.

                return FutureBuilder<List<Map<String, dynamic>>>(
                  future: _resolveUsers(snapshot.data!.docs),
                  builder: (context,
                      AsyncSnapshot<List<Map<String, dynamic>>>
                          resolvedSnapshot) {
                    if (!resolvedSnapshot.hasData)
                      return const Center(child: CircularProgressIndicator());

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
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 8, left: 12),
      child: Text(
        title.toUpperCase(),
        style: GoogleFonts.outfit(
          color: Colors.white24,
          fontSize: 10,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildMemberTile(Map<String, dynamic> data) {
    final user = data['user'];
    final role = data['role'];
    final isOnline = _isOnline(user);

    return Container(
      margin: const EdgeInsets.only(bottom: 2),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => widget.onUserTap(user, role),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          child: Row(
            children: [
              Stack(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: ChannelTheme.matteSurface,
                    backgroundImage: NetworkImage(user['profilePic'] ??
                        user['photoUrl'] ??
                        'https://picsum.photos/150'),
                  ),
                  Positioned(
                    right: -1,
                    bottom: -1,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: isOnline ? const Color(0xFF57F287) : Colors.grey,
                        shape: BoxShape.circle,
                        border: Border.all(color: ChannelTheme.darkBackground, width: 2),
                      ),
                    ),
                  )
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user['name'] ?? user['username'] ?? 'Unknown',
                      style: GoogleFonts.outfit(
                        color: isOnline ? Colors.white : Colors.white38,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (user['uid'] == widget.ownerId)
                      Text(AppLocalizations.of(context)!.owner.toUpperCase(),
                          style: GoogleFonts.outfit(
                              color: Colors.amberAccent,
                              fontSize: 9,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.5))
                    else if (role == 'admin')
                      Text(AppLocalizations.of(context)!.admin.toUpperCase(),
                          style: GoogleFonts.outfit(
                              color: ChannelTheme.accentColor,
                              fontSize: 9,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.5)),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
