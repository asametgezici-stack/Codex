import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/theme/channel_theme.dart';
import 'package:codex_app/theme/mobile_folio_theme.dart';
import 'package:codex_app/widgets/mobile/folio_bento.dart';
import 'package:codex_app/widgets/skeleton/skeleton_loaders.dart';
import 'package:codex_app/services/channel_service.dart';
import 'package:codex_app/widgets/chat/create_room_dialog.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class ChannelDrawer extends StatefulWidget {
  final String channelId;
  final String? currentRoomId;
  final Function(String? roomId, String roomName, String roomType)
      onRoomSelected;
  final bool isOwner;

  const ChannelDrawer({
    super.key,
    required this.channelId,
    required this.currentRoomId,
    required this.onRoomSelected,
    this.isOwner = false,
  });

  @override
  State<ChannelDrawer> createState() => _ChannelDrawerState();
}

class _ChannelDrawerState extends State<ChannelDrawer> {
  final ChannelService _channelService = ChannelService();

  Future<void> _handleRoomTap(
      Map<String, dynamic> roomData, String roomId) async {
    final type = roomData['type'] ?? 'text';

    // Capacity Check (if not already member - simpler check here, backend does robust check)
    // We can't easily check 'isMember' without async call, so let backend throw if full.
    // But if we want to show UI error before call:
    // User might be switching (so -1 then +1), so strict client side check is tricky without knowing if user is already in.
    // Let's rely on try/catch around joinRoom.

    try {
      // Logic to leave previous room if different
      final bool isSwitching =
          widget.currentRoomId != null && widget.currentRoomId != roomId;

      if (type == 'locked') {
        // Check if already a member (authorized)
        final isMember =
            await _channelService.isRoomMember(widget.channelId, roomId);
        if (!mounted) return;

        if (isMember) {
          // Already authorized
          if (isSwitching) {
            await _channelService.leaveRoom(
                widget.channelId, widget.currentRoomId!);
          }
          await _channelService.joinRoom(widget.channelId, roomId);
          if (mounted) {
            widget.onRoomSelected(roomId, roomData['name'], type);
            Navigator.pop(context);
          }
        } else {
          _showPasswordDialog(
              roomId, roomData['name'], roomData['password'] ?? '');
        }
      } else {
        // Regular or Broadcast room
        if (isSwitching) {
          await _channelService.leaveRoom(
              widget.channelId, widget.currentRoomId!);
        }
        await _channelService.joinRoom(widget.channelId, roomId);
        if (mounted) {
          widget.onRoomSelected(roomId, roomData['name'], type);
          Navigator.pop(context); // Close Drawer
        }
      }
    } catch (e) {
      if (mounted) {
        String errorMsg = e.toString();
        if (errorMsg.contains("Room is full")) {
          errorMsg = AppLocalizations.of(context)!.roomFull;
        }
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(errorMsg), backgroundColor: Colors.red));
      }
    }
  }

  void _showPasswordDialog(
      String roomId, String roomName, String correctPassword) {
    final passCtrl = TextEditingController();
    final t = context.folio;
    showDialog(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        title: Text(
          AppLocalizations.of(context)!.enterRoomPassword(roomName),
          style: FolioTypography.display(color: t.inkPrimary, fontSize: 17),
        ),
        content: TextField(
          controller: passCtrl,
          style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
          decoration: ChannelTheme.inputDecoration(
            label: AppLocalizations.of(context)!.password,
            icon: Icons.lock_outline_rounded,
            context: dialogCtx,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: Text(
              AppLocalizations.of(context)!.cancel,
              style: FolioTypography.body(color: t.inkSecondary),
            ),
          ),
          TextButton(
            onPressed: () async {
              if (passCtrl.text.trim() == correctPassword) {
                Navigator.pop(dialogCtx);
                try {
                  if (widget.currentRoomId != null &&
                      widget.currentRoomId != roomId) {
                    await _channelService.leaveRoom(
                        widget.channelId, widget.currentRoomId!);
                  }
                  await _channelService.joinRoom(widget.channelId, roomId);
                  if (mounted) {
                    widget.onRoomSelected(roomId, roomName, 'locked');
                    Navigator.pop(context);
                  }
                } catch (e) {
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(e.toString()),
                        backgroundColor: t.statusDanger,
                      ),
                    );
                  }
                }
              } else {
                ScaffoldMessenger.of(dialogCtx).showSnackBar(
                  SnackBar(
                    content: Text(AppLocalizations.of(context)!.incorrectPassword),
                    backgroundColor: t.statusDanger,
                  ),
                );
              }
            },
            child: Text(
              AppLocalizations.of(context)!.join,
              style: FolioTypography.body(color: t.signalCoral, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) => passCtrl.dispose());
    });
  }

  void _showRenameRoomDialog(String roomId, String currentName) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final nameCtrl = TextEditingController(text: currentName);
    showDialog(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        title: Text(
          l10n.localeName == 'tr' ? "Odayı Yeniden Adlandır" : "Rename Room",
          style: FolioTypography.display(color: t.inkPrimary, fontSize: 17),
        ),
        content: TextField(
          controller: nameCtrl,
          autofocus: true,
          style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
          decoration: ChannelTheme.inputDecoration(
            label: l10n.roomName,
            icon: Icons.edit_rounded,
            context: dialogCtx,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: Text(l10n.cancel, style: FolioTypography.body(color: t.inkSecondary)),
          ),
          TextButton(
            onPressed: () async {
              final newName = nameCtrl.text.trim();
              if (newName.isEmpty || newName == currentName) {
                Navigator.pop(dialogCtx);
                return;
              }
              try {
                await _channelService.updateRoomDetails(
                    widget.channelId, roomId, {'name': newName});
                if (mounted) Navigator.pop(dialogCtx);
              } catch (e) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(e.toString()), backgroundColor: t.statusDanger),
                  );
                }
              }
            },
            child: Text(
              l10n.save,
              style: FolioTypography.body(color: t.signalCoral, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) => nameCtrl.dispose());
    });
  }

  void _showRenameCategoryDialog(String categoryId, String currentName) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final nameCtrl = TextEditingController(text: currentName);
    showDialog(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        title: Text(
          l10n.localeName == 'tr' ? "Kategoriyi Yeniden Adlandır" : "Rename Category",
          style: FolioTypography.display(color: t.inkPrimary, fontSize: 17),
        ),
        content: TextField(
          controller: nameCtrl,
          autofocus: true,
          style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
          decoration: ChannelTheme.inputDecoration(
            label: l10n.categoryName,
            icon: Icons.category_rounded,
            context: dialogCtx,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: Text(l10n.cancel, style: FolioTypography.body(color: t.inkSecondary)),
          ),
          TextButton(
            onPressed: () async {
              final newName = nameCtrl.text.trim();
              if (newName.isEmpty || newName == currentName) {
                Navigator.pop(dialogCtx);
                return;
              }
              try {
                await _channelService.updateCategory(
                    widget.channelId, categoryId, newName);
                if (mounted) Navigator.pop(dialogCtx);
              } catch (e) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(e.toString()), backgroundColor: t.statusDanger),
                  );
                }
              }
            },
            child: Text(
              l10n.save,
              style: FolioTypography.body(color: t.signalCoral, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) => nameCtrl.dispose());
    });
  }

  void _showCreateCategoryDialog() {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final nameCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        title: Text(
          l10n.localeName == 'tr' ? "Kategori Oluştur" : "Create Category",
          style: FolioTypography.display(color: t.inkPrimary, fontSize: 17),
        ),
        content: TextField(
          controller: nameCtrl,
          autofocus: true,
          style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
          decoration: ChannelTheme.inputDecoration(
            label: l10n.categoryName,
            icon: Icons.add_box_rounded,
            context: dialogCtx,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: Text(l10n.cancel, style: FolioTypography.body(color: t.inkSecondary)),
          ),
          TextButton(
            onPressed: () async {
              final name = nameCtrl.text.trim();
              if (name.isEmpty) return;
              try {
                await _channelService.createCategory(widget.channelId, name);
                if (mounted) Navigator.pop(dialogCtx);
              } catch (e) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(e.toString()), backgroundColor: t.statusDanger),
                  );
                }
              }
            },
            child: Text(
              l10n.create,
              style: FolioTypography.body(color: t.signalCoral, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) => nameCtrl.dispose());
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return Drawer(
      backgroundColor: t.bgCanvas,
      child: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
              decoration: BoxDecoration(
                color: t.surfaceCard,
                border: Border(
                  bottom: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  FolioMonoBadge(
                    label: folioUpper(context, l10n.roomManagement),
                    fontSize: 12,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 5,
                    ),
                  ),
                  if (widget.isOwner)
                    PopupMenuButton<String>(
                      icon: Icon(
                        Icons.add_circle_outline_rounded,
                        color: t.signalCoral,
                        size: 22,
                      ),
                      color: t.surfaceCard,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                        side: BorderSide(color: t.borderSubtle),
                      ),
                      onSelected: (val) {
                        if (val == 'add_room') {
                          showDialog(
                            context: context,
                            builder: (_) =>
                                CreateRoomDialog(channelId: widget.channelId),
                          );
                        } else if (val == 'add_category') {
                          _showCreateCategoryDialog();
                        }
                      },
                      itemBuilder: (_) => [
                        PopupMenuItem(
                          value: 'add_room',
                          child: Row(
                            children: [
                              Icon(Icons.tag_rounded, color: t.inkSecondary, size: 18),
                              const SizedBox(width: 12),
                              Text(
                                l10n.createTextChannel,
                                style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                        PopupMenuItem(
                          value: 'add_category',
                          child: Row(
                            children: [
                              Icon(Icons.folder_outlined, color: t.inkSecondary, size: 18),
                              const SizedBox(width: 12),
                              Text(
                                l10n.localeName == 'tr'
                                    ? "Kategori Oluştur"
                                    : "Create Category",
                                style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),

            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: _channelService.streamCategories(widget.channelId),
                builder: (context, catSnapshot) {
                  return StreamBuilder<QuerySnapshot>(
                    stream: _channelService.streamRooms(widget.channelId),
                    builder: (context, roomSnapshot) {
                      List<Widget> listItems = [];

                      // 1. General Default Room
                      listItems.add(_buildRoomTile(
                          name: l10n.generalChannel,
                          type: 'text',
                          isSelected: widget.currentRoomId == null,
                          membersCount: 0,
                          maxCapacity: 0,
                          onTap: () async {
                            if (widget.currentRoomId != null) {
                              await _channelService.leaveRoom(
                                  widget.channelId, widget.currentRoomId!);
                            }
                            widget.onRoomSelected(null, "general", 'text');
                            Navigator.pop(context);
                          }));

                      if (!roomSnapshot.hasData) {
                        return const NotificationListSkeleton(count: 5);
                      }

                      final rooms = roomSnapshot.data!.docs;
                      final categories =
                          catSnapshot.hasData ? catSnapshot.data!.docs : [];

                      // 2. Grouped Rooms by Category
                      for (var catDoc in categories) {
                        final catData = catDoc.data() as Map<String, dynamic>;
                        final catId = catDoc.id;
                        final catName = catData['name'] ?? 'Category';

                        // Category Header
                        listItems.add(_buildCategoryHeader(catName, catId));

                        // Filter rooms for this category
                        final catRooms = rooms.where((r) =>
                            (r.data() as Map<String, dynamic>)['categoryId'] ==
                            catId);
                        for (var roomDoc in catRooms) {
                          final roomData =
                              roomDoc.data() as Map<String, dynamic>;
                          final roomId = roomDoc.id;
                          final roomName = roomData['name'] ?? 'room';
                          listItems.add(_buildRoomTile(
                            name: roomName,
                            type: roomData['type'] ?? 'text',
                            membersCount: roomData['membersCount'] ?? 0,
                            maxCapacity: roomData['maxCapacity'] ?? 0,
                            isSelected: widget.currentRoomId == roomId,
                            onTap: () => _handleRoomTap(roomData, roomId),
                            onLongPress: widget.isOwner
                                ? () => _showRenameRoomDialog(roomId, roomName)
                                : null,
                          ));
                        }
                      }

                      // 3. Uncategorized Rooms
                      final uncategorizedRooms = rooms.where((r) =>
                          (r.data() as Map<String, dynamic>)['categoryId'] ==
                          null);
                      if (uncategorizedRooms.isNotEmpty &&
                          categories.isNotEmpty) {
                        listItems.add(_buildCategoryHeader(
                            l10n.localeName == 'tr'
                                ? "Kategorisiz"
                                : "Uncategorized",
                            null));
                      }
                      for (var roomDoc in uncategorizedRooms) {
                        final roomData = roomDoc.data() as Map<String, dynamic>;
                        final roomId = roomDoc.id;
                        final roomName = roomData['name'] ?? 'room';
                        listItems.add(_buildRoomTile(
                          name: roomName,
                          type: roomData['type'] ?? 'text',
                          membersCount: roomData['membersCount'] ?? 0,
                          maxCapacity: roomData['maxCapacity'] ?? 0,
                          isSelected: widget.currentRoomId == roomId,
                          onTap: () => _handleRoomTap(roomData, roomId),
                          onLongPress: widget.isOwner
                              ? () => _showRenameRoomDialog(roomId, roomName)
                              : null,
                        ));
                      }

                      return ListView(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 12),
                        children: listItems,
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryHeader(String name, String? categoryId) {
    final t = context.folio;
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 20, 8, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: InkWell(
              onLongPress: widget.isOwner && categoryId != null
                  ? () => _showRenameCategoryDialog(categoryId, name)
                  : null,
              child: Text(
                name.toUpperCase(),
                style: FolioTypography.mono(
                  color: t.inkMuted,
                  fontWeight: FontWeight.w700,
                  fontSize: 10.5,
                  letterSpacing: 1.0,
                ),
              ),
            ),
          ),
          if (widget.isOwner && categoryId != null)
            GestureDetector(
              onTap: () =>
                  _channelService.deleteCategory(widget.channelId, categoryId),
              child: Icon(Icons.close_rounded, color: t.inkMuted, size: 15),
            ),
        ],
      ),
    );
  }

  Widget _buildRoomTile({
    required String name,
    required String type,
    required bool isSelected,
    required VoidCallback onTap,
    VoidCallback? onLongPress,
    required int membersCount,
    required int maxCapacity,
  }) {
    final t = context.folio;
    IconData icon;
    if (type == 'locked') {
      icon = Icons.lock_rounded;
    } else if (type == 'broadcast') {
      icon = Icons.campaign_rounded;
    } else if (type == 'voice') {
      icon = Icons.mic_rounded;
    } else {
      icon = Icons.tag_rounded;
    }

    final bool isFull = maxCapacity > 0 && membersCount >= maxCapacity;
    final String serverCountText =
        maxCapacity > 0 ? "$membersCount/$maxCapacity" : "$membersCount";

    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
        color: isSelected ? t.surfaceCard : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? t.signalCoral.withValues(alpha: 0.65) : Colors.transparent,
          width: FolioMetrics.hairline,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: isFull && !isSelected ? null : onTap,
        onLongPress: onLongPress,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          child: Row(
            children: [
              Icon(
                icon,
                size: 19,
                color: isSelected ? t.signalCoral : t.inkMuted,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: FolioTypography.body(
                        color: isSelected
                            ? t.inkPrimary
                            : (isFull ? t.statusDanger : t.inkSecondary),
                        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                        fontSize: 14,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (maxCapacity > 0 || membersCount > 0)
                      Text(
                        isFull
                            ? "FULL ($serverCountText)"
                            : "$serverCountText members",
                        style: FolioTypography.mono(
                          color: isFull ? t.statusDanger : t.inkMuted,
                          fontSize: 10,
                        ),
                      ),
                  ],
                ),
              ),
              if (isSelected)
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: t.signalCoral,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
