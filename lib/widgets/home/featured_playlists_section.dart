import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/collection_service.dart';
import '../../screens/playlist_detail_screen.dart';
import '../../theme/mobile_folio_theme.dart';

/// Full-width Editor's Picks showing curated playlists from
/// `featured_playlists` (with reading_lists fallback).
/// Displays one playlist at a time in a cinematic PageView with auto-scroll.
class FeaturedPlaylistsSection extends StatefulWidget {
  const FeaturedPlaylistsSection({super.key});

  @override
  State<FeaturedPlaylistsSection> createState() =>
      _FeaturedPlaylistsSectionState();
}

class _FeaturedPlaylistsSectionState extends State<FeaturedPlaylistsSection> {
  static const Duration _configTtl = Duration(minutes: 15);
  static bool? _cachedShowEditorPicks;
  static DateTime? _cachedShowAt;
  static Future<bool>? _showConfigInFlight;

  late final PageController _pageController;
  late final Future<bool> _showEditorPicksFuture;
  Stream<List<FeaturedPlaylist>>? _playlistsStream;
  int _currentPage = 0;
  int _itemCount = 0;

  static Future<bool> _loadShowEditorPicks() {
    final now = DateTime.now();
    if (_cachedShowEditorPicks != null &&
        _cachedShowAt != null &&
        now.difference(_cachedShowAt!) < _configTtl) {
      return Future.value(_cachedShowEditorPicks!);
    }
    if (_showConfigInFlight != null) return _showConfigInFlight!;

    final future = () async {
      try {
        final doc = await FirebaseFirestore.instance
            .collection('app_config')
            .doc('home')
            .get();
        final show = doc.data()?['showEditorPicks'] == true;
        _cachedShowEditorPicks = show;
        _cachedShowAt = DateTime.now();
        return show;
      } catch (_) {
        return _cachedShowEditorPicks ?? false;
      } finally {
        _showConfigInFlight = null;
      }
    }();

    _showConfigInFlight = future;
    return future;
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 1.0);
    _showEditorPicksFuture = _loadShowEditorPicks();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    Future.delayed(const Duration(seconds: 6), () {
      if (!mounted) return;
      if (_itemCount > 1 && _pageController.hasClients) {
        final next = (_currentPage + 1) % _itemCount;
        _pageController.animateToPage(
          next,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOut,
        );
      }
      _startAutoScroll();
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final loc = AppLocalizations.of(context)!;

    return FutureBuilder<bool>(
      future: _showEditorPicksFuture,
      builder: (context, configSnap) {
        if (configSnap.data != true) {
          return const SizedBox.shrink();
        }

        _playlistsStream ??=
            CollectionService().streamFeaturedWithFallback(limit: 10);

        return StreamBuilder<List<FeaturedPlaylist>>(
          stream: _playlistsStream,
          builder: (context, snapshot) {
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const SizedBox.shrink();
            }
        final playlists = snapshot.data!;
        _itemCount = playlists.length;

        final t = context.folio;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: t.signalCoral.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: t.signalCoral.withValues(alpha: 0.3),
                        width: FolioMetrics.hairline,
                      ),
                    ),
                    child: Icon(Icons.auto_awesome_rounded,
                        size: 18, color: t.signalCoral),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      loc.editorPicksSectionTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FolioTypography.display(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: t.inkPrimary,
                      ),
                    ),
                  ),
                  if (playlists.length > 1)
                    Text(
                      '${_currentPage + 1}/${playlists.length}',
                      style: FolioTypography.mono(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: t.inkMuted,
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Full-width cinematic card
            SizedBox(
              height: 200,
              child: PageView.builder(
                controller: _pageController,
                physics: const BouncingScrollPhysics(),
                itemCount: playlists.length,
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemBuilder: (context, index) {
                  return _PlaylistCard(
                    playlist: playlists[index],
                    isDark: isDark,
                  );
                },
              ),
            ),

            if (playlists.length > 1) ...[
              const SizedBox(height: 10),
              // Dot indicators
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  playlists.length.clamp(0, 10),
                  (i) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: i == _currentPage ? 20 : 6,
                    height: 4,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: i == _currentPage
                          ? t.signalCoral
                          : t.borderSubtle,
                    ),
                  ),
                ),
              ),
            ],
          ],
        );
      },
    );
  },
);
}
}

class _PlaylistCard extends StatelessWidget {
  final FeaturedPlaylist playlist;
  final bool isDark;

  const _PlaylistCard({
    required this.playlist,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => PlaylistDetailScreen(
            listId: playlist.id,
            listName: playlist.title,
            creatorName: playlist.curator,
          ),
        ),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.4 : 0.15),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Cover image
              if (playlist.coverUrl != null && playlist.coverUrl!.isNotEmpty)
                CachedNetworkImage(
                  imageUrl: playlist.coverUrl!,
                  fit: BoxFit.cover,
                  placeholder: (_, __) => Container(
                    color: isDark
                        ? const Color(0xFF2A2A3A)
                        : Colors.grey.shade200,
                  ),
                  errorWidget: (_, __, ___) =>
                      _gradientFallback(playlist.title),
                )
              else
                _gradientFallback(playlist.title),

              // Gradient overlay (left-to-right for text readability)
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      Colors.black.withValues(alpha: 0.85),
                      Colors.black.withValues(alpha: 0.4),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.5, 1.0],
                  ),
                ),
              ),

              // Badge
              Positioned(
                top: 16,
                right: 16,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: context.folio.signalCoral.withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.playlist_play_rounded,
                          color: Colors.white, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        AppLocalizations.of(context)!
                            .editorPicksStoryCount(playlist.storyIds.length),
                        style: FolioTypography.mono(
                          color: Colors.white,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Content — left aligned
              Positioned(
                left: 20,
                bottom: 20,
                right: 80,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Tags
                    if (playlist.tags.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: playlist.tags.take(3).map((tag) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.16),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                tag,
                                style: FolioTypography.mono(
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white70,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),

                    // Title
                    Text(
                      playlist.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: FolioTypography.display(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 6),

                    // Curator
                    Row(
                      children: [
                        const Icon(Icons.person_outline_rounded,
                            color: Colors.white54, size: 14),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            playlist.curator,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: FolioTypography.body(
                              color: Colors.white70,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Explore button
              Positioned(
                right: 20,
                bottom: 20,
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: context.folio.signalCoral,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color:
                            context.folio.signalCoral.withValues(alpha: 0.42),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.arrow_forward_rounded,
                      color: Colors.white, size: 22),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _gradientFallback(String title) {
    final hash = title.hashCode;
    final palettes = [
      [const Color(0xFF667eea), const Color(0xFF764ba2)],
      [const Color(0xFFf093fb), const Color(0xFFf5576c)],
      [const Color(0xFF4facfe), const Color(0xFF00f2fe)],
      [const Color(0xFF43e97b), const Color(0xFF38f9d7)],
      [const Color(0xFFfa709a), const Color(0xFFfee140)],
    ];
    final pair = palettes[hash.abs() % palettes.length];
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: pair,
        ),
      ),
    );
  }
}
