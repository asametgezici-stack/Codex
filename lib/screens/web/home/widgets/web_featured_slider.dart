import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../screens/story_detail_screen.dart';

class WebFeaturedSlider extends StatefulWidget {
  final List<DocumentSnapshot> stories;
  final String title;

  const WebFeaturedSlider({
    super.key,
    required this.stories,
    required this.title,
  });

  @override
  State<WebFeaturedSlider> createState() => _WebFeaturedSliderState();
}

class _WebFeaturedSliderState extends State<WebFeaturedSlider> {
  late PageController _pageController;
  double _currentPage = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.35); // Show partially on sides
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page!;
      });
    });
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_pageController.hasClients && widget.stories.isNotEmpty) {
        int nextPage = (_pageController.page!.round() + 1) % widget.stories.length;
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOutCubic,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.stories.isEmpty) return const SizedBox.shrink();

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final headerColor = isDark ? Colors.white : Colors.black87;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
          child: Text(
            widget.title,
            style: GoogleFonts.outfit(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: headerColor,
            ),
          ),
        ),
        SizedBox(
          height: 400,
          child: PageView.builder(
            controller: _pageController,
            itemCount: widget.stories.length,
            onPageChanged: (_) => _startTimer(),
            itemBuilder: (context, index) {
              final doc = widget.stories[index];
              final data = doc.data() as Map<String, dynamic>;
              
              // Animated scaling based on position
              double relativePosition = index - _currentPage;
              double scale = (1 - (relativePosition.abs() * 0.2)).clamp(0.8, 1.0);
              double opacity = (1 - (relativePosition.abs() * 0.3)).clamp(0.4, 1.0);

              return Transform.scale(
                scale: scale,
                child: Opacity(
                  opacity: opacity,
                  child: _FeaturedCard(
                    storyId: doc.id,
                    data: data,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _FeaturedCard extends StatefulWidget {
  final String storyId;
  final Map<String, dynamic> data;

  const _FeaturedCard({required this.storyId, required this.data});

  @override
  State<_FeaturedCard> createState() => _FeaturedCardState();
}

class _FeaturedCardState extends State<_FeaturedCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final title = widget.data['title'] ?? '';
    final author = widget.data['authorName'] ?? '';
    final rawCover = widget.data['coverUrl'] as String?;
    final coverUrl = (rawCover != null && rawCover.isNotEmpty && rawCover.startsWith('http'))
        ? rawCover
        : 'https://picsum.photos/600/400';
    final stats = widget.data['stats'] as Map<String, dynamic>? ?? {};
    final views = stats['views'] ?? 0;
    final likes = stats['likes'] ?? 0;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (c) => StoryDetailScreen(
                storyId: widget.storyId,
                storyTitle: title,
                imageUrl: coverUrl,
              ),
            ),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.25),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Background Image
                Image.network(
                  coverUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (c, e, s) => Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Colors.grey[850]!, Colors.grey[900]!],
                      ),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.image_not_supported_outlined, color: Colors.white.withValues(alpha: 0.2), size: 48),
                          const SizedBox(height: 8),
                          Text(l10n.gorselYuklenemedi, style: GoogleFonts.outfit(color: Colors.white.withValues(alpha: 0.2), fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // Gradient Overlay
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.4),
                        Colors.black.withValues(alpha: 0.85),
                      ],
                      stops: const [0.5, 0.7, 1.0],
                    ),
                  ),
                ),
                // Badges and Text
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Views/Likes Badges
                      Row(
                        children: [
                          _buildGlassBadge(Icons.remove_red_eye_rounded, _formatCount(views)),
                          const SizedBox(width: 8),
                          _buildGlassBadge(Icons.favorite_rounded, _formatCount(likes), color: Colors.pinkAccent),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        title,
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        author,
                        style: GoogleFonts.outfit(
                          color: Colors.white.withValues(alpha: 0.7),
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
                // "Read Now" Hover Button
                if (_isHovered)
                  Center(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        color: Colors.orange,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 32),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGlassBadge(IconData icon, String text, {Color color = Colors.white}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 12),
          const SizedBox(width: 4),
          Text(
            text,
            style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return count.toString();
  }
}
