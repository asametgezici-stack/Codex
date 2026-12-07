import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/chat_service.dart';
import '../../services/firestore_helper.dart';
import '../../services/user_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../widgets/common/codex_cached_image.dart';
import '../../widgets/mobile/folio_bento.dart';
import '../../widgets/mobile/folio_buttons.dart';
import '../../widgets/skeleton/skeleton_loaders.dart';
import 'chat_detail_screen.dart';

class NewMessageSearchScreen extends StatefulWidget {
  final String? imageToSend;
  const NewMessageSearchScreen({super.key, this.imageToSend});

  @override
  State<NewMessageSearchScreen> createState() => _NewMessageSearchScreenState();
}

class _NewMessageSearchScreenState extends State<NewMessageSearchScreen> {
  String _searchQuery = "";
  final currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';
  final ChatService _chatService = ChatService();
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;
  List<Map<String, dynamic>> _users = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadInitialUsers();
  }

  Future<void> _loadInitialUsers() async {
    try {
      final snap = await FirestoreHelper.getSmartData(
        FirebaseFirestore.instance.collection('users').limit(25),
        refreshInterval: const Duration(minutes: 10),
      );
      if (!mounted) return;
      setState(() {
        _users = snap.docs
            .where((d) => d.id != currentUserId)
            .map((d) => {'uid': d.id, ...(d.data() as Map<String, dynamic>)})
            .toList();
        _isLoading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _onQueryChanged(String value) {
    setState(() => _searchQuery = value);
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () async {
      final q = value.trim();
      if (q.isEmpty) {
        await _loadInitialUsers();
        return;
      }
      if (mounted) setState(() => _isLoading = true);
      final results = await UserService.instance.searchUsers(
        q,
        excludeUid: currentUserId,
      );
      if (!mounted) return;
      setState(() {
        _users = results;
        _isLoading = false;
      });
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        toolbarHeight: 66,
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
        title: Container(
          height: 44,
          decoration: BoxDecoration(
            color: t.surfaceCard,
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            border: Border.all(
              color: t.borderSubtle,
              width: FolioMetrics.hairline,
            ),
          ),
          child: TextField(
            controller: _searchController,
            onChanged: _onQueryChanged,
            style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
            decoration: InputDecoration(
              hintText: l10n.searchUser,
              hintStyle: FolioTypography.body(color: t.inkMuted, fontSize: 14),
              prefixIcon: Icon(Icons.search_rounded, color: t.inkMuted, size: 18),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      icon: Icon(Icons.close_rounded, color: t.inkMuted, size: 18),
                      onPressed: () {
                        _searchController.clear();
                        _onQueryChanged("");
                      },
                    )
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 11),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Builder(
          builder: (context) {
            if (_isLoading && _users.isEmpty) {
              return const SingleChildScrollView(child: NotificationListSkeleton(count: 6));
            }

            final filteredUsers = _users.where((data) {
              final uid = (data['uid'] ?? '').toString();
              if (uid == currentUserId) return false;
              final name = (data['name'] ?? "").toString().toLowerCase();
              final username = (data['username'] ?? "").toString().toLowerCase();
              final query = _searchQuery.trim().toLowerCase();
              if (query.isEmpty) return true;
              return name.contains(query) || username.contains(query);
            }).toList();

            if (filteredUsers.isEmpty) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: FolioBentoCard(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: t.signalCoral.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: t.signalCoral.withValues(alpha: 0.25)),
                          ),
                          child: Icon(
                            Icons.person_search_rounded,
                            size: 30,
                            color: t.signalCoral,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          l10n.userNotFound,
                          textAlign: TextAlign.center,
                          style: FolioTypography.body(
                            color: t.inkPrimary,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(14, 8, 14, 24),
              physics: const BouncingScrollPhysics(),
              itemCount: filteredUsers.length,
              itemBuilder: (context, index) {
                final userData = filteredUsers[index];
                final otherUserId = (userData['uid'] ?? '').toString();
                final displayName = (userData["name"] ?? l10n.unknown).toString();
                final rawUsername = (userData["username"] ?? "").toString();

                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: FolioBentoCard(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    borderRadius: FolioMetrics.midRadius,
                    onTap: () {
                      final String chatId =
                          _chatService.getChatId(currentUserId, otherUserId);
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChatDetailScreen(
                            chatId: chatId,
                            otherUserName: userData["name"] ?? l10n.userColumn,
                            otherUserImg: userData["profilePic"],
                            otherUserId: otherUserId,
                            initialImage: widget.imageToSend,
                          ),
                        ),
                      );
                    },
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: t.signalCoral, width: 1.5),
                          ),
                          child: CodexAvatar(
                            imageUrl: userData["profilePic"]?.toString(),
                            name: displayName,
                            radius: 22,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                displayName,
                                style: FolioTypography.body(
                                  color: t.inkPrimary,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              if (rawUsername.isNotEmpty) ...[
                                const SizedBox(height: 2),
                                Text(
                                  rawUsername.startsWith('@') ? rawUsername : "@$rawUsername",
                                  style: FolioTypography.mono(
                                    color: t.inkSecondary,
                                    fontSize: 11.5,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ],
                          ),
                        ),
                        Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: t.contrastBlock,
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Icon(
                            widget.imageToSend != null
                                ? Icons.send_rounded
                                : Icons.chat_bubble_outline_rounded,
                            color: t.contrastInk,
                            size: 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
