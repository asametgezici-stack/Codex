import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../services/user_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/common/codex_cached_image.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';
import 'public_profile_screen.dart';

class FollowListScreen extends StatefulWidget {
  final String userId;
  final bool isFollowers;

  const FollowListScreen({
    super.key,
    required this.userId,
    required this.isFollowers,
  });

  @override
  State<FollowListScreen> createState() => _FollowListScreenState();
}

class _FollowListScreenState extends State<FollowListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";
  final String _currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _unfollowUser(String targetId) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final firestore = FirebaseFirestore.instance;

      await firestore.runTransaction((transaction) async {
        transaction.delete(firestore
            .collection('users')
            .doc(_currentUserId)
            .collection('following')
            .doc(targetId));
        transaction.delete(firestore
            .collection('users')
            .doc(targetId)
            .collection('followers')
            .doc(_currentUserId));

        final currentUserDoc = await transaction
            .get(firestore.collection('users').doc(_currentUserId));
        final targetUserDoc =
            await transaction.get(firestore.collection('users').doc(targetId));

        final currentData = currentUserDoc.data();
        final targetData = targetUserDoc.data();
        int currentFollowing = 0;
        if (currentData is Map<String, dynamic>) {
          final stats = currentData['stats'] as Map<String, dynamic>?;
          currentFollowing = (stats?['following'] as int?) ?? 0;
        }
        int targetFollowers = 0;
        if (targetData is Map<String, dynamic>) {
          targetFollowers = (targetData['followerCount'] as int?) ?? 0;
        }

        transaction.update(firestore.collection('users').doc(_currentUserId), {
          'stats.following': (currentFollowing > 0) ? currentFollowing - 1 : 0,
        });
        transaction.update(firestore.collection('users').doc(targetId), {
          'followerCount': (targetFollowers > 0) ? targetFollowers - 1 : 0,
          'stats.followers': (targetFollowers > 0) ? targetFollowers - 1 : 0,
        });
      });

      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.success)));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.error(e.toString()))));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final title = widget.isFollowers ? l10n.followers : l10n.following;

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
                label: folioUpper(context, title),
                fontSize: 12.5,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
              ),
            ),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(62),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 4, 14, 10),
            child: Container(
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
                style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
                decoration: InputDecoration(
                  hintText: l10n.searchBook,
                  hintStyle: FolioTypography.body(color: t.inkMuted, fontSize: 13.5),
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    size: 19,
                    color: t.signalCoral,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 11,
                    horizontal: 14,
                  ),
                ),
                onChanged: (val) =>
                    setState(() => _searchQuery = val.toLowerCase()),
              ),
            ),
          ),
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(widget.userId)
            .collection(widget.isFollowers ? 'followers' : 'following')
            .limit(100)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const SingleChildScrollView(child: SearchResultSkeleton(count: 6));
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: FolioBentoCard(
                  padding: const EdgeInsets.all(26),
                  child: Text(
                    l10n.noResults,
                    style: FolioTypography.body(color: t.inkSecondary, fontSize: 15),
                  ),
                ),
              ),
            );
          }

          final List<String> userIds =
              snapshot.data!.docs.map((doc) => doc.id).toList();

          return FutureBuilder<List<Map<String, dynamic>>>(
            future: UserService.instance.getUsersByIds(userIds),
            builder: (context, usersSnap) {
              if (!usersSnap.hasData) {
                return const SingleChildScrollView(child: SearchResultSkeleton(count: 6));
              }

              final filtered = usersSnap.data!.where((userData) {
                if (_searchQuery.isEmpty) return true;
                final name = (userData['name'] ?? '').toString().toLowerCase();
                final username =
                    (userData['username'] ?? '').toString().toLowerCase();
                return name.contains(_searchQuery) ||
                    username.contains(_searchQuery);
              }).toList();

              if (filtered.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: FolioBentoCard(
                      padding: const EdgeInsets.all(26),
                      child: Text(
                        l10n.noResults,
                        style: FolioTypography.body(color: t.inkSecondary, fontSize: 15),
                      ),
                    ),
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(14, 8, 14, 28),
                physics: const BouncingScrollPhysics(),
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final userData = filtered[index];
                  final targetUid = userData['uid']?.toString() ?? '';
                  final String name = userData['name'] ?? "";
                  final String username = userData['username'] ?? "";
                  final String profilePic = userData['profilePic'] ?? "";

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: FolioBentoCard(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                      borderRadius: FolioMetrics.midRadius,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                PublicProfileScreen(userId: targetUid),
                          ),
                        );
                      },
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(1.5),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: t.signalCoral.withValues(alpha: 0.6),
                              ),
                            ),
                            child: CodexAvatar(
                              imageUrl: profilePic,
                              name: name,
                              radius: 20,
                            ),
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
                                if (username.isNotEmpty) ...[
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
                          if (widget.userId == _currentUserId && !widget.isFollowers)
                            GestureDetector(
                              onTap: () => _unfollowUser(targetUid),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: t.statusDanger.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: t.statusDanger.withValues(alpha: 0.35),
                                  ),
                                ),
                                child: Text(
                                  l10n.unfollow,
                                  style: FolioTypography.mono(
                                    color: t.statusDanger,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            )
                          else
                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 14,
                              color: t.inkMuted,
                            ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
