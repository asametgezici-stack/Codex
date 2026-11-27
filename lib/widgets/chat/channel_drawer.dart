import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/theme/channel_theme.dart';
import 'package:google_fonts/google_fonts.dart';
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
    final int maxCapacity = roomData['maxCapacity'] ?? 0;
    final int currentCount = roomData['membersCount'] ?? 0;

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
    showDialog(
        context: context,
        builder: (dialogCtx) => AlertDialog(
              backgroundColor: ChannelTheme.matteSurface,
              title: Text(
                  AppLocalizations.of(context)!.enterRoomPassword(roomName),
                  style: GoogleFonts.outfit(
                      color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              content: TextField(
                controller: passCtrl,
                style: GoogleFonts.outfit(color: Colors.white),
                decoration: ChannelTheme.inputDecoration(
                  label: AppLocalizations.of(context)!.password,
                  icon: Icons.lock_outline_rounded,
                ),
              ),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(dialogCtx),
                    child: Text(AppLocalizations.of(context)!.cancel, style: GoogleFonts.outfit(color: Colors.white54))),
                TextButton(
                    onPressed: () async {
                      if (passCtrl.text.trim() == correctPassword) {
                        Navigator.pop(dialogCtx); // Close Dialog
                        try {
                          if (widget.currentRoomId != null &&
                              widget.currentRoomId != roomId) {
                            await _channelService.leaveRoom(
                                widget.channelId, widget.currentRoomId!);
                          }
                          await _channelService.joinRoom(
                              widget.channelId, roomId);
                          if (mounted) {
                            widget.onRoomSelected(roomId, roomName, 'locked');
                            Navigator.pop(context); // Close Drawer
                          }
                        } catch (e) {
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                content: Text(e.toString()),
                                backgroundColor: Colors.red));
                          }
                        }
                      } else {
                        ScaffoldMessenger.of(dialogCtx).showSnackBar(SnackBar(
                            content: Text(AppLocalizations.of(context)!
                                .incorrectPassword),
                            backgroundColor: Colors.red));
                      }
                    },
                    child: Text(AppLocalizations.of(context)!.join, style: GoogleFonts.outfit(color: ChannelTheme.accentColor, fontWeight: FontWeight.bold))),
              ],
            ));
  }

  void _showRenameRoomDialog(String roomId, String currentName) {
      final l10n = AppLocalizations.of(context)!;
    final nameCtrl = TextEditingController(text: currentName);
    showDialog(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: ChannelTheme.matteSurface,
        title: Text(
            AppLocalizations.of(context)!.localeName == 'tr'
                ? "Odayı Yeniden Adlandır"
                : "Rename Room",
            style: GoogleFonts.outfit(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        content: TextField(
          controller: nameCtrl,
          autofocus: true,
          style: GoogleFonts.outfit(color: Colors.white),
          decoration: ChannelTheme.inputDecoration(
            label: l10n.roomName,
            icon: Icons.edit_rounded,
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(dialogCtx),
              child: Text(AppLocalizations.of(context)!.cancel, style: GoogleFonts.outfit(color: Colors.white54))),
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
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text(e.toString()),
                      backgroundColor: Colors.red));
                }
              }
            },
            child: Text(AppLocalizations.of(context)!.save, style: GoogleFonts.outfit(color: ChannelTheme.accentColor, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _showRenameCategoryDialog(String categoryId, String currentName) {
      final l10n = AppLocalizations.of(context)!;
    final nameCtrl = TextEditingController(text: currentName);
    showDialog(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: ChannelTheme.matteSurface,
        title: Text(
            AppLocalizations.of(context)!.localeName == 'tr'
                ? "Kategoriyi Yeniden Adlandır"
                : "Rename Category",
            style: GoogleFonts.outfit(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        content: TextField(
          controller: nameCtrl,
          autofocus: true,
          style: GoogleFonts.outfit(color: Colors.white),
          decoration: ChannelTheme.inputDecoration(
            label: l10n.categoryName,
            icon: Icons.category_rounded,
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(dialogCtx),
              child: Text(AppLocalizations.of(context)!.cancel, style: GoogleFonts.outfit(color: Colors.white54))),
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
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text(e.toString()),
                      backgroundColor: Colors.red));
                }
              }
            },
            child: Text(AppLocalizations.of(context)!.save, style: GoogleFonts.outfit(color: ChannelTheme.accentColor, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _showCreateCategoryDialog() {
      final l10n = AppLocalizations.of(context)!;
    final nameCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: ChannelTheme.matteSurface,
        title: Text(
            AppLocalizations.of(context)!.localeName == 'tr'
                ? "Kategori Oluştur"
                : "Create Category",
            style: GoogleFonts.outfit(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        content: TextField(
          controller: nameCtrl,
          autofocus: true,
          style: GoogleFonts.outfit(color: Colors.white),
          decoration: ChannelTheme.inputDecoration(
            label: l10n.categoryName,
            icon: Icons.add_box_rounded,
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(dialogCtx),
              child: Text(AppLocalizations.of(context)!.cancel, style: GoogleFonts.outfit(color: Colors.white54))),
          TextButton(
            onPressed: () async {
              final name = nameCtrl.text.trim();
              if (name.isEmpty) return;
              try {
                await _channelService.createCategory(widget.channelId, name);
                if (mounted) Navigator.pop(dialogCtx);
              } catch (e) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text(e.toString()),
                      backgroundColor: Colors.red));
                }
              }
            },
            child: Text(AppLocalizations.of(context)!.create, style: GoogleFonts.outfit(color: ChannelTheme.accentColor, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Drawer(
      backgroundColor: ChannelTheme.darkBackground,
      child: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.white10, width: 1)),
                color: ChannelTheme.darkBackground,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "CHANNELS",
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                      letterSpacing: 1.0,
                    ),
                  ),
                  if (widget.isOwner)
                    PopupMenuButton<String>(
                      icon: const Icon(Icons.add_circle_outline_rounded,
                          color: Colors.white70, size: 22),
                      color: ChannelTheme.matteSurface,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      onSelected: (val) {
                        if (val == 'add_room') {
                          showDialog(
                              context: context,
                              builder: (_) => CreateRoomDialog(
                                  channelId: widget.channelId));
                        } else if (val == 'add_category') {
                          _showCreateCategoryDialog();
                        }
                      },
                      itemBuilder: (_) => [
                        PopupMenuItem(
                            value: 'add_room',
                            child: Row(
                              children: [
                                const Icon(Icons.tag_rounded, color: Colors.white70, size: 18),
                                const SizedBox(width: 12),
                                Text(l10n!.createTextChannel,
                                    style: GoogleFonts.outfit(color: Colors.white)),
                              ],
                            )),
                        PopupMenuItem(
                            value: 'add_category',
                            child: Row(
                              children: [
                                const Icon(Icons.folder_outlined, color: Colors.white70, size: 18),
                                const SizedBox(width: 12),
                                Text(
                                    AppLocalizations.of(context)!.localeName == 'tr'
                                        ? "Kategori Oluştur"
                                        : "Create Category",
                                    style: GoogleFonts.outfit(color: Colors.white)),
                              ],
                            )),
                      ],
                    )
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
                          name: l10n!.generalChannel,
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
                        return const Center(child: CircularProgressIndicator());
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
                            AppLocalizations.of(context)!.localeName == 'tr'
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
                            horizontal: 8, vertical: 10),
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
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 24, 8, 8),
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
                style: GoogleFonts.outfit(
                  color: Colors.white38,
                  fontWeight: FontWeight.w800,
                  fontSize: 11,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ),
          if (widget.isOwner && categoryId != null)
            GestureDetector(
              onTap: () =>
                  _channelService.deleteCategory(widget.channelId, categoryId),
              child: const Icon(Icons.close_rounded, color: Colors.white24, size: 14),
            )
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
    IconData icon;
    if (type == 'locked') {
      icon = Icons.lock;
    } else if (type == 'broadcast') {
      icon = Icons.campaign;
    } else if (type == 'voice') {
      icon = Icons.mic_rounded;
    } else {
      icon = Icons.tag;
    }

    final bool isFull = maxCapacity > 0 && membersCount >= maxCapacity;
    final String serverCountText =
        maxCapacity > 0 ? "$membersCount/$maxCapacity" : "$membersCount";

    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
        color: isSelected ? ChannelTheme.matteSurface : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? ChannelTheme.accentColor.withOpacity(0.5) : Colors.transparent,
          width: 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: isFull && !isSelected ? null : onTap,
        onLongPress: onLongPress,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Row(
            children: [
              Icon(icon,
                  size: 20,
                  color: isSelected ? ChannelTheme.accentColor : Colors.white38),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: GoogleFonts.outfit(
                        color: isSelected ? Colors.white : (isFull ? Colors.redAccent : Colors.white70),
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                        fontSize: 14,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (maxCapacity > 0 || membersCount > 0)
                      Text(
                        isFull
                            ? "FULL ($serverCountText)"
                            : "$serverCountText members",
                        style: GoogleFonts.outfit(fontSize: 10, color: Colors.white24),
                      )
                  ],
                ),
              ),
              if (isSelected)
                const Icon(Icons.circle, size: 8, color: ChannelTheme.accentColor),
            ],
          ),
        ),
      ),
    );
  }
}
