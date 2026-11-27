import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/user_service.dart';
import '../../services/notification_service.dart';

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
  List<Map<String, dynamic>> _collaborators = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCollaborators();
  }

  Future<void> _loadCollaborators() async {
    if (widget.coAuthorIds.isEmpty) {
      if (mounted) setState(() => _isLoading = false);
      return;
    }

    final users = await _userService.getUsersByIds(widget.coAuthorIds);
    if (mounted) {
      setState(() {
        _collaborators = users;
        _isLoading = false;
      });
    }
  }

  Future<void> _addCollaborator(String uid) async {
    if (widget.coAuthorIds.contains(uid) || uid == widget.authorId) return;

    try {
      final userData = await _userService.getUserById(uid);
      final userName = userData?['name'] ?? 'Yazar';

      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .update({
        'coAuthorIds': FieldValue.arrayUnion([uid]),
        'coAuthorNames': FieldValue.arrayUnion([userName])
      });

      // Send notification
      try {
        final l10n = AppLocalizations.of(context)!;
        final storyDoc = await FirebaseFirestore.instance
            .collection('stories')
            .doc(widget.storyId)
            .get();
        final storyTitle = storyDoc.data()?['title'] ?? l10n.unnamedStory;
        final senderDoc = await FirebaseFirestore.instance
            .collection('users')
            .doc(widget.currentUserId)
            .get();
        final senderName = senderDoc.data()?['name'] ?? l10n.anonymousWriter;
        final senderImg = senderDoc.data()?['profilePic'];

        await NotificationService.sendInAppNotification(
          targetUserId: uid,
          title: l10n.coAuthorInviteTitle,
          body: l10n.coAuthorInviteBody(senderName, storyTitle),
          type: "co_author_invite",
          senderName: senderName,
          senderImg: senderImg,
          relatedId: widget.storyId,
          storyTitle: storyTitle,
        );
      } catch (e) {
        debugPrint("Error sending co-author notification: $e");
      }

      // Update local state
      if (userData != null && mounted) {
        setState(() {
          _collaborators.add(userData);
          widget.coAuthorIds.add(uid);
        });
      }
    } catch (e) {
      debugPrint("Error adding collaborator: $e");
    }
  }

  Future<void> _removeCollaborator(String uid) async {
    try {
      final userToRemove =
          _collaborators.firstWhere((u) => u['uid'] == uid, orElse: () => {});
      final userName = userToRemove['name'];

      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .update({
        'coAuthorIds': FieldValue.arrayRemove([uid]),
        if (userName != null)
          'coAuthorNames': FieldValue.arrayRemove([userName])
      });

      if (mounted) {
        setState(() {
          _collaborators.removeWhere((u) => u['uid'] == uid);
          widget.coAuthorIds.remove(uid);
        });
      }
    } catch (e) {
      debugPrint("Error removing collaborator: $e");
    }
  }

  void _showUserSearch() {
    final isDesktop = kIsWeb || MediaQuery.of(context).size.width >= 700;

    if (isDesktop) {
      showDialog(
        context: context,
        builder: (ctx) => Dialog(
          backgroundColor: Colors.transparent,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500, maxHeight: 600),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: _UserSearchSheet(
                onUserSelected: (userData) {
                  _addCollaborator(userData['uid']);
                  Navigator.pop(ctx);
                },
                excludeIds: [widget.authorId, ...widget.coAuthorIds],
              ),
            ),
          ),
        ),
      );
    } else {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) => _UserSearchSheet(
          onUserSelected: (userData) {
            _addCollaborator(userData['uid']);
            Navigator.pop(context);
          },
          excludeIds: [widget.authorId, ...widget.coAuthorIds],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isOwner = widget.currentUserId == widget.authorId;

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LayoutBuilder(
            builder: (context, headerConstraints) {
              final isNarrow = headerConstraints.maxWidth < 500;
              if (isNarrow) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.coAuthors,
                      style: GoogleFonts.outfit(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.hikayeniziBirlikteYazabileceginizVeya,
                      style: GoogleFonts.outfit(
                        fontSize: 13,
                        color: isDark ? Colors.white54 : Colors.black54,
                      ),
                    ),
                    if (isOwner) ...[
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: _showUserSearch,
                          icon: const Icon(Icons.person_add_rounded, size: 18),
                          label: Text(l10n.addCoAuthor),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6C5CE7),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                            textStyle: GoogleFonts.outfit(
                                fontWeight: FontWeight.bold, fontSize: 13),
                          ),
                        ),
                      ),
                    ],
                  ],
                );
              }
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.coAuthors,
                          style: GoogleFonts.outfit(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n.hikayeniziBirlikteYazabileceginizVeya,
                          style: GoogleFonts.outfit(
                            fontSize: 13,
                            color: isDark ? Colors.white54 : Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isOwner) ...[
                    const SizedBox(width: 16),
                    ElevatedButton.icon(
                      onPressed: _showUserSearch,
                      icon: const Icon(Icons.person_add_rounded, size: 18),
                      label: Text(l10n.addCoAuthor),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6C5CE7),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        textStyle: GoogleFonts.outfit(
                            fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                    ),
                  ],
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          if (_isLoading)
            const Center(child: CircularProgressIndicator())
          else if (_collaborators.isEmpty)
            _buildEmptyState(isDark)
          else
            LayoutBuilder(
              builder: (context, constraints) {
                final isGrid = constraints.maxWidth > 700;
                if (isGrid) {
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 3.2,
                    ),
                    itemCount: _collaborators.length,
                    itemBuilder: (context, index) {
                      final user = _collaborators[index];
                      return _buildCollaboratorTile(user, isOwner, isDark);
                    },
                  );
                }
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _collaborators.length,
                  itemBuilder: (context, index) {
                    final user = _collaborators[index];
                    return _buildCollaboratorTile(user, isOwner, isDark);
                  },
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(40),
      width: double.infinity,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF13141F) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.06),
        ),
      ),
      child: Column(
        children: [
          Icon(Icons.people_outline_rounded, size: 54, color: isDark ? Colors.white24 : Colors.black26),
          const SizedBox(height: 14),
          Text(
            l10n.noCoAuthorsYet,
            style: GoogleFonts.outfit(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white70 : Colors.black87,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "Henüz bir ortak yazar eklenmedi. 'Ortak Yazar Ekle' butonunu kullanarak dilediğiniz yazarı davet edebilirsiniz.",
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              fontSize: 13,
              color: isDark ? Colors.white38 : Colors.black45,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCollaboratorTile(Map<String, dynamic> user, bool isOwner, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF13141F) : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.06),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundImage: NetworkImage(user['profilePic'] ?? 'https://picsum.photos/150'),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        user['name'] ?? l10n.unknown,
                        style: GoogleFonts.outfit(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6C5CE7).withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(l10n.esyazar, style: GoogleFonts.outfit(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF8C7CFF),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  (user['username']?.toString().startsWith('@') ?? false)
                      ? "${user['username']}"
                      : "@${user['username'] ?? 'kullanici'}",
                  style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          if (isOwner)
            IconButton(
              icon: const Icon(Icons.remove_circle_outline, color: Colors.redAccent, size: 20),
              tooltip: l10n.ortakliktanCikar,
              onPressed: () => _removeCollaborator(user['uid']),
            ),
        ],
      ),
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

  void _onSearch(String val) async {
    if (val.isEmpty) {
      setState(() => _results = []);
      return;
    }
    setState(() => _isSearching = true);
    final users = await _userService.searchUsers(val);
    if (mounted) {
      setState(() {
        _results = users.where((u) => !widget.excludeIds.contains(u['uid'])).toList();
        _isSearching = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: 520,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF13141F) : Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
            child: Row(
              children: [
                Text(l10n.ortakYazarAraEkle, style: GoogleFonts.outfit(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close_rounded, size: 20),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 6),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearch,
              autofocus: true,
              style: GoogleFonts.outfit(color: isDark ? Colors.white : Colors.black87),
              decoration: InputDecoration(
                hintText: l10n.searchUserHint,
                hintStyle: GoogleFonts.outfit(color: Colors.grey),
                prefixIcon: const Icon(Icons.search, color: Color(0xFF6C5CE7)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: isDark ? Colors.white10 : Colors.black12),
                ),
                filled: true,
                fillColor: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.grey.shade100,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              ),
            ),
          ),
          Expanded(
            child: _isSearching
                ? const Center(child: CircularProgressIndicator())
                : _results.isEmpty
                    ? Center(
                        child: Text(
                          _searchController.text.isEmpty
                              ? "Yazar adı veya kullanıcı adı girin"
                              : "Kullanıcı bulunamadı",
                          style: GoogleFonts.outfit(color: Colors.grey, fontSize: 13),
                        ),
                      )
                    : ListView.builder(
                        itemCount: _results.length,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        itemBuilder: (context, index) {
                          final user = _results[index];
                          return ListTile(
                            leading: CircleAvatar(
                              backgroundImage: NetworkImage(user['profilePic'] ?? 'https://picsum.photos/150'),
                            ),
                            title: Text(
                              user['name'] ?? '',
                              style: GoogleFonts.outfit(
                                fontWeight: FontWeight.bold,
                                color: isDark ? Colors.white : Colors.black87,
                              ),
                            ),
                            subtitle: Text(
                              (user['username']?.toString().startsWith('@') ?? false)
                                  ? "${user['username']}"
                                  : "@${user['username'] ?? ''}",
                              style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey),
                            ),
                            trailing: ElevatedButton(
                              onPressed: () => widget.onUserSelected(user),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF6C5CE7),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              ),
                              child: Text(l10n.addCoAuthor),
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
