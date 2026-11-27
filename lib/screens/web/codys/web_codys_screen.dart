import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../models/story_teaser.dart';
import '../../../utils/web_url_helper.dart';
import '../story_detail/web_story_detail_screen.dart';
import '../profile/web_public_profile_screen.dart';
import '../../../widgets/auth/login_dialog.dart';
import '../../create_teaser_screen.dart';

class WebCodysScreen extends ConsumerStatefulWidget {
  const WebCodysScreen({super.key});

  @override
  ConsumerState<WebCodysScreen> createState() => _WebCodysScreenState();
}

class _WebCodysScreenState extends ConsumerState<WebCodysScreen> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  final FocusNode _focusNode = FocusNode();
  late PageController _pageController;
  List<StoryTeaser> _teasers = [];
  int _currentIndex = 0;
  bool _isLoading = true;
  bool _hasMore = true;
  DocumentSnapshot? _lastDoc;
  bool _isCommentsOpen = false;
  bool _isWheelScrolling = false;

  // Liked & saved tracking
  final Set<String> _likedTeaserIds = {};
  final Set<String> _savedTeaserIds = {};
  final Map<String, int> _likesCountMap = {};

  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

  @override
  void initState() {
    super.initState();
    // viewportFraction 0.52 ensures the center card is focused and the top and bottom cards show ~50% peek
    _pageController = PageController(viewportFraction: 0.52, initialPage: 0);
    WebUrlHelper.setTitle("Cody's - Codex");
    _fetchTeasers(isInitial: true);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _fetchTeasers({bool isInitial = true}) async {
    if (!isInitial && !_hasMore) return;

    Query q = FirebaseFirestore.instance
        .collection('story_teasers')
        .orderBy('createdAt', descending: true)
        .limit(12);

    if (_lastDoc != null && !isInitial) {
      q = q.startAfterDocument(_lastDoc!);
    }

    try {
      final snapshot = await q.get();
      if (snapshot.docs.isNotEmpty) {
        _lastDoc = snapshot.docs.last;
      }
      if (snapshot.docs.length < 12) {
        _hasMore = false;
      }

      final newTeasers = snapshot.docs.map((doc) => StoryTeaser.fromFirestore(doc)).toList();

      if (isInitial && newTeasers.isEmpty) {
        _teasers = _getDummyTeasers();
        _hasMore = false;
      } else {
        if (isInitial) {
          _teasers = newTeasers;
        } else {
          _teasers.addAll(newTeasers);
        }
      }

      // Preload likes count
      for (var t in _teasers) {
        _likesCountMap[t.id] = t.likesCount;
        if (currentUserId.isNotEmpty) {
          _checkInteraction(t.id);
        }
      }

      if (mounted) {
        setState(() => _isLoading = false);
      }
    } catch (e) {
      debugPrint("Error fetching codys teasers: $e");
      if (isInitial && mounted) {
        setState(() {
          _teasers = _getDummyTeasers();
          _isLoading = false;
          _hasMore = false;
        });
      }
    }
  }

  Future<void> _checkInteraction(String teaserId) async {
    if (currentUserId.isEmpty) return;
    try {
      final likeDoc = await FirebaseFirestore.instance
          .collection('story_teasers')
          .doc(teaserId)
          .collection('likes')
          .doc(currentUserId)
          .get();
      if (mounted && likeDoc.exists) {
        setState(() => _likedTeaserIds.add(teaserId));
      }

      final saveDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .collection('saved_teasers')
          .doc(teaserId)
          .get();
      if (mounted && saveDoc.exists) {
        setState(() => _savedTeaserIds.add(teaserId));
      }
    } catch (_) {}
  }

  void _nextTeaser() {
    if (_currentIndex < _teasers.length - 1) {
      _pageController.animateToPage(
        _currentIndex + 1,
        duration: const Duration(milliseconds: 380),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _previousTeaser() {
    if (_currentIndex > 0) {
      _pageController.animateToPage(
        _currentIndex - 1,
        duration: const Duration(milliseconds: 380),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _onPointerScroll(PointerScrollEvent event) {
    if (_isWheelScrolling) return;
    if (event.scrollDelta.dy > 18) {
      _isWheelScrolling = true;
      _nextTeaser();
      Future.delayed(const Duration(milliseconds: 400), () {
        _isWheelScrolling = false;
      });
    } else if (event.scrollDelta.dy < -18) {
      _isWheelScrolling = true;
      _previousTeaser();
      Future.delayed(const Duration(milliseconds: 400), () {
        _isWheelScrolling = false;
      });
    }
  }

  void _handleKeyEvent(KeyEvent event) {
    if (event is KeyDownEvent) {
      if (event.logicalKey == LogicalKeyboardKey.arrowDown ||
          event.logicalKey == LogicalKeyboardKey.keyS ||
          event.logicalKey == LogicalKeyboardKey.space) {
        _nextTeaser();
      } else if (event.logicalKey == LogicalKeyboardKey.arrowUp ||
          event.logicalKey == LogicalKeyboardKey.keyW) {
        _previousTeaser();
      } else if (event.logicalKey == LogicalKeyboardKey.escape) {
        if (_isCommentsOpen) {
          setState(() => _isCommentsOpen = false);
        } else {
          Navigator.maybePop(context);
        }
      }
    }
  }

  Future<void> _toggleLike(StoryTeaser teaser) async {
    if (currentUserId.isEmpty) {
      LoginDialog.show(context);
      return;
    }

    final isLiked = _likedTeaserIds.contains(teaser.id);
    final currentLikes = _likesCountMap[teaser.id] ?? teaser.likesCount;

    setState(() {
      if (isLiked) {
        _likedTeaserIds.remove(teaser.id);
        _likesCountMap[teaser.id] = math.max(0, currentLikes - 1);
      } else {
        _likedTeaserIds.add(teaser.id);
        _likesCountMap[teaser.id] = currentLikes + 1;
      }
    });

    final docRef = FirebaseFirestore.instance
        .collection('story_teasers')
        .doc(teaser.id)
        .collection('likes')
        .doc(currentUserId);

    if (isLiked) {
      await docRef.delete();
      await FirebaseFirestore.instance
          .collection('story_teasers')
          .doc(teaser.id)
          .update({'likesCount': FieldValue.increment(-1)});
    } else {
      await docRef.set({'createdAt': FieldValue.serverTimestamp()});
      await FirebaseFirestore.instance
          .collection('story_teasers')
          .doc(teaser.id)
          .update({'likesCount': FieldValue.increment(1)});
    }
  }

  Future<void> _toggleSave(StoryTeaser teaser) async {
    if (currentUserId.isEmpty) {
      LoginDialog.show(context);
      return;
    }

    final isSaved = _savedTeaserIds.contains(teaser.id);
    setState(() {
      if (isSaved) {
        _savedTeaserIds.remove(teaser.id);
      } else {
        _savedTeaserIds.add(teaser.id);
      }
    });

    final docRef = FirebaseFirestore.instance
        .collection('users')
        .doc(currentUserId)
        .collection('saved_teasers')
        .doc(teaser.id);

    if (isSaved) {
      await docRef.delete();
    } else {
      await docRef.set({
        'teaserId': teaser.id,
        'savedAt': FieldValue.serverTimestamp(),
        'teaserText': teaser.teaserText,
        'storyTitle': teaser.storyTitle,
        'authorName': teaser.authorName,
      });
    }
  }

  void _shareTeaser(StoryTeaser teaser) {
    final l10n = AppLocalizations.of(context)!;
    final url = "${htmlUri()}/codys?id=${teaser.id}";
    Clipboard.setData(ClipboardData(text: url));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.greenAccent, size: 18),
            const SizedBox(width: 8),
            Text(l10n.codyBaglantisiKopyalandi),
          ],
        ),
        backgroundColor: const Color(0xFF1E1E2C),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  String htmlUri() {
    try {
      return Uri.base.origin;
    } catch (_) {
      return "https://codexstories.com";
    }
  }

  void _openStoryDetail(StoryTeaser teaser) {
    if (teaser.storyId == null || teaser.storyId!.isEmpty) return;
    WebUrlHelper.setUrl('/story?id=${teaser.storyId}&title=${Uri.encodeComponent(teaser.storyTitle ?? "Hikaye")}');
    WebUrlHelper.setTitle("${teaser.storyTitle ?? 'Hikaye'} - Codex");
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (c) => WebStoryDetailScreen(
          storyId: teaser.storyId!,
          storyTitle: teaser.storyTitle ?? '',
          imageUrl: teaser.backgroundImageUrl ?? '',
        ),
      ),
    ).then((_) {
      WebUrlHelper.setUrl('/codys');
      WebUrlHelper.setTitle("Cody's - Codex");
    });
  }

  void _openAuthorProfile(StoryTeaser teaser) {
    if (teaser.authorId.isEmpty) return;
    WebUrlHelper.setUrl('/user?id=${teaser.authorId}');
    WebUrlHelper.setTitle("${teaser.authorName ?? 'Yazar'} - Profil - Codex");
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (c) => WebPublicProfileScreen(userId: teaser.authorId),
      ),
    ).then((_) {
      WebUrlHelper.setUrl('/codys');
      WebUrlHelper.setTitle("Cody's - Codex");
    });
  }

  List<Color> _parseGradient(StoryTeaser teaser) {
    final List<Color> colors = [];
    for (var hex in teaser.gradientColors) {
      try {
        final clean = hex.replaceAll('#', '');
        if (clean.length == 6) {
          colors.add(Color(int.parse('0xFF$clean')));
        }
      } catch (_) {}
    }
    if (colors.isEmpty) {
      colors.addAll([const Color(0xFF2A164D), const Color(0xFF120B20)]);
    }
    if (colors.length == 1) {
      colors.add(colors.first);
    }
    return colors;
  }

  String _formatCount(int number) {
    if (number >= 1000000) return "${(number / 1000000).toStringAsFixed(1)}M";
    if (number >= 1000) return "${(number / 1000).toStringAsFixed(1)}K";
    return number.toString();
  }

  List<StoryTeaser> _getDummyTeasers() {
    return [
      StoryTeaser(
        id: 'dummy1',
        storyId: 'dummy1',
        authorId: 'auth1',
        authorName: 'Elara Yılmaz',
        storyTitle: 'Gölge Şehir',
        teaserText:
            '"O gece sokak lambaları hiç sönmedi. Ama karanlık her zamankinden daha keskindi. Beni bekleyen şeyin ne olduğunu bilmiyordum..."',
        gradientColors: ['#1A2980', '#26D0CE'],
        likesCount: 1420,
        viewsCount: 5000,
        createdAt: DateTime.now(),
      ),
      StoryTeaser(
        id: 'dummy2',
        storyId: 'dummy2',
        authorId: 'auth2',
        authorName: 'Kaan Demir',
        storyTitle: 'Yıldız Tozu Günlükleri',
        teaserText:
            '"Evrenin son kıyısında durduğumda, geriye dönüp bakacak hiçbir şey kalmamıştı. Sadece bir fısıltı ve parlayan bir anı."',
        gradientColors: ['#833AB4', '#FD1D1D', '#FCB045'],
        likesCount: 2840,
        viewsCount: 8900,
        createdAt: DateTime.now(),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isWideScreen = size.width >= 960;

    if (_isLoading) {
      return const Scaffold(
        backgroundColor: Color(0xFF0D0D14),
        body: Center(
          child: CircularProgressIndicator(color: Colors.orangeAccent),
        ),
      );
    }

    if (_teasers.isEmpty) {
      return Scaffold(
        backgroundColor: const Color(0xFF0D0D14),
        appBar: _buildTopBar(),
        body: Center(
          child: Text(
            "Henüz Cody's içeriği bulunmuyor.",
            style: GoogleFonts.outfit(color: Colors.white70, fontSize: 16),
          ),
        ),
      );
    }

    final currentTeaser = _teasers[_currentIndex];
    final gradientColors = _parseGradient(currentTeaser);
    final isLiked = _likedTeaserIds.contains(currentTeaser.id);
    final isSaved = _savedTeaserIds.contains(currentTeaser.id);
    final likesCount = _likesCountMap[currentTeaser.id] ?? currentTeaser.likesCount;

    // Viewport height excluding header
    final double viewportHeight = size.height - 64;
    final double cardHeight = (viewportHeight * 0.52).clamp(380.0, 600.0);
    final double cardWidth = math.min(cardHeight * 0.75, 480.0);

    return KeyboardListener(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: _handleKeyEvent,
      child: Scaffold(
        backgroundColor: const Color(0xFF09090F),
        body: Stack(
          children: [
            // 1. Ambient Background Glow (Fluid Desktop Canvas)
            Positioned.fill(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment.center,
                    radius: 1.2,
                    colors: [
                      gradientColors.first.withValues(alpha: 0.22),
                      const Color(0xFF09090F),
                    ],
                  ),
                ),
              ),
            ),

            // 2. Desktop Header Bar (No custom back button)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: _buildTopBar(),
            ),

            // 3. Center Reels Player Stage (Vertical Carousel with Top/Bottom Half-Visible Peek)
            Positioned.fill(
              top: 64,
              bottom: 0,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Desktop Left/Previous Button (Floating)
                    if (isWideScreen)
                      Padding(
                        padding: const EdgeInsets.only(right: 24),
                        child: _buildNavigationArrow(
                          icon: Icons.keyboard_arrow_up_rounded,
                          label: l10n.onceki,
                          enabled: _currentIndex > 0,
                          onTap: _previousTeaser,
                        ),
                      ),

                    // Main Vertical PageView (Focused card in center, top/bottom half visible with blur)
                    SizedBox(
                      width: cardWidth,
                      height: viewportHeight,
                      child: Listener(
                        onPointerSignal: (pointerSignal) {
                          if (pointerSignal is PointerScrollEvent) {
                            _onPointerScroll(pointerSignal);
                          }
                        },
                        child: PageView.builder(
                          controller: _pageController,
                          scrollDirection: Axis.vertical,
                          physics: const BouncingScrollPhysics(),
                          itemCount: _teasers.length,
                          onPageChanged: (index) {
                            setState(() => _currentIndex = index);
                            if (index >= _teasers.length - 3) {
                              _fetchTeasers(isInitial: false);
                            }
                          },
                          itemBuilder: (context, index) {
                            return _buildCarouselItem(index, cardWidth, cardHeight);
                          },
                        ),
                      ),
                    ),

                    // Desktop Floating Right Action Rail (Anchored to Center Focus Slot)
                    if (isWideScreen)
                      Padding(
                        padding: const EdgeInsets.only(left: 20),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Author Profile
                            _buildAuthorAction(currentTeaser),
                            const SizedBox(height: 18),

                            // Like Button
                            _buildDesktopActionButton(
                              icon: isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                              iconColor: isLiked ? Colors.redAccent : Colors.white,
                              label: _formatCount(likesCount),
                              isActive: isLiked,
                              onTap: () => _toggleLike(currentTeaser),
                            ),
                            const SizedBox(height: 14),

                            // Comments Button
                            _buildDesktopActionButton(
                              icon: Icons.chat_bubble_rounded,
                              iconColor: _isCommentsOpen ? Colors.orangeAccent : Colors.white,
                              label: "Yorumlar",
                              isActive: _isCommentsOpen,
                              onTap: () => setState(() => _isCommentsOpen = !_isCommentsOpen),
                            ),
                            const SizedBox(height: 14),

                            // Save Button
                            _buildDesktopActionButton(
                              icon: isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                              iconColor: isSaved ? Colors.orangeAccent : Colors.white,
                              label: l10n.save,
                              isActive: isSaved,
                              onTap: () => _toggleSave(currentTeaser),
                            ),
                            const SizedBox(height: 14),

                            // Share Button
                            _buildDesktopActionButton(
                              icon: Icons.share_rounded,
                              iconColor: Colors.white,
                              label: l10n.paylas,
                              onTap: () => _shareTeaser(currentTeaser),
                            ),
                            const SizedBox(height: 20),

                            // Next Teaser Button (Floating)
                            _buildNavigationArrow(
                              icon: Icons.keyboard_arrow_down_rounded,
                              label: "Sonraki",
                              enabled: _currentIndex < _teasers.length - 1,
                              onTap: _nextTeaser,
                            ),
                          ],
                        ),
                      ),

                    // Desktop Side Comments Panel (When opened)
                    if (isWideScreen && _isCommentsOpen)
                      Padding(
                        padding: const EdgeInsets.only(left: 24),
                        child: _buildDesktopCommentsDrawer(currentTeaser.id),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCarouselItem(int index, double cardWidth, double cardHeight) {
    final teaser = _teasers[index];
    final colors = _parseGradient(teaser);

    return AnimatedBuilder(
      animation: _pageController,
      builder: (context, child) {
        double pageOffset = 0.0;
        if (_pageController.position.haveDimensions) {
          pageOffset = (_pageController.page ?? _currentIndex.toDouble()) - index;
        } else {
          pageOffset = (_currentIndex - index).toDouble();
        }

        final double distance = pageOffset.abs().clamp(0.0, 1.0);
        final double scale = 1.0 - (distance * 0.08);
        final double opacity = 1.0 - (distance * 0.35);
        final double blurSigma = (distance * 6.0).clamp(0.0, 8.0);
        final bool isFocused = distance < 0.15;

        Widget cardContent = _buildTeaserCard(
          teaser,
          colors,
          cardWidth,
          cardHeight,
          isFocused: isFocused,
        );

        // Apply ImageFilter blur to top and bottom unfocused cards
        if (blurSigma > 0.3) {
          cardContent = ImageFiltered(
            imageFilter: ui.ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
            child: cardContent,
          );
        }

        return Center(
          child: Transform.scale(
            scale: scale,
            child: Opacity(
              opacity: opacity.clamp(0.3, 1.0),
              child: GestureDetector(
                onTap: isFocused
                    ? null
                    : () => _pageController.animateToPage(
                          index,
                          duration: const Duration(milliseconds: 380),
                          curve: Curves.easeOutCubic,
                        ),
                child: cardContent,
              ),
            ),
          ),
        );
      },
    );
  }

  PreferredSizeWidget _buildTopBar() {
      final l10n = AppLocalizations.of(context)!;
    return PreferredSize(
      preferredSize: const Size.fromHeight(64),
      child: Container(
        height: 64,
        padding: const EdgeInsets.symmetric(horizontal: 28),
        decoration: BoxDecoration(
          color: const Color(0xFF09090F).withValues(alpha: 0.85),
          border: Border(
            bottom: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
          ),
        ),
        child: Row(
          children: [
            // Cody's Logo Badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF833AB4), Color(0xFFFD1D1D), Color(0xFFFCB045)],
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 14),
                  const SizedBox(width: 4),
                  Text(
                    "CODY'S",
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.0,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Text(l10n.kesifAkisi, style: GoogleFonts.outfit(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),

            // Keyboard navigation hint on desktop
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.keyboard_arrow_up_rounded, color: Colors.white70, size: 16),
                  const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.white70, size: 16),
                  const SizedBox(width: 6),
                  Text(l10n.gezinmekIcinYonTuslari, style: GoogleFonts.outfit(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 14),

            // Create Teaser Button
            if (currentUserId.isNotEmpty)
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (c) => const CreateTeaserScreen(
                        storyId: "pending",
                        storyData: {},
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF6B00),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                icon: const Icon(Icons.add_rounded, size: 16),
                label: Text(l10n.teaserPaylas, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 12)),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTeaserCard(
    StoryTeaser teaser,
    List<Color> colors,
    double cardWidth,
    double cardHeight, {
    required bool isFocused,
  }) {
    return Container(
      width: cardWidth,
      height: cardHeight,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isFocused ? Colors.white.withValues(alpha: 0.22) : Colors.white.withValues(alpha: 0.08),
          width: isFocused ? 1.5 : 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isFocused ? 0.6 : 0.3),
            blurRadius: isFocused ? 30 : 16,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // 1. Background Image or Gradient
            if (teaser.backgroundImageUrl != null && teaser.backgroundImageUrl!.isNotEmpty)
              CachedNetworkImage(
                imageUrl: teaser.backgroundImageUrl!,
                fit: BoxFit.cover,
                errorWidget: (_, __, ___) => Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: colors,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
              )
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

            // 2. Cinematic Gradient Scrim
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withValues(alpha: 0.4),
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.7),
                    Colors.black.withValues(alpha: 0.95),
                  ],
                  stops: const [0.0, 0.3, 0.7, 1.0],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),

            // 3. Center Quote Text
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "❝",
                      style: GoogleFonts.playfairDisplay(
                        color: Colors.orangeAccent.withValues(alpha: isFocused ? 0.8 : 0.4),
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      teaser.teaserText,
                      textAlign: TextAlign.center,
                      maxLines: isFocused ? null : 3,
                      overflow: isFocused ? null : TextOverflow.ellipsis,
                      style: GoogleFonts.playfairDisplay(
                        color: Colors.white,
                        fontSize: 18,
                        height: 1.45,
                        fontWeight: FontWeight.w600,
                        fontStyle: FontStyle.italic,
                        shadows: [
                          Shadow(
                            color: Colors.black.withValues(alpha: 0.8),
                            blurRadius: 16,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "❞",
                      style: GoogleFonts.playfairDisplay(
                        color: Colors.orangeAccent.withValues(alpha: isFocused ? 0.8 : 0.4),
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 4. Bottom Info Overlay & Read Story CTA (Only interactive on focused card)
            if (isFocused)
              Positioned(
                left: 18,
                right: 18,
                bottom: 18,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Author & Story Title
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => _openAuthorProfile(teaser),
                          child: CircleAvatar(
                            radius: 18,
                            backgroundColor: Colors.orange,
                            backgroundImage: (teaser.authorPic != null && teaser.authorPic!.isNotEmpty)
                                ? NetworkImage(teaser.authorPic!)
                                : null,
                            child: (teaser.authorPic == null || teaser.authorPic!.isEmpty)
                                ? Text(
                                    teaser.authorName?.isNotEmpty == true
                                        ? teaser.authorName![0].toUpperCase()
                                        : 'Y',
                                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                  )
                                : null,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                teaser.authorName ?? "Codex Yazarı",
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                              if (teaser.storyTitle != null && teaser.storyTitle!.isNotEmpty)
                                Text(
                                  teaser.storyTitle!,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.outfit(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Read Full Story CTA Button
                    if (teaser.storyId != null && teaser.storyId!.isNotEmpty)
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () => _openStoryDetail(teaser),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            elevation: 2,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          ),
                          icon: const Icon(Icons.menu_book_rounded, color: Colors.deepOrange, size: 18),
                          label: Text(
                            "Hikayeyi Oku",
                            style: GoogleFonts.outfit(
                              color: Colors.black87,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              )
            else
              // Dark Scrim overlay on top & bottom unfocused cards
              Positioned.fill(
                child: Container(
                  color: Colors.black.withValues(alpha: 0.35),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildAuthorAction(StoryTeaser teaser) {
    return GestureDetector(
      onTap: () => _openAuthorProfile(teaser),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Colors.orange, Colors.pink]),
              shape: BoxShape.circle,
            ),
            child: CircleAvatar(
              radius: 22,
              backgroundColor: Colors.grey[800],
              backgroundImage: (teaser.authorPic != null && teaser.authorPic!.isNotEmpty)
                  ? NetworkImage(teaser.authorPic!)
                  : null,
              child: (teaser.authorPic == null || teaser.authorPic!.isEmpty)
                  ? const Icon(Icons.person, color: Colors.white, size: 20)
                  : null,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            teaser.authorName?.split(' ').first ?? "Yazar",
            style: GoogleFonts.outfit(color: Colors.white70, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopActionButton({
    required IconData icon,
    required Color iconColor,
    required String label,
    required VoidCallback onTap,
    bool isActive = false,
  }) {
    return Column(
      children: [
        IconButton(
          onPressed: onTap,
          icon: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isActive ? Colors.white.withValues(alpha: 0.2) : Colors.white.withValues(alpha: 0.08),
              shape: BoxShape.circle,
              border: Border.all(
                color: isActive ? iconColor.withValues(alpha: 0.6) : Colors.white.withValues(alpha: 0.15),
                width: 1.2,
              ),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
        ),
        Text(
          label,
          style: GoogleFonts.outfit(
            color: Colors.white70,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildNavigationArrow({
    required IconData icon,
    required String label,
    required bool enabled,
    required VoidCallback onTap,
  }) {
    return IconButton(
      onPressed: enabled ? onTap : null,
      icon: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: enabled ? Colors.white.withValues(alpha: 0.12) : Colors.white.withValues(alpha: 0.03),
          shape: BoxShape.circle,
          border: Border.all(
            color: enabled ? Colors.white.withValues(alpha: 0.25) : Colors.transparent,
          ),
        ),
        child: Icon(
          icon,
          color: enabled ? Colors.white : Colors.white24,
          size: 26,
        ),
      ),
    );
  }

  Widget _buildDesktopCommentsDrawer(String teaserId) {
      final l10n = AppLocalizations.of(context)!;
    final TextEditingController commentController = TextEditingController();

    return Container(
      width: 360,
      height: 600,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF14141E),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.4),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(l10n.commentsTitle, style: GoogleFonts.outfit(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              IconButton(
                onPressed: () => setState(() => _isCommentsOpen = false),
                icon: const Icon(Icons.close, color: Colors.white70, size: 18),
              ),
            ],
          ),
          const Divider(color: Colors.white12),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('story_teasers')
                  .doc(teaserId)
                  .collection('comments')
                  .orderBy('createdAt', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator(color: Colors.orange));
                }
                final docs = snapshot.data!.docs;
                if (docs.isEmpty) {
                  return Center(
                    child: Text(l10n.ilkYorumuSenYaz, style: GoogleFonts.outfit(color: Colors.white54, fontSize: 13),
                    ),
                  );
                }
                return ListView.builder(
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final data = docs[index].data() as Map<String, dynamic>;
                    final userName = data['userName'] ?? "Kullanıcı";
                    final text = data['text'] ?? "";
                    final userPic = data['userPic'] as String?;

                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 14,
                            backgroundImage: userPic != null ? NetworkImage(userPic) : null,
                            child: userPic == null ? const Icon(Icons.person, size: 14) : null,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  userName,
                                  style: GoogleFonts.outfit(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  text,
                                  style: GoogleFonts.outfit(color: Colors.white70, fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
          const Divider(color: Colors.white12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: commentController,
                  style: GoogleFonts.outfit(color: Colors.white, fontSize: 13),
                  decoration: InputDecoration(
                    hintText: l10n.writeComment,
                    hintStyle: GoogleFonts.outfit(color: Colors.white38, fontSize: 13),
                    filled: true,
                    fillColor: Colors.white.withValues(alpha: 0.05),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: () async {
                  final text = commentController.text.trim();
                  if (text.isEmpty) return;
                  if (currentUserId.isEmpty) {
                    LoginDialog.show(context);
                    return;
                  }
                  final user = FirebaseAuth.instance.currentUser;
                  commentController.clear();
                  await FirebaseFirestore.instance
                      .collection('story_teasers')
                      .doc(teaserId)
                      .collection('comments')
                      .add({
                    'userId': user?.uid,
                    'userName': user?.displayName ?? "Kullanıcı",
                    'userPic': user?.photoURL,
                    'text': text,
                    'createdAt': FieldValue.serverTimestamp(),
                  });
                },
                icon: const Icon(Icons.send_rounded, color: Colors.orangeAccent),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
