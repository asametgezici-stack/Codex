import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../services/discussion_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/common/codex_cached_image.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';
import 'public_profile_screen.dart';

class BlockedUsersScreen extends StatefulWidget {
  const BlockedUsersScreen({super.key});

  @override
  State<BlockedUsersScreen> createState() => _BlockedUsersScreenState();
}

class _BlockedUsersScreenState extends State<BlockedUsersScreen> {
  final DiscussionService _service = DiscussionService();
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>>? _blockedUsers;
  String _searchQuery = '';
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadBlockedUsers();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadBlockedUsers() async {
    try {
      final users = await _service.getBlockedUsers();
      if (mounted) {
        setState(() {
          _blockedUsers = users;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = e.toString();
          _isLoading = false;
        });
      }
    }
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
        title: Row(
          children: [
            Flexible(
              child: FolioMonoBadge(
                label: folioUpper(context, l10n.webBlockedUsersTitle),
                fontSize: 12.5,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
              ),
            ),
          ],
        ),
      ),
      body: _buildBody(l10n, t),
    );
  }

  Widget _buildBody(AppLocalizations l10n, FolioTokens t) {
    if (_isLoading) {
      return const SingleChildScrollView(child: SearchResultSkeleton(count: 5));
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: FolioBentoCard(
            child: Text(
              l10n.error(_errorMessage!),
              style: FolioTypography.body(color: t.statusDanger, fontSize: 14),
            ),
          ),
        ),
      );
    }

    if (_blockedUsers == null || _blockedUsers!.isEmpty) {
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
                  child: Icon(Icons.block_rounded, size: 30, color: t.signalCoral),
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.noBlockedUsers,
                  textAlign: TextAlign.center,
                  style: FolioTypography.body(
                    color: t.inkSecondary,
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

    final q = _searchQuery.trim().toLowerCase();
    final filtered = q.isEmpty
        ? _blockedUsers!
        : _blockedUsers!.where((u) {
            final n = (u['name'] ?? '').toString().toLowerCase();
            final un = (u['username'] ?? '').toString().toLowerCase();
            return n.contains(q) || un.contains(q);
          }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 6, 14, 10),
          child: TextField(
            controller: _searchController,
            onChanged: (v) => setState(() => _searchQuery = v),
            style: FolioTypography.body(fontSize: 14, color: t.inkPrimary),
            decoration: InputDecoration(
              hintText: l10n.search,
              hintStyle: FolioTypography.body(fontSize: 13.5, color: t.inkMuted),
              prefixIcon: Icon(Icons.search_rounded, color: t.inkMuted, size: 19),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      icon: Icon(Icons.close_rounded, color: t.inkMuted, size: 18),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _searchQuery = '');
                      },
                    )
                  : null,
              filled: true,
              fillColor: t.surfaceCard,
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                borderSide: BorderSide(color: t.borderSubtle),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                borderSide: BorderSide(color: t.borderSubtle),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                borderSide: BorderSide(color: t.signalCoral, width: 1.2),
              ),
            ),
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            color: t.signalCoral,
            onRefresh: _loadBlockedUsers,
            child: filtered.isEmpty
                ? ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(32),
                        child: Center(
                          child: Text(
                            l10n.noResultsFound,
                            style: FolioTypography.body(color: t.inkMuted, fontSize: 14),
                          ),
                        ),
                      ),
                    ],
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(14, 4, 14, 28),
                    physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final user = filtered[index];
        final String? profilePic = user['profilePic'];
        final String rawName = (user['name'] ?? '').toString().trim();
        final String name =
            (rawName.isEmpty || rawName == 'Unknown User') ? l10n.unknown : rawName;
        final String? username = user['username']?.toString();

        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: FolioBentoCard(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            borderRadius: FolioMetrics.midRadius,
            onTap: (user['uid'] ?? '').toString().isNotEmpty
                ? () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            PublicProfileScreen(userId: user['uid'].toString()),
                      ),
                    )
                : null,
            child: Row(
              children: [
                CodexAvatar(
                  imageUrl: profilePic,
                  name: name,
                  radius: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: FolioTypography.body(
                          color: t.inkPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (username != null && username.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          username.startsWith('@') ? username : "@$username",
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
                GestureDetector(
                  onTap: () async {
                    final scaffoldMessenger = ScaffoldMessenger.of(context);
                    final successMessage = l10n.unblockSuccess;
                    final bottomPadding = MediaQuery.of(context).padding.bottom;

                    final deletedUser = user;
                    final originalIndex = _blockedUsers!.indexWhere((u) => u['uid'] == user['uid']);
                    setState(() {
                      if (originalIndex >= 0) _blockedUsers!.removeAt(originalIndex);
                    });

                    try {
                      await _service.unblockUser(user['uid']);
                      if (mounted) {
                        scaffoldMessenger.showSnackBar(
                          SnackBar(
                            content: Text(successMessage),
                            backgroundColor: t.statusSuccess,
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            margin: EdgeInsets.only(
                              bottom: 90 + bottomPadding,
                              left: 16,
                              right: 16,
                            ),
                          ),
                        );
                      }
                    } catch (e) {
                      if (mounted) {
                        setState(() {
                          if (originalIndex >= 0) {
                            _blockedUsers!.insert(originalIndex.clamp(0, _blockedUsers!.length), deletedUser);
                          }
                        });
                        scaffoldMessenger.showSnackBar(
                          SnackBar(content: Text(l10n.error(e.toString()))),
                        );
                      }
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                    decoration: BoxDecoration(
                      color: t.statusDanger.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: t.statusDanger.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Text(
                      l10n.unblockUser,
                      style: FolioTypography.mono(
                        color: t.statusDanger,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
      ),
    ),
        ),
      ],
    );
  }
}
