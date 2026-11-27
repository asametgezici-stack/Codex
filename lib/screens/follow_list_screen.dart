import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final title = widget.isFollowers ? l10n.followers : l10n.following;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0D0C13) : const Color(0xFFF8F8FA),
      appBar: AppBar(
        title: Text(
          title,
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w800,
            fontSize: 20,
            letterSpacing: -0.3,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              controller: _searchController,
              style: GoogleFonts.outfit(fontSize: 14),
              decoration: InputDecoration(
                hintText: l10n.searchBook,
                hintStyle: GoogleFonts.outfit(fontSize: 13, color: Colors.grey),
                prefixIcon: const Icon(Icons.search_rounded, size: 20, color: Colors.orange),
                filled: true,
                fillColor: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(
                    color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.06),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(
                    color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.06),
                  ),
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              ),
              onChanged: (val) =>
                  setState(() => _searchQuery = val.toLowerCase()),
            ),
          ),
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(widget.userId)
            .collection(widget.isFollowers ? 'followers' : 'following')
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Colors.orange));
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
              child: Text(
                l10n.noResults,
                style: GoogleFonts.outfit(fontSize: 15, color: Colors.grey),
              ),
            );
          }

          final List<String> userIds =
              snapshot.data!.docs.map((doc) => doc.id).toList();

          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            itemCount: userIds.length,
            itemBuilder: (context, index) {
              return FutureBuilder<DocumentSnapshot>(
                future: FirebaseFirestore.instance
                    .collection('users')
                    .doc(userIds[index])
                    .get(),
                builder: (context, userSnap) {
                  if (!userSnap.hasData) return const SizedBox.shrink();

                  final userData =
                      userSnap.data!.data() as Map<String, dynamic>?;
                  if (userData == null) return const SizedBox.shrink();

                  final String name = userData['name'] ?? "";
                  final String username = userData['username'] ?? "";
                  final String profilePic = userData['profilePic'] ?? "";

                  if (_searchQuery.isNotEmpty &&
                      !name.toLowerCase().contains(_searchQuery) &&
                      !username.toLowerCase().contains(_searchQuery)) {
                    return const SizedBox.shrink();
                  }

                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF161522).withValues(alpha: 0.85)
                          : Colors.white.withValues(alpha: 0.95),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isDark
                            ? Colors.white.withValues(alpha: 0.07)
                            : Colors.black.withValues(alpha: 0.05),
                      ),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                      leading: CircleAvatar(
                        backgroundColor: isDark ? Colors.white12 : Colors.grey.shade200,
                        backgroundImage: profilePic.isNotEmpty ? NetworkImage(profilePic) : null,
                        child: profilePic.isEmpty
                            ? const Icon(Icons.person_rounded, color: Colors.grey)
                            : null,
                      ),
                      title: Text(
                        name,
                        style: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 15),
                      ),
                      subtitle: Text(
                        username.isNotEmpty ? "@$username" : "",
                        style: GoogleFonts.outfit(fontSize: 13, color: Colors.grey),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                PublicProfileScreen(userId: userIds[index]),
                          ),
                        );
                      },
                      trailing: (widget.userId == _currentUserId && !widget.isFollowers)
                          ? TextButton(
                              onPressed: () => _unfollowUser(userIds[index]),
                              style: TextButton.styleFrom(foregroundColor: Colors.redAccent),
                              child: Text(
                                l10n.unfollow,
                                style: GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 13),
                              ),
                            )
                          : const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey),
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
