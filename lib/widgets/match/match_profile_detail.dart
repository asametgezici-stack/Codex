import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class MatchProfileDetail extends StatelessWidget {
  final Map<String, dynamic> user;

  const MatchProfileDetail({super.key, required this.user});

  String _calculateAge(dynamic birthDate) {
    if (birthDate == null) return "";
    try {
      DateTime birth = birthDate is DateTime ? birthDate : DateTime.parse(birthDate.toString());
      final now = DateTime.now();
      int age = now.year - birth.year;
      if (now.month < birth.month || (now.month == birth.month && now.day < birth.day)) age--;
      return age.toString();
    } catch (e) {
      return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final calculatedAge = _calculateAge(user['birthDate']);
    final age = calculatedAge.isNotEmpty
        ? calculatedAge
        : (user['age']?.toString() ?? '');
    final photos = (user['matchProfile']?['photos'] as List?) ?? [];
    final matchProfile = user['matchProfile'] as Map<String, dynamic>?;

    return Scaffold(
      backgroundColor: const Color(0xFF0F0F23),
      body: GestureDetector(
        onVerticalDragEnd: (details) {
          if (details.primaryVelocity! > 500) {
            Navigator.pop(context);
          }
        },
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // 1. Animated Header with Image Gallery
            SliverAppBar(
              expandedHeight: 500,
              pinned: true,
              stretch: true,
              backgroundColor: const Color(0xFF0F0F23),
              leadingWidth: 70,
              leading: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.black38,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.close_rounded,
                          size: 24, color: Colors.white),
                    ),
                  ),
                ),
              ),
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [StretchMode.zoomBackground],
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Main Image View (Could be a PageView for the gallery)
                  if (photos.isNotEmpty)
                    PageView.builder(
                      itemCount: photos.length,
                      itemBuilder: (context, index) => CachedNetworkImage(
                        imageUrl: photos[index].toString(),
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(color: Colors.white10),
                        errorWidget: (context, url, error) => Container(
                          color: Colors.white10,
                          child: const Icon(Icons.person_off_rounded, color: Colors.white24, size: 50),
                        ),
                      ),
                    )
                  else
                    CachedNetworkImage(
                      imageUrl: user['profilePic']?.toString() ?? "",
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(color: Colors.white10),
                      errorWidget: (context, url, error) => Container(
                        color: Colors.white10,
                        child: const Icon(Icons.person_off_rounded, color: Colors.white24, size: 50),
                      ),
                    ),
                  
                  // Bottom Fade
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [Color(0xFF0F0F23), Colors.transparent],
                        stops: [0.0, 0.3],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 2. Info Sections
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name & Age
                  Row(
                    children: [
                      Text(
                        user['name'] ?? l10n.user,
                        style: GoogleFonts.outfit(
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      if (age.isNotEmpty) ...[
                        const SizedBox(width: 12),
                        Text(
                          age,
                          style: GoogleFonts.outfit(
                            fontSize: 32,
                            fontWeight: FontWeight.w300,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ],
                  ),
                  
                  const SizedBox(height: 8),
                  
                  // Location
                  if (user['distance'] != null)
                    Row(
                      children: [
                        const Icon(Icons.location_on_rounded, color: Colors.pinkAccent, size: 18),
                        const SizedBox(width: 4),
                        Text(
                          user['distance'].toString(),
                          style: GoogleFonts.outfit(color: Colors.white60, fontSize: 16),
                        ),
                      ],
                    ),

                  const SizedBox(height: 32),

                  // About Section
                  if (matchProfile?['bio'] != null) ...[
                    Text(l10n.aboutMe, style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                    const SizedBox(height: 12),
                    Text(
                      matchProfile!['bio'],
                      style: GoogleFonts.outfit(fontSize: 16, color: Colors.white70, height: 1.6),
                    ),
                    const SizedBox(height: 32),
                  ],

                  // Stats Row (Glass Cards)
                  Row(
                    children: [
                      if (matchProfile?['readCount'] != null)
                        _buildStatCard(
                          context,
                          l10n.booksReadCount,
                          matchProfile!['readCount'].toString(),
                          Icons.menu_book_rounded,
                          const Color(0xFF6C63FF),
                        ),
                      const SizedBox(width: 16),
                      if (matchProfile?['favoriteBook'] != null)
                        _buildStatCard(
                          context,
                          l10n.favoriteBook,
                          matchProfile!['favoriteBook'],
                          Icons.favorite_rounded,
                          Colors.pinkAccent,
                        ),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // Top 10 Books
                  if (matchProfile?['topBooks'] != null && (matchProfile!['topBooks'] as List).isNotEmpty) ...[
                    Text(l10n.top10Books, style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                    const SizedBox(height: 16),
                    ... (matchProfile['topBooks'] as List).asMap().entries.map((entry) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        children: [
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.1),
                            ),
                            alignment: Alignment.center,
                            child: Text("${entry.key + 1}", style: GoogleFonts.outfit(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              entry.value.toString(),
                              style: GoogleFonts.outfit(color: Colors.white.withOpacity(0.9), fontSize: 16),
                            ),
                          ),
                        ],
                      ),
                    )),
                    const SizedBox(height: 32),
                  ],

                  // Genres Wrap
                  if (matchProfile?['genres'] != null) ...[
                    Text(l10n.favGenresMax5, style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: (matchProfile!['genres'] as List).map((genre) => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white10),
                        ),
                        child: Text(genre.toString(), style: GoogleFonts.outfit(color: Colors.white, fontSize: 14)),
                      )).toList(),
                    ),
                  ],

                  const SizedBox(height: 100), // Bottom padding
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

  Widget _buildStatCard(BuildContext context, String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 12),
            Text(label, style: GoogleFonts.outfit(color: Colors.white54, fontSize: 12)),
            const SizedBox(height: 4),
            Text(
              value,
              style: GoogleFonts.outfit(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
