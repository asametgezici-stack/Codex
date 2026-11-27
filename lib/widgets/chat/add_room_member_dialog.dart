import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/theme/channel_theme.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/services/channel_service.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class AddRoomMemberDialog extends StatefulWidget {
  final String channelId;
  final String roomId;

  const AddRoomMemberDialog({
    super.key,
    required this.channelId,
    required this.roomId,
  });

  @override
  State<AddRoomMemberDialog> createState() => _AddRoomMemberDialogState();
}

class _AddRoomMemberDialogState extends State<AddRoomMemberDialog> {
  final ChannelService _channelService = ChannelService();
  final Set<String> _selectedUserIds = {};
  bool _isLoading = false;
  String _searchQuery = "";

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      backgroundColor: ChannelTheme.matteSurface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      title: Text(l10n.addPeopleToRoom, 
          style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold)),
      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              style: GoogleFonts.outfit(color: Colors.white, fontSize: 13),
              decoration: ChannelTheme.inputDecoration(
                label: l10n.searchMembers1,
                icon: Icons.search_rounded,
              ),
              onChanged: (val) => setState(() => _searchQuery = val.toLowerCase()),
            ),
            const SizedBox(height: 16),
            
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                // Stream Channel Members
                stream: FirebaseFirestore.instance.collection('channels').doc(widget.channelId).collection('members').snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
                  
                  return FutureBuilder<List<Map<String, dynamic>>>(
                    future: _resolveEligibleUsers(snapshot.data!.docs),
                    builder: (context, resolvedSnapshot) {
                      if (!resolvedSnapshot.hasData) return const Center(child: CircularProgressIndicator());
                      
                      var users = resolvedSnapshot.data!;

                       // Filter Search
                      if (_searchQuery.isNotEmpty) {
                        users = users.where((u) {
                          final name = (u['name'] ?? u['username'] ?? '').toString().toLowerCase();
                          return name.contains(_searchQuery);
                        }).toList();
                      }

                      if (users.isEmpty) {
                          final l10n = AppLocalizations.of(context)!;
                         return Center(
                           child: Text(l10n.noAccessibleMembersFound, 
                             style: GoogleFonts.outfit(color: Colors.white24, fontSize: 14)));
                      }

                      return ListView.builder(
                        itemCount: users.length,
                        itemBuilder: (context, index) {
                          final user = users[index];
                          final userId = user['uid'];
                          final isSelected = _selectedUserIds.contains(userId);

                          return CheckboxListTile(
                            value: isSelected,
                            onChanged: (val) {
                              setState(() {
                                if (val == true) {
                                  _selectedUserIds.add(userId);
                                } else {
                                  _selectedUserIds.remove(userId);
                                }
                              });
                            },
                            activeColor: ChannelTheme.accentColor,
                            checkColor: Colors.white,
                            title: Text(
                              user['name'] ?? user['username'] ?? 'Unknown',
                              style: GoogleFonts.outfit(
                                  color: isSelected ? Colors.white : Colors.white70, 
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500),
                            ),
                            secondary: CircleAvatar(
                               radius: 18,
                               backgroundImage: NetworkImage(user['profilePic'] ?? user['photoUrl'] ?? 'https://picsum.photos/150'),
                            ),
                            contentPadding: EdgeInsets.zero,
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text("Cancel", style: GoogleFonts.outfit(color: Colors.white54)),
        ),
        TextButton(
          onPressed: _selectedUserIds.isEmpty || _isLoading ? null : _addSelectedMembers,
          child: _isLoading 
            ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: ChannelTheme.accentColor)) 
            : Text("Add", style: GoogleFonts.outfit(color: ChannelTheme.accentColor, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Future<List<Map<String, dynamic>>> _resolveEligibleUsers(List<QueryDocumentSnapshot> channelMembers) async {
    // 1. Get List of Room Members to Exclude
    final roomMembersSnap = await FirebaseFirestore.instance
        .collection('channels')
        .doc(widget.channelId)
        .collection('rooms')
        .doc(widget.roomId)
        .collection('members')
        .get();
        
    final roomMemberIds = roomMembersSnap.docs.map((d) => d.id).toSet();

    // 2. Resolve Channel Members who are NOT in room
    List<Future<Map<String, dynamic>?>> futures = [];
    for (var doc in channelMembers) {
       if (!roomMemberIds.contains(doc.id)) { // doc.id is userId in members collection
          futures.add(FirebaseFirestore.instance.collection('users').doc(doc.id).get().then((snap) {
             if (!snap.exists) return null;
             final data = snap.data()!;
             data['uid'] = snap.id;
             return data;
          }));
       }
    }
    
    final results = await Future.wait(futures);
    return results.whereType<Map<String, dynamic>>().toList();
  }

  Future<void> _addSelectedMembers() async {
    setState(() => _isLoading = true);
    try {
      for (final userId in _selectedUserIds) {
         await _channelService.addRoomMember(widget.channelId, widget.roomId, userId);
      }
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$e")));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
}
