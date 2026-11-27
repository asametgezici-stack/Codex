import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/services/channel_service.dart';
import 'package:codex_app/theme/channel_theme.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:codex_app/widgets/chat/edit_channel_dialog.dart';
import 'package:codex_app/widgets/chat/change_room_password_dialog.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class ChannelInfoScreen extends StatefulWidget {
  final String channelId;
  final String channelName;
  final String channelImage;
  final String ownerId;
  final String description;

  const ChannelInfoScreen({
    super.key,
    required this.channelId,
    required this.channelName,
    required this.channelImage,
    required this.ownerId,
    required this.description,
  });

  @override
  State<ChannelInfoScreen> createState() => _ChannelInfoScreenState();
}

class _ChannelInfoScreenState extends State<ChannelInfoScreen> {
  final ChannelService _channelService = ChannelService();
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

  // For Adding Members
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>> _searchResults = [];
  bool _isSearching = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _shareChannel() {
    final String deepLink = "codexapp://channel/${widget.channelId}";
    final String playStoreLink =
        "https://play.google.com/store/apps/details?id=com.codex.story.official&hl=tr";
    final String text = "Join my channel on Codex: ${widget.channelName}!\n\n"
        "Tap to join: $deepLink\n\n"
        "Don't have the app? Download it here: $playStoreLink";

    SharePlus.instance.share(ShareParams(text: text));
  }

  Future<void> _searchUsers(String query) async {
    if (query.trim().isEmpty) {
      setState(() => _searchResults = []);
      return;
    }

    setState(() => _isSearching = true);

    try {
      // Case-insensitive search optimization:
      // We assume usernames in DB are stored as lowercase (enforced during registration).
      // So we convert query to lowercase.
      String lowerQuery = query.toLowerCase().trim();

      // Ensure it starts with @ if searching by username, or handle both.
      // Usually usernames in DB start with @.
      String usernameQuery =
          lowerQuery.startsWith('@') ? lowerQuery : '@$lowerQuery';

      // 1. Search by Username (Primary, reliable case-insensitive)
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('users')
          .where('username', isGreaterThanOrEqualTo: usernameQuery)
          .where('username', isLessThanOrEqualTo: '$usernameQuery\uf8ff')
          .limit(20)
          .get();

      // 2. Fallback to Name search if username yields nothing
      // Note: 'name' is often case-sensitive in Firestore queries unless we have a 'name_lowercase' field.
      // We'll try searching with the raw query (user input) for names which might be Capitalized.
      if (snapshot.docs.isEmpty) {
        snapshot = await FirebaseFirestore.instance
            .collection('users')
            .where('name',
                isGreaterThanOrEqualTo: query.trim()) // Use original case
            .where('name', isLessThanOrEqualTo: '${query.trim()}\uf8ff')
            .limit(20)
            .get();
      }

      final results = snapshot.docs.map((doc) {
        var data = doc.data() as Map<String, dynamic>;
        data['uid'] = doc.id;
        return data;
      }).toList();

      if (mounted) {
        setState(() {
          _searchResults = results;
          _isSearching = false;
        });
      }
    } catch (e) {
      debugPrint("Search error: $e");
      if (mounted) setState(() => _isSearching = false);
    }
  }

  void _addMember(String userId) async {
      final l10n = AppLocalizations.of(context)!;
    try {
      await _channelService.addMember(widget.channelId, userId);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.memberAddedSuccessfully)));
      // Optionally refresh or remove from results
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red));
    }
  }

  void _showAddMemberDialog() {
      final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(builder: (context, setState) {
          return AlertDialog(
            backgroundColor: ChannelTheme.matteSurface,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Text(l10n.addMember,
                style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold)),
            content: SizedBox(
              width: double.maxFinite,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: _searchController,
                    style: GoogleFonts.outfit(color: Colors.white),
                    decoration: ChannelTheme.inputDecoration(
                      label: l10n.searchByUsername,
                      icon: Icons.search_rounded,
                    ),
                    onChanged: (val) {
                      _searchUsers(val).then((_) => setState(() {}));
                    },
                  ),
                  const SizedBox(height: 16),
                  if (_isSearching)
                    const Center(child: CircularProgressIndicator(color: ChannelTheme.accentColor))
                  else
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 250),
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: _searchResults.length,
                        itemBuilder: (context, index) {
                          final user = _searchResults[index];
                          final uid = user['uid'] ?? user['id'];
                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: CircleAvatar(
                                radius: 20,
                                backgroundImage: NetworkImage(
                                    user['profilePic'] ??
                                        'https://picsum.photos/150')),
                            title: Text(user['name'] ?? 'Unknown',
                                style: GoogleFonts.outfit(
                                    color: Colors.white, fontWeight: FontWeight.w600)),
                            trailing: IconButton(
                              icon: const Icon(Icons.person_add_rounded,
                                  color: ChannelTheme.accentColor),
                              onPressed: () {
                                if (uid != null) {
                                  _addMember(uid);
                                  Navigator.pop(context);
                                }
                              },
                            ),
                          );
                        },
                      ),
                    )
                ],
              ),
            ),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text("Close", style: GoogleFonts.outfit(color: Colors.white54))),
            ],
          );
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: ChannelTheme.darkBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_rounded, color: Colors.white, size: 22),
            onPressed: _shareChannel,
            tooltip: l10n.shareChannel,
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            Hero(
              tag: widget.channelId,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: ChannelTheme.accentColor.withValues(alpha: 0.5), width: 2),
                ),
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(widget.channelImage),
                  backgroundColor: ChannelTheme.matteSurface,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              "#${widget.channelName.toLowerCase().replaceAll(' ', '-')}",
              style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.0),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                widget.description.isNotEmpty
                    ? widget.description
                    : "No description provided.",
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                    color: Colors.white38, fontSize: 14, height: 1.5),
              ),
            ),
            const SizedBox(height: 40),

            // Actions
            _buildActionTile(
              icon: Icons.person_add,
              label: l10n.addMembers1,
              onTap: _showAddMemberDialog,
            ),
            if (currentUserId == widget.ownerId) ...[
              _buildActionTile(
                  icon: Icons.edit,
                  label: l10n.editChannel1,
                  onTap: () {
                    showDialog(
                        context: context,
                        builder: (_) => EditChannelDialog(
                              channelId: widget.channelId,
                              currentName: widget.channelName,
                              currentImage: widget.channelImage,
                              currentDescription: widget.description,
                            ));
                  }),
              _buildActionTile(
                  icon: Icons.delete_forever_rounded,
                  label: l10n.deleteChannel,
                  subtitle: l10n.thisActionCannotBeUndone,
                  onTap: () async {
                    final confirm = await showDialog<bool>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                              backgroundColor: ChannelTheme.matteSurface,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                              title: Text(l10n.deleteChannel1,
                                  style: GoogleFonts.outfit(color: Colors.redAccent, fontWeight: FontWeight.bold)),
                              content: Text(
                                  "Are you sure you want to delete #${widget.channelName}? This cannot be undone.",
                                  style: GoogleFonts.outfit(
                                      color: Colors.white70)),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(ctx, false),
                                  child: Text("Cancel", style: GoogleFonts.outfit(color: Colors.white54)),
                                ),
                                TextButton(
                                  onPressed: () => Navigator.pop(ctx, true),
                                  style: TextButton.styleFrom(
                                      foregroundColor: Colors.redAccent),
                                  child: Text("Delete", style: GoogleFonts.outfit(color: Colors.redAccent, fontWeight: FontWeight.bold)),
                                ),
                              ],
                            ));

                    if (confirm == true && mounted) {
                      await _channelService.deleteChannel(widget.channelId);
                      if (mounted) {
                        Navigator.pop(context); // Close Info
                        Navigator.pop(context); // Close Chat (back to list)
                      }
                    }
                  }),
            ],
            if (currentUserId != widget.ownerId)
              _buildActionTile(
                  icon: Icons.exit_to_app_rounded,
                  label: l10n.leaveChannel,
                  subtitle: l10n.youWillNoLongerReceiveMessages,
                  onTap: () async {
                    final confirm = await showDialog<bool>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                              backgroundColor: ChannelTheme.matteSurface,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                              title: Text(l10n.leaveChannel1,
                                  style: GoogleFonts.outfit(color: Colors.redAccent, fontWeight: FontWeight.bold)),
                              content: Text(
                                  "Are you sure you want to leave #${widget.channelName}?",
                                  style: GoogleFonts.outfit(
                                      color: Colors.white70)),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(ctx, false),
                                  child: Text("Cancel", style: GoogleFonts.outfit(color: Colors.white54)),
                                ),
                                TextButton(
                                  onPressed: () => Navigator.pop(ctx, true),
                                  style: TextButton.styleFrom(
                                      foregroundColor: Colors.redAccent),
                                  child: Text("Leave", style: GoogleFonts.outfit(color: Colors.redAccent, fontWeight: FontWeight.bold)),
                                ),
                              ],
                            ));

                    if (confirm == true && mounted) {
                      await _channelService.leaveChannel(widget.channelId);
                      if (mounted) {
                        Navigator.pop(context); // Close Info
                        Navigator.pop(context); // Close Chat (back to list)
                      }
                    }
                  }),
            _buildActionTile(
              icon: Icons.share,
              label: l10n.shareChannel,
              subtitle: l10n.inviteOthersToJoin,
              onTap: _shareChannel,
            ),

            _buildActionTile(
              icon: Icons.copy_rounded,
              label: l10n.channelId,
              subtitle: widget.channelId,
              onTap: () {
                Clipboard.setData(ClipboardData(text: widget.channelId));
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content: Text(l10n.channelIdCopiedToClipboard)),
                );
              },
            ),

            const Divider(color: Colors.white10, height: 40, indent: 24, endIndent: 24),

            if (currentUserId == widget.ownerId) _buildRoomsManagement(),

            const Divider(color: Colors.white10, height: 40, indent: 24, endIndent: 24),

            // Owner Info
            FutureBuilder<DocumentSnapshot>(
              future: FirebaseFirestore.instance
                  .collection('users')
                  .doc(widget.ownerId)
                  .get(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const SizedBox.shrink();
                final ownerData =
                    snapshot.data!.data() as Map<String, dynamic>? ?? {};
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 24),
                  leading: const Icon(Icons.shield_rounded, color: Colors.amberAccent, size: 22),
                  title: Text(l10n.channelOwner,
                      style: GoogleFonts.outfit(
                          color: Colors.white24, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.2)),
                  subtitle: Text(ownerData['name'] ?? 'Unknown',
                      style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold)),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRoomsManagement() {
      final l10n = AppLocalizations.of(context)!;
    return StreamBuilder<QuerySnapshot>(
      stream: _channelService.streamRooms(widget.channelId),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const SizedBox.shrink();

        final rooms = snapshot.data!.docs;
        if (rooms.isEmpty) return const SizedBox.shrink();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Text(l10n.roomManagement,
                  style: GoogleFonts.outfit(
                      color: Colors.white24,
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.2)),
            ),
            ...rooms.map((doc) {
              final data = doc.data() as Map<String, dynamic>;
              final isLocked = data['type'] == 'locked';
              return ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 24),
                leading: Icon(isLocked ? Icons.lock_rounded : Icons.tag_rounded,
                    color: Colors.white38, size: 20),
                title: Text(data['name'],
                    style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.w600)),
                trailing: isLocked
                    ? IconButton(
                        icon: const Icon(Icons.key_rounded,
                            color: ChannelTheme.accentColor),
                        tooltip: l10n.changePassword1,
                        onPressed: () {
                          showDialog(
                              context: context,
                              builder: (_) => ChangeRoomPasswordDialog(
                                    channelId: widget.channelId,
                                    roomId: doc.id,
                                    currentPassword: data['password'] ??
                                        '', // Passing old password to verify
                                  ));
                        },
                      )
                    : null,
              );
            })
          ],
        );
      },
    );
  }

  Widget _buildActionTile(
      {required IconData icon,
      required String label,
      String? subtitle,
      required VoidCallback onTap}) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: ChannelTheme.matteSurface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withValues(alpha: 0.03)),
        ),
        child: Icon(icon, color: ChannelTheme.accentColor, size: 22),
      ),
      title: Text(label,
          style: GoogleFonts.outfit(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
      subtitle: subtitle != null
          ? Text(subtitle,
              style: GoogleFonts.outfit(color: Colors.white38, fontSize: 13))
          : null,
      onTap: onTap,
    );
  }
}
