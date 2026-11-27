import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../models/story_teaser.dart';
import 'teaser_detail_screen.dart';

class SavedTeasersScreen extends StatefulWidget {
  const SavedTeasersScreen({super.key});

  @override
  State<SavedTeasersScreen> createState() => _SavedTeasersScreenState();
}

class _SavedTeasersScreenState extends State<SavedTeasersScreen> {
  final ScrollController _scrollController = ScrollController();
  List<StoryTeaser> _teasers = [];
  bool _isLoading = true;
  bool _hasMore = true;
  DocumentSnapshot? _lastDoc;
  final String _currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

  void initState() {
    super.initState();
    _fetchSavedTeasers();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _fetchSavedTeasers(isInitial: false);
    }
  }

  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _fetchSavedTeasers({bool isInitial = true}) async {
    if (_currentUserId.isEmpty) return;
    if (!isInitial && !_hasMore) return;

    Query q = FirebaseFirestore.instance
        .collection('users')
        .doc(_currentUserId)
        .collection('saved_teasers')
        .orderBy('savedAt', descending: true)
        .limit(10);

    if (_lastDoc != null && !isInitial) {
      q = q.startAfterDocument(_lastDoc!);
    }

    try {
      final snapshot = await q.get();
      if (snapshot.docs.isNotEmpty) {
        _lastDoc = snapshot.docs.last;
      }
      if (snapshot.docs.length < 10) {
        _hasMore = false;
      }

      final newTeasers =
          snapshot.docs.map((doc) => StoryTeaser.fromFirestore(doc)).toList();

      if (mounted) {
        setState(() {
          if (isInitial) {
            _teasers = newTeasers;
          } else {
            _teasers.addAll(newTeasers);
          }
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint("Error fetching saved teasers: $e");
      if (isInitial && mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(child: CircularProgressIndicator(color: Colors.white)),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          l10n.saved,
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 24,
            shadows: [
              Shadow(
                color: Colors.black.withValues(alpha: 0.5),
                blurRadius: 10,
              )
            ],
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: _teasers.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.bookmark_border, color: Colors.white54, size: 64),
                  const SizedBox(height: 16),
                  Text(
                    l10n.noSavedTeasers,
                    style:
                        GoogleFonts.outfit(color: Colors.white70, fontSize: 16),
                  ),
                ],
              ),
            )
          : GridView.builder(
              controller: _scrollController,
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + kToolbarHeight + 16,
                left: 12,
                right: 12,
                bottom: 24,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.65, // Similar ratio to 9:16
              ),
              itemCount: _teasers.length,
              itemBuilder: (context, index) {
                return _buildGridItem(
                    context, _teasers[index], _teasers, index, l10n);
              },
            ),
    );
  }

  Widget _buildGridItem(BuildContext context, StoryTeaser teaser,
      List<StoryTeaser> allTeasers, int index, AppLocalizations l10n) {
    final l10n = AppLocalizations.of(context)!;
    Color hexToColor(String hexString) {
      if (hexString.isEmpty) return Colors.black;
      final buffer = StringBuffer();
      if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
      buffer.write(hexString.replaceFirst('#', ''));
      return Color(int.parse(buffer.toString(), radix: 16));
    }

    final colors = teaser.gradientColors.map((c) => hexToColor(c)).toList();
    if (colors.length < 2) {
      colors.add(colors.isEmpty ? Colors.grey : colors.first);
    }

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (c) => TeaserDetailScreen(
              initialTeasers: allTeasers,
              initialIndex: index,
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Background Layer
              if (teaser.backgroundImageUrl != null &&
                  teaser.backgroundImageUrl!.isNotEmpty)
                Image.network(teaser.backgroundImageUrl!, fit: BoxFit.cover)
              else
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: colors,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),

              // Dimming Overlay
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withValues(alpha: 0.1),
                      Colors.black.withValues(alpha: 0.4),
                      Colors.black.withValues(alpha: 0.7),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),

              // Thumbnail Indicator
              const Positioned(
                top: 4,
                right: 4,
                child: Icon(
                  Icons.play_arrow_rounded,
                  color: Colors.white70,
                  size: 16,
                ),
              ),

              // Content snippet
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: Text(
                    teaser.teaserText,
                    textAlign: TextAlign.center,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.merriweather(
                      color: Colors.white,
                      fontSize: 8,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ),

              // Author info at bottom
              Positioned(
                bottom: 4,
                left: 4,
                right: 4,
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 6,
                      backgroundColor: Colors.white24,
                      backgroundImage: teaser.authorPic != null
                          ? NetworkImage(teaser.authorPic!)
                          : null,
                      child: teaser.authorPic == null
                          ? const Icon(Icons.person,
                              size: 8, color: Colors.white)
                          : null,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        teaser.authorName ?? l10n.unknown,
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
