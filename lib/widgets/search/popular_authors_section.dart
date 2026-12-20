import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../screens/public_profile_screen.dart';
import '../../theme/mobile_folio_theme.dart';
import '../common/codex_cached_image.dart';
import '../mobile/folio_bento.dart';

/// Horizontal carousel of popular authors rendered as Kinetic Folio Bento cards.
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
    final bool isSignedIn = FirebaseAuth.instance.currentUser != null;
    final String col = isSignedIn ? 'users' : 'user_stats';
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection(col)
          .orderBy('followerCount', descending: true)
          .limit(15)
          .get();

      final authors = snapshot.docs.where((doc) {
        final data = doc.data();
        final followerCount = (data['followerCount'] as num?)?.toInt() ?? 0;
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
      try {
        final snapshot = await FirebaseFirestore.instance
            .collection('user_stats')
            .limit(20)
            .get();

        final sorted = snapshot.docs.toList()
          ..sort((a, b) {
            final fa = (a.data()['followerCount'] as num?)?.toInt() ?? 0;
            final fb = (b.data()['followerCount'] as num?)?.toInt() ?? 0;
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
    final t = context.folio;
    final l10n = AppLocalizations.of(context);

    if (_isLoading) {
      return SizedBox(
        height: 136,
        child: Center(child: CircularProgressIndicator(color: t.signalCoral)),
      );
    }

    if (_authors.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FolioSectionHeader(
          title: l10n?.popularAuthors ?? 'Popular Authors',
          accentColor: t.signalCoral,
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 142,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _authors.length,
            itemBuilder: (context, index) {
              final data = _authors[index].data() as Map<String, dynamic>;
              final userId = _authors[index].id;
              final name =
                  (data['name'] ?? l10n?.anonymousUser ?? 'Anonymous').toString();
              final photoUrl = data['profilePic'] as String?;
              final int followerCount = (data['followerCount'] as num?)?.toInt() ?? 0;
              final bool isVerified = data['isVerified'] ?? false;

              return Container(
                width: 112,
                margin: const EdgeInsets.only(right: 10),
                child: FolioBentoCard(
                  borderRadius: FolioMetrics.midRadius,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 11,
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PublicProfileScreen(userId: userId),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: index == 0 ? t.signalCoral : t.petrolTeal,
                            width: 1.8,
                          ),
                        ),
                        child: CircleAvatar(
                          radius: 26,
                          backgroundColor: t.surfaceElevated,
                          backgroundImage: CodexCachedImage.safeProvider(photoUrl),
                          child: CodexCachedImage.safeProvider(photoUrl) == null
                              ? Text(
                                  name.isNotEmpty ? name[0].toUpperCase() : '?',
                                  style: FolioTypography.display(
                                    color: t.inkSecondary,
                                    fontSize: 18,
                                  ),
                                )
                              : null,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: FolioTypography.display(
                                color: t.inkPrimary,
                                fontSize: 12.5,
                                letterSpacing: -0.2,
                              ),
                            ),
                          ),
                          if (isVerified) ...[
                            const SizedBox(width: 3),
                            Icon(
                              Icons.verified_rounded,
                              size: 12,
                              color: t.signalCoral,
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${_formatCount(followerCount)} ${l10n?.followers ?? "followers"}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.mono(
                          color: t.inkMuted,
                          fontSize: 9.5,
                        ),
                      ),
                    ],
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
