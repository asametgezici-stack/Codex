import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/services/channel_service.dart';
import 'package:codex_app/theme/channel_theme.dart';
import 'package:codex_app/theme/mobile_folio_theme.dart';
import 'package:codex_app/widgets/common/codex_cached_image.dart';
import 'package:codex_app/widgets/mobile/folio_bento.dart';
import 'package:codex_app/widgets/mobile/folio_buttons.dart';
import 'package:codex_app/widgets/skeleton/skeleton_loaders.dart';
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
          SnackBar(content: Text(l10n.error(e.toString())), backgroundColor: Colors.red));
    }
  }

  void _showAddMemberDialog() {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(builder: (context, setState) {
          return AlertDialog(
            backgroundColor: t.surfaceCard,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
              side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
            ),
            title: Text(
              l10n.addMember,
              style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
            ),
            content: SizedBox(
              width: double.maxFinite,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: _searchController,
                    style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
                    decoration: ChannelTheme.inputDecoration(
                      label: l10n.searchByUsername,
                      icon: Icons.search_rounded,
                      context: context,
                    ),
                    onChanged: (val) {
                      _searchUsers(val).then((_) => setState(() {}));
                    },
                  ),
                  const SizedBox(height: 16),
                  if (_isSearching)
                    const NotificationListSkeleton(count: 3)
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
                            leading: CodexAvatar(
                              imageUrl: user['profilePic']?.toString(),
                              name: (user['name'] ?? '').toString(),
                              radius: 20,
                            ),
                            title: Text(
                              user['name'] ?? AppLocalizations.of(context)!.statusUnknown,
                              style: FolioTypography.body(
                                color: t.inkPrimary,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            trailing: IconButton(
                              icon: Icon(
                                Icons.person_add_rounded,
                                color: t.signalCoral,
                              ),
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
                    ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  l10n.close,
                  style: FolioTypography.body(
                    color: t.inkSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          );
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 62,
        leadingWidth: 64,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Center(
            child: FolioIconButton(
              icon: Icons.arrow_back_rounded,
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FolioIconButton(
              icon: Icons.share_rounded,
              onPressed: _shareChannel,
              tooltip: l10n.shareChannel,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 8),
            Hero(
              tag: widget.channelId,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: t.signalCoral.withValues(alpha: 0.65),
                    width: 2,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: widget.channelImage.isNotEmpty
                      ? CodexCachedImage(
                          imageUrl: widget.channelImage,
                          width: 96,
                          height: 96,
                          fit: BoxFit.cover,
                        )
                      : CodexAvatar(
                          imageUrl: widget.channelImage,
                          name: widget.channelName,
                          radius: 48,
                        ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              "#${widget.channelName.toLowerCase().replaceAll(' ', '-')}",
              textAlign: TextAlign.center,
              style: FolioTypography.display(
                color: t.inkPrimary,
                fontSize: 24,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                widget.description.isNotEmpty
                    ? widget.description
                    : AppLocalizations.of(context)!.noDescriptionProvided,
                textAlign: TextAlign.center,
                style: FolioTypography.body(
                  color: t.inkSecondary,
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 24),

            FolioBentoCard(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
              child: Column(
                children: [
                  _buildActionTile(
                    icon: Icons.person_add_rounded,
                    label: l10n.addMembers1,
                    onTap: _showAddMemberDialog,
                  ),
                  if (currentUserId == widget.ownerId) ...[
                    _buildActionTile(
                      icon: Icons.edit_rounded,
                      label: l10n.editChannel1,
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (_) => EditChannelDialog(
                            channelId: widget.channelId,
                            currentName: widget.channelName,
                            currentImage: widget.channelImage,
                            currentDescription: widget.description,
                          ),
                        );
                      },
                    ),
                    _buildActionTile(
                      icon: Icons.delete_forever_rounded,
                      label: l10n.deleteChannel,
                      subtitle: l10n.thisActionCannotBeUndone,
                      iconColor: t.statusDanger,
                      onTap: () async {
                        final confirm = await showDialog<bool>(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            backgroundColor: t.surfaceCard,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(FolioMetrics.outerRadius),
                              side: BorderSide(
                                color: t.borderSubtle,
                                width: FolioMetrics.hairline,
                              ),
                            ),
                            title: Text(
                              l10n.deleteChannel1,
                              style: FolioTypography.display(
                                color: t.statusDanger,
                                fontSize: 18,
                              ),
                            ),
                            content: Text(
                              l10n.deleteChannelConfirm,
                              style: FolioTypography.body(
                                color: t.inkSecondary,
                                fontSize: 14,
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx, false),
                                child: Text(
                                  l10n.cancel,
                                  style: FolioTypography.body(color: t.inkSecondary),
                                ),
                              ),
                              TextButton(
                                onPressed: () => Navigator.pop(ctx, true),
                                child: Text(
                                  l10n.delete,
                                  style: FolioTypography.body(
                                    color: t.statusDanger,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );

                        if (confirm == true && mounted) {
                          await _channelService.deleteChannel(widget.channelId);
                          if (mounted) {
                            Navigator.pop(context);
                            Navigator.pop(context);
                          }
                        }
                      },
                    ),
                  ],
                  if (currentUserId != widget.ownerId)
                    _buildActionTile(
                      icon: Icons.exit_to_app_rounded,
                      label: l10n.leaveChannel,
                      subtitle: l10n.youWillNoLongerReceiveMessages,
                      iconColor: t.statusDanger,
                      onTap: () async {
                        final confirm = await showDialog<bool>(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            backgroundColor: t.surfaceCard,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(FolioMetrics.outerRadius),
                              side: BorderSide(
                                color: t.borderSubtle,
                                width: FolioMetrics.hairline,
                              ),
                            ),
                            title: Text(
                              l10n.leaveChannel1,
                              style: FolioTypography.display(
                                color: t.statusDanger,
                                fontSize: 18,
                              ),
                            ),
                            content: Text(
                              l10n.leaveChannelConfirm,
                              style: FolioTypography.body(
                                color: t.inkSecondary,
                                fontSize: 14,
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx, false),
                                child: Text(
                                  l10n.cancel,
                                  style: FolioTypography.body(color: t.inkSecondary),
                                ),
                              ),
                              TextButton(
                                onPressed: () => Navigator.pop(ctx, true),
                                child: Text(
                                  l10n.leaveChannel1,
                                  style: FolioTypography.body(
                                    color: t.statusDanger,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );

                        if (confirm == true && mounted) {
                          await _channelService.leaveChannel(widget.channelId);
                          if (mounted) {
                            Navigator.pop(context);
                            Navigator.pop(context);
                          }
                        }
                      },
                    ),
                  _buildActionTile(
                    icon: Icons.share_rounded,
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
                          content: Text(l10n.channelIdCopiedToClipboard),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            if (currentUserId == widget.ownerId) _buildRoomsManagement(),

            FutureBuilder<DocumentSnapshot>(
              future: FirebaseFirestore.instance
                  .collection('users')
                  .doc(widget.ownerId)
                  .get(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const SizedBox.shrink();
                final ownerData =
                    snapshot.data!.data() as Map<String, dynamic>? ?? {};
                return Padding(
                  padding: const EdgeInsets.only(top: 14),
                  child: FolioBentoCard(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: t.signalCoral.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Icon(
                            Icons.shield_rounded,
                            color: t.signalCoral,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.channelOwner.toUpperCase(),
                                style: FolioTypography.mono(
                                  color: t.inkMuted,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                ownerData['name'] ?? AppLocalizations.of(context)!.statusUnknown,
                                style: FolioTypography.body(
                                  color: t.inkPrimary,
                                  fontSize: 15.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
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
    final t = context.folio;
    return StreamBuilder<QuerySnapshot>(
      stream: _channelService.streamRooms(widget.channelId),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const SizedBox.shrink();

        final rooms = snapshot.data!.docs;
        if (rooms.isEmpty) return const SizedBox.shrink();

        return FolioBentoCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FolioSectionHeader(
                title: l10n.roomManagement,
                padding: const EdgeInsets.only(bottom: 8),
              ),
              ...rooms.map((doc) {
                final data = doc.data() as Map<String, dynamic>;
                final isLocked = data['type'] == 'locked';
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                  leading: Icon(
                    isLocked ? Icons.lock_rounded : Icons.tag_rounded,
                    color: t.inkMuted,
                    size: 19,
                  ),
                  title: Text(
                    data['name'],
                    style: FolioTypography.body(
                      color: t.inkPrimary,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  trailing: isLocked
                      ? IconButton(
                          icon: Icon(Icons.key_rounded, color: t.signalCoral),
                          tooltip: l10n.changePassword1,
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (_) => ChangeRoomPasswordDialog(
                                channelId: widget.channelId,
                                roomId: doc.id,
                                currentPassword: data['password'] ?? '',
                              ),
                            );
                          },
                        )
                      : null,
                );
              }),
            ],
          ),
        );
      },
    );
  }

  Widget _buildActionTile({
    required IconData icon,
    required String label,
    String? subtitle,
    Color? iconColor,
    required VoidCallback onTap,
  }) {
    final t = context.folio;
    final color = iconColor ?? t.signalCoral;
    return ListTile(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(11),
          border: Border.all(color: color.withValues(alpha: 0.25)),
        ),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(
        label,
        style: FolioTypography.body(
          color: t.inkPrimary,
          fontSize: 15,
          fontWeight: FontWeight.w700,
        ),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle,
              style: FolioTypography.body(color: t.inkSecondary, fontSize: 12.5),
            )
          : null,
      trailing: Icon(Icons.arrow_forward_ios_rounded, size: 14, color: t.inkMuted),
      onTap: onTap,
    );
  }
}
