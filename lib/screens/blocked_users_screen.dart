import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../services/discussion_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/common/codex_cached_image.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';

class BlockedUsersScreen extends StatefulWidget {
  const BlockedUsersScreen({super.key});

  @override
  State<BlockedUsersScreen> createState() => _BlockedUsersScreenState();
}

class _BlockedUsersScreenState extends State<BlockedUsersScreen> {
  final DiscussionService _service = DiscussionService();
  List<Map<String, dynamic>>? _blockedUsers;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadBlockedUsers();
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
                label: folioUpper(context, l10n.blockUser),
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

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 28),
      physics: const BouncingScrollPhysics(),
      itemCount: _blockedUsers!.length,
      itemBuilder: (context, index) {
        final user = _blockedUsers![index];
        final String? profilePic = user['profilePic'];
        final String name = (user['name'] ?? "").toString();
        final String? username = user['username']?.toString();

        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: FolioBentoCard(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            borderRadius: FolioMetrics.midRadius,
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
                    setState(() {
                      _blockedUsers!.removeAt(index);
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
                          _blockedUsers!.insert(index, deletedUser);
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
    );
  }
}
