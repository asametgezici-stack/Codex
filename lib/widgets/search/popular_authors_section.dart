import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../screens/public_profile_screen.dart';

/// Horizontal carousel of popular authors based on follower count.
class PopularAuthorsSection extends StatefulWidget {
  const PopularAuthorsSection({super.key});

  @override
  State<PopularAuthorsSection> createState() => _PopularAuthorsSectionState();
}

class _PopularAuthorsSectionState extends State<PopularAuthorsSection> {
  List<DocumentSnapshot> _authors = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchPopularAuthors();
  }

  Future<void> _fetchPopularAuthors() async {
    try {
      // Get users with highest follower count
      final snapshot = await FirebaseFirestore.instance
          .collection('users')
          .orderBy('followerCount', descending: true)
          .limit(15)
          .get();

      // Filter to only show users who have published stories
      final authors = snapshot.docs.where((doc) {
        final data = doc.data();
        final followerCount = data['followerCount'] ?? 0;
        return followerCount > 0;
      }).toList();

      if (mounted) {
        setState(() {
          _authors = authors;
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('Error fetching popular authors: $e');
      // Fallback: try without ordering (in case index doesn't exist)
      try {
        final snapshot = await FirebaseFirestore.instance
            .collection('users')
            .limit(20)
            .get();

        final sorted = snapshot.docs.toList()
          ..sort((a, b) {
            final fa = (a.data()['followerCount'] ?? 0) as int;
            final fb = (b.data()['followerCount'] ?? 0) as int;
            return fb.compareTo(fa);
          });

        if (mounted) {
          setState(() {
            _authors = sorted.take(15).toList();
            _isLoading = false;
          });
        }
      } catch (_) {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);

    if (_isLoading) {
      return const SizedBox(
        height: 130,
        child: Center(child: CircularProgressIndicator(color: Colors.orange)),
      );
    }

    if (_authors.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.purple.withValues(alpha: 0.22),
                      Colors.deepPurple.withValues(alpha: 0.1),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: Colors.purple.withValues(alpha: 0.25),
                  ),
                ),
                child: const Icon(Icons.people_alt_rounded,
                    color: Color(0xFFA855F7), size: 16),
              ),
              const SizedBox(width: 9),
              Text(
                l10n?.popularAuthors ?? 'Popular Authors',
                style: GoogleFonts.outfit(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Horizontal author list
        SizedBox(
          height: 130,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _authors.length,
            itemBuilder: (context, index) {
              final data = _authors[index].data() as Map<String, dynamic>;
              final userId = _authors[index].id;
              final name = data['name'] ?? l10n?.anonymousUser ?? 'Anonymous';
              final photoUrl = data['profilePic'] as String?;
              final followerCount = data['followerCount'] ?? 0;
              final isVerified = data['isVerified'] ?? false;

              return Padding(
                padding: const EdgeInsets.only(right: 16),
                child: GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PublicProfileScreen(userId: userId),
                    ),
                  ),
                  child: SizedBox(
                    width: 85,
                    child: Column(
                      children: [
                        // Avatar with gradient ring
                        Container(
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [
                                Colors.orange.shade400,
                                Colors.pink.shade400,
                                Colors.purple.shade400,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isDark
                                  ? const Color(0xFF1A1A1A)
                                  : Colors.white,
                            ),
                            child: CircleAvatar(
                              radius: 30,
                              backgroundColor: isDark
                                  ? const Color(0xFF2A2A3A)
                                  : Colors.grey.shade200,
                              backgroundImage: photoUrl != null &&
                                      photoUrl.isNotEmpty
                                  ? CachedNetworkImageProvider(photoUrl)
                                  : null,
                              child: photoUrl == null || photoUrl.isEmpty
                                  ? Text(
                                      name.isNotEmpty
                                          ? name[0].toUpperCase()
                                          : '?',
                                      style: GoogleFonts.outfit(
                                        fontSize: 22,
                                        fontWeight: FontWeight.w700,
                                        color: isDark
                                            ? Colors.white54
                                            : Colors.grey,
                                      ),
                                    )
                                  : null,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Name + verified
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(
                                name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                  color:
                                      isDark ? Colors.white : Colors.black87,
                                ),
                              ),
                            ),
                            if (isVerified) ...[
                              const SizedBox(width: 2),
                              Icon(Icons.verified,
                                  size: 12, color: Colors.blue.shade400),
                            ],
                          ],
                        ),

                        // Follower count
                        Text(
                          '${_formatCount(followerCount)} ${l10n?.followers ?? "followers"}',
                          style: GoogleFonts.outfit(
                            fontSize: 10,
                            color: Colors.grey,
                          ),
                          maxLines: 1,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  String _formatCount(int n) {
    if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return n.toString();
  }
}
