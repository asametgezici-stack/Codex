import 'dart:async';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../providers/home_provider.dart';
import '../../../../providers/locale_provider.dart';
import '../../../../services/discussion_service.dart';
import '../../../../widgets/discussion/web_create_discussion_dialog.dart';
import '../../../discover_feed_screen.dart';
import '../../discussion/web_discussion_detail_screen.dart';
import '../../profile/web_public_profile_screen.dart';
import '../../../../utils/web_url_helper.dart';

/// 1. Cody's Discover Feed Card for Desktop Sidebar
class WebCodysCard extends StatefulWidget {
  const WebCodysCard({super.key});

  @override
  State<WebCodysCard> createState() => _WebCodysCardState();
}

class _WebCodysCardState extends State<WebCodysCard> {
  bool _isHovered = false;

  void _openCodysFeed(BuildContext context) {
    WebUrlHelper.setUrl('/codys');
    WebUrlHelper.setTitle("Cody's - Codex");
    Navigator.push(
      context,
      MaterialPageRoute(builder: (c) => const DiscoverFeedScreen()),
    ).then((_) {
      WebUrlHelper.setUrl('/');
      WebUrlHelper.setTitle('Codex');
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _openCodysFeed(context),
        child: Container(
          margin: const EdgeInsets.only(bottom: 24),
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF833AB4),
                Color(0xFFFD1D1D),
                Color(0xFFFCB045),
              ],
            ),
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFD1D1D).withValues(alpha: _isHovered ? 0.35 : 0.2),
                blurRadius: _isHovered ? 20 : 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Faint background play icon
              Positioned(
                right: -15,
                bottom: -15,
                child: Icon(
                  Icons.play_circle_fill_rounded,
                  size: 110,
                  color: Colors.white.withValues(alpha: 0.12),
                ),
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.25),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white.withValues(alpha: 0.5), width: 1.5),
                        ),
                        child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 22),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.25),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                "🎬 CODY'S",
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(l10n.kaydirarakHikayeKesfet, style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(l10n.hikayelerinEnCarpiciAlintilarini, style: GoogleFonts.outfit(
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: 12.5,
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Tags
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      _buildTagChip(l10n.tagTrailers),
                      _buildTagChip(l10n.tagAudio),
                      _buildTagChip(l10n.tagNewDiscoveries),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Action Button
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.15),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.play_circle_fill, color: Color(0xFFFD1D1D), size: 18),
                        const SizedBox(width: 8),
                        Text(
                          l10n.startCodysFeed,
                          style: GoogleFonts.outfit(
                            color: const Color(0xFF1E1035),
                            fontWeight: FontWeight.w800,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTagChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
      ),
      child: Text(
        text,
        style: GoogleFonts.outfit(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// Backward compatibility alias
typedef WebCodyAiCard = WebCodysCard;

/// 2. Top Writers Card for Desktop Sidebar
class WebTopWritersCard extends ConsumerWidget {
  const WebTopWritersCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final writersAsync = ref.watch(writersOfTheDayProvider);

    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF161622) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.06),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Colors.orange, Colors.deepOrange]),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.edit_rounded, color: Colors.white, size: 16),
              ),
              const SizedBox(width: 10),
              Text(l10n.writersOfTheDay, style: GoogleFonts.outfit(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              const Spacer(),
              Icon(Icons.bolt, color: Colors.orange.shade400, size: 18),
            ],
          ),
          const SizedBox(height: 14),

          writersAsync.when(
            data: (snapshot) {
              final docs = snapshot.docs;
              if (docs.isEmpty) {
                  final l10n = AppLocalizations.of(context)!;
                return Text(l10n.yazarBulunamadi, style: GoogleFonts.outfit(color: Colors.grey, fontSize: 12),
                );
              }

              final topWriters = docs.where((doc) {
                final d = doc.data() as Map<String, dynamic>? ?? {};
                if (d['isDeleted'] == true || d['deleted'] == true || d['status'] == 'deleted') return false;
                // User_xxx isimli bozuk profilleri filtrele
                final name = (d['name'] as String?)?.trim() ?? '';
                if (name.isEmpty ||
                    name.startsWith('User_') ||
                    name.startsWith('user_') ||
                    name.toLowerCase() == 'user' ||
                    name == 'Okur') return false;
                return true;
              }).take(5).toList();

              return Column(
                children: topWriters.map((doc) {
                  final writer = doc.data() as Map<String, dynamic>? ?? {};
                  final userId = doc.id;
                  final rawName = writer['name']?.toString().trim() ?? '';
                  final rawDisplayName = writer['displayName']?.toString().trim() ?? '';
                  final rawUsername = writer['username']?.toString().trim() ?? '';
                  final String name = (rawName.isNotEmpty && rawName.toLowerCase() != 'user' && rawName.toLowerCase() != 'users')
                      ? rawName
                      : (rawDisplayName.isNotEmpty && rawDisplayName.toLowerCase() != 'user' && rawDisplayName.toLowerCase() != 'users')
                          ? rawDisplayName
                          : (rawUsername.isNotEmpty && rawUsername != '@new_user')
                              ? rawUsername.replaceAll('@', '')
                              : l10n.author;
                  final profilePic = (writer['profilePic'] ??
                          writer['photoURL'] ??
                          writer['photoUrl'] ??
                          writer['profileImageUrl'] ??
                          writer['avatarUrl'] ??
                          writer['avatar'] ??
                          '')
                      .toString();
                  final isVerified = writer['isVerified'] == true || writer['verified'] == true;

                  return MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: InkWell(
                      onTap: () {
                        if (userId.isNotEmpty) {
                          WebUrlHelper.setUrl('/user?id=$userId');
                          WebUrlHelper.setTitle('$name - Profil - Codex');
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (c) => WebPublicProfileScreen(userId: userId),
                            ),
                          );
                        }
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 18,
                              backgroundColor: Colors.orange.shade700,
                              backgroundImage: profilePic.isNotEmpty ? NetworkImage(profilePic) : null,
                              child: profilePic.isEmpty
                                  ? Text(
                                      name.isNotEmpty ? name[0].toUpperCase() : '?',
                                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                    )
                                  : null,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Flexible(
                                        child: Text(
                                          name,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.outfit(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: isDark ? Colors.white : Colors.black87,
                                          ),
                                        ),
                                      ),
                                      if (isVerified) ...[
                                        const SizedBox(width: 4),
                                        const Icon(Icons.verified, size: 13, color: Colors.blueAccent),
                                      ],
                                    ],
                                  ),
                                  Text(l10n.codexYazari, style: GoogleFonts.outfit(
                                      fontSize: 11,
                                      color: isDark ? Colors.white54 : Colors.black45,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.orange.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(l10n.incele, style: GoogleFonts.outfit(
                                  color: Colors.orange,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              );
            },
            loading: () => const Center(
              child: Padding(
                padding: EdgeInsets.all(12),
                child: CircularProgressIndicator(color: Colors.orange, strokeWidth: 2),
              ),
            ),
            error: (_, __) => const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}

/// 3. Community Pulse Card for Desktop Sidebar (Top 5 Most Viewed Discussions, Language Filtered, Hourly Refresh)
class WebCommunityPulseCard extends ConsumerStatefulWidget {
  const WebCommunityPulseCard({super.key});

  @override
  ConsumerState<WebCommunityPulseCard> createState() => _WebCommunityPulseCardState();
}

class _WebCommunityPulseCardState extends ConsumerState<WebCommunityPulseCard> {
  Timer? _hourlyRefreshTimer;
  Future<List<DocumentSnapshot>>? _discussionsFuture;
  String? _loadedLanguage;
  bool _isRefreshing = false;

  @override
  void initState() {
    super.initState();
    // Hourly auto-refresh
    _hourlyRefreshTimer = Timer.periodic(const Duration(hours: 1), (_) {
      if (mounted) {
        _refreshData();
      }
    });
  }

  @override
  void dispose() {
    _hourlyRefreshTimer?.cancel();
    super.dispose();
  }

  void _refreshData() {
    if (!mounted) return;
    setState(() {
      _isRefreshing = true;
      if (_loadedLanguage != null) {
        _discussionsFuture = DiscussionService.getTrendingDiscussionsByLanguage(_loadedLanguage!, limit: 5);
      }
    });
  }

  void _openCreatePostDialog() {
    WebCreateDiscussionDialog.show(context).then((created) {
      if (created == true && mounted) _refreshData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeLocale = ref.watch(localeProvider) ?? Localizations.localeOf(context);
    final currentLang = activeLocale.languageCode.toLowerCase();

    if (_loadedLanguage != currentLang || _discussionsFuture == null) {
      _loadedLanguage = currentLang;
      _discussionsFuture = DiscussionService.getTrendingDiscussionsByLanguage(currentLang, limit: 5);
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF161622) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.06),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Colors.blue, Colors.indigo]),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.local_fire_department_rounded, color: Colors.white, size: 16),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        l10n.toplulukGundemi,
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.orange.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        currentLang.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.refresh_rounded, size: 18),
                tooltip: l10n.localeName == 'tr' ? "Yenile" : "Refresh",
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                onPressed: _refreshData,
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Main 5 Discussions FutureBuilder
          FutureBuilder<List<DocumentSnapshot>>(
            future: _discussionsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting && !_isRefreshing) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(
                    child: CircularProgressIndicator(color: Colors.orange, strokeWidth: 2),
                  ),
                );
              }

              final docs = snapshot.data ?? [];

              if (docs.isEmpty) {
                return Container(
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                  child: Column(
                    children: [
                      Icon(Icons.forum_outlined, size: 36, color: Colors.grey.withValues(alpha: 0.5)),
                      const SizedBox(height: 8),
                      Text(
                        l10n.henuzTartismaBulunmuyor,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.outfit(color: Colors.grey, fontSize: 12),
                      ),
                      const SizedBox(height: 10),
                      OutlinedButton.icon(
                        onPressed: _openCreatePostDialog,
                        icon: const Icon(Icons.add, size: 14),
                        label: Text(
                          l10n.newDiscussion,
                          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.orange,
                          side: BorderSide(color: Colors.orange.withValues(alpha: 0.5)),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ],
                  ),
                );
              }

              return Column(
                children: docs.asMap().entries.map((entry) {
                  final int rank = entry.key + 1;
                  final doc = entry.value;
                  final data = doc.data() as Map<String, dynamic>;

                  final title = data['title'] ?? data['content'] ?? l10n.untitled;
                  final author = data['authorName'] ?? data['userName'] ?? l10n.user;
                  final commentCount = data['commentCount'] ?? data['commentsCount'] ?? 0;
                  final int views = (data['views'] ?? data['viewsCount'] ?? 0) as int;
                  final String viewsFormatted = views > 1000 ? "${(views / 1000).toStringAsFixed(1)}K" : "$views";

                  Color rankColor;
                  if (rank == 1) {
                    rankColor = const Color(0xFFFFD700); // Gold
                  } else if (rank == 2) {
                    rankColor = const Color(0xFFC0C0C0); // Silver
                  } else if (rank == 3) {
                    rankColor = const Color(0xFFCD7F32); // Bronze
                  } else {
                    rankColor = Colors.grey.shade400;
                  }

                  return MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: InkWell(
                      onTap: () {
                        WebUrlHelper.setUrl('/discussions?id=${doc.id}');
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (c) => WebDiscussionDetailScreen(postId: doc.id),
                          ),
                        ).then((_) {
                          WebUrlHelper.replaceUrl('/');
                          WebUrlHelper.setTitle('Codex');
                        });
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: isDark ? Colors.white.withValues(alpha: 0.03) : Colors.black.withValues(alpha: 0.02),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: rank <= 3
                                ? rankColor.withValues(alpha: 0.25)
                                : Colors.transparent,
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Rank Number Badge
                            Container(
                              width: 22,
                              height: 22,
                              margin: const EdgeInsets.only(right: 10, top: 2),
                              decoration: BoxDecoration(
                                color: rankColor.withValues(alpha: 0.15),
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                "$rank",
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w900,
                                  color: rankColor,
                                ),
                              ),
                            ),
                            // Content
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    title,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.outfit(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: isDark ? Colors.white : Colors.black87,
                                      height: 1.25,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "@$author",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: GoogleFonts.outfit(
                                          fontSize: 11,
                                          color: Colors.orange,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          // Views Counter
                                          Icon(Icons.remove_red_eye_outlined,
                                              size: 12,
                                              color: isDark ? Colors.white54 : Colors.black45),
                                          const SizedBox(width: 3),
                                          Text(
                                            viewsFormatted,
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: isDark ? Colors.white54 : Colors.black45,
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          // Comments Counter
                                          Icon(Icons.chat_bubble_outline,
                                              size: 11,
                                              color: isDark ? Colors.white54 : Colors.black45),
                                          const SizedBox(width: 3),
                                          Text(
                                            "$commentCount",
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: isDark ? Colors.white54 : Colors.black45,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}
