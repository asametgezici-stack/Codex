import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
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
  final Set<String> _unlockedRoomIds = <String>{};
  final Set<String> _lockedRoomIds = <String>{};

  Future<void> _leavePreviousRoomIfUnlocked(String? targetRoomId) async {
    final prevId = widget.currentRoomId;
    if (prevId == null || prevId == targetRoomId) return;
    // Preserve locked-room unlock membership in Firestore when switching rooms.
    if (_lockedRoomIds.contains(prevId)) return;
    await _channelService.leaveRoom(widget.channelId, prevId).catchError((_) {});
  }

  Future<void> _handleRoomTap(
      Map<String, dynamic> roomData, String roomId) async {
    final type = (roomData['type'] ?? 'text').toString();
    final bool isLocked = type == 'locked' ||
        roomData['isLocked'] == true ||
        roomData['isPasswordProtected'] == true;
    final roomName = (roomData['name'] ?? 'room').toString();

    if (widget.currentRoomId == roomId) {
      if (mounted) Navigator.pop(context);
      return;
    }

    try {
      if (isLocked) {
        final bool alreadyUnlocked = widget.isOwner ||
            _unlockedRoomIds.contains(roomId) ||
            await _channelService.isRoomMember(widget.channelId, roomId);
        if (!mounted) return;

        if (alreadyUnlocked) {
          _unlockedRoomIds.add(roomId);
          await _leavePreviousRoomIfUnlocked(roomId);
          if (widget.isOwner) {
            await _channelService
                .joinRoom(widget.channelId, roomId)
                .catchError((_) {});
          }
          if (mounted) {
            widget.onRoomSelected(roomId, roomName, 'locked');
            Navigator.pop(context);
          }
        } else {
          _showPasswordDialog(roomId, roomName);
        }
      } else {
        await _leavePreviousRoomIfUnlocked(roomId);
        await _channelService.joinRoom(widget.channelId, roomId);
        if (mounted) {
          widget.onRoomSelected(roomId, roomName, type);
          Navigator.pop(context);
        }
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        String errorMsg = e.toString().replaceFirst('Exception: ', '');
        if (errorMsg.contains("Room is full")) {
          errorMsg = l10n.roomFull;
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMsg),
            backgroundColor: context.folio.statusDanger,
          ),
        );
      }
    }
  }

  void _showPasswordDialog(String roomId, String roomName) {
    final passCtrl = TextEditingController();
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    bool submitting = false;
    bool obscure = true;
    String? inlineError;

    showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (dialogCtx, setDialogState) {
          Future<void> submitPassword() async {
            if (submitting) return;
            final entered = passCtrl.text.trim();
            if (entered.isEmpty) {
              setDialogState(() {
                inlineError = l10n.passwordRequired;
              });
              return;
            }
            setDialogState(() {
              submitting = true;
              inlineError = null;
            });
            try {
              final ok = await _channelService.verifyAndJoinLockedRoom(
                channelId: widget.channelId,
                roomId: roomId,
                password: entered,
              );
              if (!ok) {
                if (dialogCtx.mounted) {
                  setDialogState(() {
                    submitting = false;
                    inlineError = l10n.ecoV2ClubWrongPassword;
                  });
                }
                return;
              }
              _unlockedRoomIds.add(roomId);
              await _leavePreviousRoomIfUnlocked(roomId);
              if (dialogCtx.mounted) Navigator.pop(dialogCtx);
              if (mounted) {
                widget.onRoomSelected(roomId, roomName, 'locked');
                Navigator.pop(context);
              }
            } on FirebaseFunctionsException catch (e) {
              if (dialogCtx.mounted) {
                setDialogState(() {
                  submitting = false;
                  inlineError = (e.message != null && e.message!.trim().isNotEmpty)
                      ? e.message!.trim()
                      : l10n.unknownError;
                });
              }
            } catch (_) {
              if (dialogCtx.mounted) {
                setDialogState(() {
                  submitting = false;
                  inlineError = l10n.unknownError;
                });
              }
            }
          }

          return AlertDialog(
            backgroundColor: t.surfaceCard,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
              side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
            ),
            title: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: t.signalCoral.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: t.signalCoral.withValues(alpha: 0.35),
                      width: FolioMetrics.hairline,
                    ),
                  ),
                  child: Icon(Icons.lock_rounded, color: t.signalCoral, size: 18),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.enterRoomPassword(roomName),
                    style: FolioTypography.display(color: t.inkPrimary, fontSize: 17),
                  ),
                ),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.ecoV2ClubLockedRoomPrompt,
                  style: FolioTypography.body(color: t.inkSecondary, fontSize: 13),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: passCtrl,
                  obscureText: obscure,
                  autofocus: true,
                  enabled: !submitting,
                  textInputAction: TextInputAction.done,
                  onChanged: (_) {
                    if (inlineError != null) {
                      setDialogState(() => inlineError = null);
                    }
                  },
                  onSubmitted: (_) => submitPassword(),
                  style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
                  decoration: ChannelTheme.inputDecoration(
                    label: l10n.password,
                    icon: Icons.lock_outline_rounded,
                    context: dialogCtx,
                  ).copyWith(
                    suffixIcon: IconButton(
                      icon: Icon(
                        obscure
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        size: 18,
                        color: t.inkMuted,
                      ),
                      onPressed: () => setDialogState(() => obscure = !obscure),
                    ),
                  ),
                ),
                if (inlineError != null) ...[
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    decoration: BoxDecoration(
                      color: t.statusDanger.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: t.statusDanger.withValues(alpha: 0.35),
                        width: FolioMetrics.hairline,
                      ),
                    ),
                    child: Text(
                      inlineError!,
                      style: FolioTypography.body(
                        color: t.statusDanger,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ],
            ),
            actions: [
              TextButton(
                onPressed: submitting ? null : () => Navigator.pop(dialogCtx),
                child: Text(
                  l10n.cancel,
                  style: FolioTypography.body(color: t.inkSecondary),
                ),
              ),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: t.signalCoral,
                  foregroundColor: t.contrastInk,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                ),
                onPressed: submitting ? null : submitPassword,
                child: submitting
                    ? SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: t.contrastInk,
                        ),
                      )
                    : Text(
                        l10n.unlock,
                        style: FolioTypography.body(
                          color: t.contrastInk,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
              ),
            ],
          );
        },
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
          l10n.odayiYenidenAdlandir,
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
                if (dialogCtx.mounted) Navigator.pop(dialogCtx);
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
          l10n.kategoriyiYenidenAdlandir,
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
                if (dialogCtx.mounted) Navigator.pop(dialogCtx);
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
          l10n.kategoriOlustur,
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
                if (dialogCtx.mounted) Navigator.pop(dialogCtx);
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
                                l10n.kategoriOlustur,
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
                            final nav = Navigator.of(context);
                            await _leavePreviousRoomIfUnlocked(null);
                            widget.onRoomSelected(null, "general", 'text');
                            if (mounted) nav.pop();
                          }));

                      if (!roomSnapshot.hasData) {
                        return const NotificationListSkeleton(count: 5);
                      }

                      final rooms = roomSnapshot.data!.docs;
                      _lockedRoomIds
                        ..clear()
                        ..addAll(
                          rooms.where((r) {
                            final rd = r.data() as Map<String, dynamic>;
                            return rd['type'] == 'locked' ||
                                rd['isLocked'] == true ||
                                rd['isPasswordProtected'] == true;
                          }).map((r) => r.id),
                        );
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
                          final roomName = (roomData['name'] ?? 'room').toString();
                          final effectiveType = (roomData['type'] == 'locked' ||
                                  roomData['isLocked'] == true ||
                                  roomData['isPasswordProtected'] == true)
                              ? 'locked'
                              : (roomData['type'] ?? 'text').toString();
                          listItems.add(_buildRoomTile(
                            name: roomName,
                            type: effectiveType,
                            isUnlocked: widget.isOwner ||
                                _unlockedRoomIds.contains(roomId),
                            membersCount: (roomData['membersCount'] as num?)?.toInt() ?? 0,
                            maxCapacity: (roomData['maxCapacity'] as num?)?.toInt() ?? 0,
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
                            l10n.kategorisiz,
                            null));
                      }
                      for (var roomDoc in uncategorizedRooms) {
                        final roomData = roomDoc.data() as Map<String, dynamic>;
                        final roomId = roomDoc.id;
                        final roomName = (roomData['name'] ?? 'room').toString();
                        final effectiveType = (roomData['type'] == 'locked' ||
                                roomData['isLocked'] == true ||
                                roomData['isPasswordProtected'] == true)
                            ? 'locked'
                            : (roomData['type'] ?? 'text').toString();
                        listItems.add(_buildRoomTile(
                          name: roomName,
                          type: effectiveType,
                          isUnlocked: widget.isOwner ||
                              _unlockedRoomIds.contains(roomId),
                          membersCount: (roomData['membersCount'] as num?)?.toInt() ?? 0,
                          maxCapacity: (roomData['maxCapacity'] as num?)?.toInt() ?? 0,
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
    bool isUnlocked = false,
  }) {
    final t = context.folio;
    IconData icon;
    if (type == 'locked') {
      icon = isUnlocked ? Icons.lock_open_rounded : Icons.lock_rounded;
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
                            ? AppLocalizations.of(context)!.channelFullCount(serverCountText)
                            : AppLocalizations.of(context)!.channelMembersCountLabel(serverCountText),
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
