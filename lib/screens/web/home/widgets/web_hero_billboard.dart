import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../../../providers/home_provider.dart';
import '../../../../theme/app_theme.dart';
import '../../../../widgets/common/codex_cached_image.dart';
import '../../../../widgets/auth/login_dialog.dart';
import '../../story_detail/web_story_detail_screen.dart';
import '../../../../utils/web_url_helper.dart';
import '../../../../utils/category_helper.dart';

class WebHeroBillboard extends ConsumerStatefulWidget {
  const WebHeroBillboard({super.key});

  @override
  ConsumerState<WebHeroBillboard> createState() => _WebHeroBillboardState();
}

class _WebHeroBillboardState extends ConsumerState<WebHeroBillboard> {
  int _currentIndex = 0;
  Timer? _timer;
  List<QueryDocumentSnapshot> _stories = [];

  String get currentUserId => FirebaseAuth.instance.currentUser?.uid ?? "";

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 9), (timer) {
      if (_stories.isNotEmpty && mounted) {
        setState(() {
          _currentIndex = (_currentIndex + 1) % _stories.length;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _selectStory(int index) {
    if (index >= 0 && index < _stories.length) {
      setState(() => _currentIndex = index);
      _startTimer(); // Reset auto timer
    }
  }

  void _nextStory() {
    if (_stories.isNotEmpty) {
      _selectStory((_currentIndex + 1) % _stories.length);
    }
  }

  void _prevStory() {
    if (_stories.isNotEmpty) {
      _selectStory((_currentIndex - 1 + _stories.length) % _stories.length);
    }
  }

  void _openStory(QueryDocumentSnapshot storyDoc) {
    final data = storyDoc.data() as Map<String, dynamic>;
    final storyTitle = data['title'] ?? '';
    final coverUrl = data['coverUrl'] ?? '';
    WebUrlHelper.setUrl('/story?id=${storyDoc.id}&title=${Uri.encodeComponent(storyTitle)}');
    WebUrlHelper.setTitle(storyTitle.isNotEmpty ? '$storyTitle - Codex' : 'Codex');

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (c) => WebStoryDetailScreen(
          storyId: storyDoc.id,
          storyTitle: storyTitle,
          imageUrl: coverUrl,
        ),
      ),
    ).then((_) {
      WebUrlHelper.setUrl('/');
      WebUrlHelper.setTitle('Codex');
    });
  }

  void _startReading(QueryDocumentSnapshot storyDoc) {
    if (currentUserId.isEmpty) {
      LoginDialog.show(context);
      return;
    }
    _openStory(storyDoc);
  }

  String _formatCount(dynamic number) {
    if (number == null) return "0";
    final num n = (number is num) ? number : num.tryParse(number.toString()) ?? 0;
    if (n >= 1000000) return "${(n / 1000000).toStringAsFixed(1)}M";
    if (n >= 1000) return "${(n / 1000).toStringAsFixed(1)}K";
    return n.toString();
  }

  @override
  Widget build(BuildContext context) {
    final langAsync = ref.watch(contentLanguageProvider);

    return langAsync.when(
      data: (language) => StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('app_config')
            .doc('featured')
            .snapshots(),
        builder: (context, configSnapshot) {
          if (!configSnapshot.hasData || !configSnapshot.data!.exists) {
            return const SizedBox(height: 440);
          }

          final data = configSnapshot.data!.data() as Map<String, dynamic>? ?? {};
          List<String> storyIds = [];
          if (data[language] is List && (data[language] as List).isNotEmpty) {
            storyIds = List<String>.from(data[language]);
          } else if (data['tr'] is List && (data['tr'] as List).isNotEmpty) {
            storyIds = List<String>.from(data['tr']);
          } else if (data['storyIds'] is List && (data['storyIds'] as List).isNotEmpty) {
            storyIds = List<String>.from(data['storyIds']);
          }

          if (storyIds.isEmpty) return const SizedBox(height: 440);

          return StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('stories')
                .where(FieldPath.documentId, whereIn: storyIds.take(10).toList())
                .snapshots(),
            builder: (context, snapshot) {
              final l10n = AppLocalizations.of(context)!;
              if (!snapshot.hasData) return const SizedBox(height: 440);

              var rawStories = snapshot.data!.docs;
              final storyMap = {for (var doc in rawStories) doc.id: doc};
              _stories = storyIds
                  .map((id) => storyMap[id])
                  .where((doc) => doc != null)
                  .cast<QueryDocumentSnapshot>()
                  .toList();

              if (_stories.isEmpty) return const SizedBox(height: 440);
              if (_currentIndex >= _stories.length) _currentIndex = 0;

              final currentStory = _stories[_currentIndex];
              final storyData = currentStory.data() as Map<String, dynamic>;
              final rawCover = storyData['coverUrl'] as String?;
              final coverUrl = (rawCover != null &&
                      rawCover.isNotEmpty &&
                      rawCover.startsWith('http') &&
                      !rawCover.contains('picsum.photos'))
                  ? rawCover
                  : '';
              final title = storyData['title'] ?? '';
              final author = storyData['authorName'] ?? l10n.codexYazari;
              final synopsis = storyData['synopsis'] ?? storyData['description'] ?? '';
              final stats = storyData['stats'] as Map<String, dynamic>? ?? {};
              final views = stats['views'] ?? 0;
              final likes = stats['likes'] ?? 0;
              final categories = (storyData['categories'] as List<dynamic>?)?.cast<String>() ?? [];
              final authorId = storyData['authorId'] ?? '';

              final isOriginal = storyData['isOriginal'] == true || authorId == 'codex_library_official';
              final isDuet = storyData['coAuthorIds'] != null && (storyData['coAuthorIds'] as List).isNotEmpty;
              final isInteractive = storyData['storyFormat'] == 'interactive';
              final isAudio = storyData['hasAudio'] == true || storyData['isAudio'] == true || storyData['audioUrl'] != null;
              final isCompleted = storyData['status'] == 'completed' || storyData['isCompleted'] == true;

              return Container(
                height: 460,
                margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.35),
                      blurRadius: 28,
                      offset: const Offset(0, 14),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // 1. Ambient Blurred Backdrop with Crossfade
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 600),
                        child: coverUrl.isNotEmpty
                            ? Image.network(
                                coverUrl,
                                key: ValueKey<String>(coverUrl),
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                                alignment: Alignment.topCenter,
                                errorBuilder: (_, __, ___) =>
                                    Container(color: CodexTokens.of(context).surfaceElevated),
                              )
                            : Container(
                                key: const ValueKey<String>('empty_hero_cover'),
                                color: CodexTokens.of(context).surfaceElevated,
                              ),
                      ),

                      // 2. High-Tech Multi-Stop Gradient Scrims
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [
                                const Color(0xFF0D0D14).withValues(alpha: 0.96),
                                const Color(0xFF0D0D14).withValues(alpha: 0.85),
                                const Color(0xFF0D0D14).withValues(alpha: 0.45),
                                const Color(0xFF0D0D14).withValues(alpha: 0.7),
                              ],
                              stops: const [0.0, 0.48, 0.75, 1.0],
                            ),
                          ),
                        ),
                      ),
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black.withValues(alpha: 0.3),
                                Colors.transparent,
                                Colors.black.withValues(alpha: 0.85),
                              ],
                              stops: const [0.0, 0.5, 1.0],
                            ),
                          ),
                        ),
                      ),

                      // 3. Main Billboard Content (Left Info + Right 3D Poster)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(48, 36, 48, 48),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // LEFT: Story Meta & Actions (60% width)
                            Expanded(
                              flex: 6,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [                                  // Badge Row
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    crossAxisAlignment: WrapCrossAlignment.center,
                                    children: [
                                      // Editor's Choice Badge
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(
                                            colors: [Color(0xFFFF7A00), Color(0xFFFF3E00)],
                                          ),
                                          borderRadius: BorderRadius.circular(20),
                                          boxShadow: [
                                            BoxShadow(
                                              color: const Color(0xFFFF7A00).withValues(alpha: 0.4),
                                              blurRadius: 10,
                                            ),
                                          ],
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(Icons.star_rounded, color: Colors.white, size: 14),
                                            const SizedBox(width: 4),
                                            Text(l10n.editorunVitrini, style: GoogleFonts.outfit(
                                                color: Colors.white,
                                                fontSize: 10.5,
                                                fontWeight: FontWeight.w800,
                                                letterSpacing: 0.8,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      // Codex Originals Badge
                                      if (isOriginal)
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                          decoration: BoxDecoration(
                                            gradient: const LinearGradient(
                                              colors: [Color(0xFFFFA000), Color(0xFFFF6D00)],
                                            ),
                                            borderRadius: BorderRadius.circular(20),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.amber.withValues(alpha: 0.35),
                                                blurRadius: 8,
                                              ),
                                            ],
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Image.asset(
                                                'assets/images/logo1.png',
                                                height: 13,
                                                width: 13,
                                                fit: BoxFit.contain,
                                              ),
                                              const SizedBox(width: 5),
                                              Text(l10n.codexOriginals, style: GoogleFonts.outfit(
                                                  color: Colors.white,
                                                  fontSize: 10.5,
                                                  fontWeight: FontWeight.w800,
                                                  letterSpacing: 0.8,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),

                                      // Duet Badge
                                      if (isDuet)
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                          decoration: BoxDecoration(
                                            gradient: const LinearGradient(
                                              colors: [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
                                            ),
                                            borderRadius: BorderRadius.circular(20),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.orangeAccent.withValues(alpha: 0.35),
                                                blurRadius: 8,
                                              ),
                                            ],
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              ClipOval(
                                                child: Image.asset(
                                                  'assets/images/duet_badge_new.png',
                                                  height: 14,
                                                  width: 14,
                                                  fit: BoxFit.cover,
                                                  errorBuilder: (_, __, ___) => const Icon(
                                                    Icons.people_alt_rounded,
                                                    size: 13,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 5),
                                              Text(l10n.badgeDuet, style: GoogleFonts.outfit(
                                                  color: Colors.white,
                                                  fontSize: 10.5,
                                                  fontWeight: FontWeight.w800,
                                                  letterSpacing: 0.8,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),

                                      // Interactive Badge
                                      if (isInteractive)
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                          decoration: BoxDecoration(
                                            gradient: const LinearGradient(
                                              colors: [Color(0xFFFF9800), Color(0xFFFF9800)],
                                            ),
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              const Icon(Icons.account_tree_rounded, color: Colors.white, size: 13),
                                              const SizedBox(width: 5),
                                              Text(l10n.badgeInteractive, style: GoogleFonts.outfit(
                                                  color: Colors.white,
                                                  fontSize: 10.5,
                                                  fontWeight: FontWeight.w800,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),

                                      // Audio Badge
                                      if (isAudio)
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                          decoration: BoxDecoration(
                                            gradient: const LinearGradient(
                                              colors: [Color(0xFF00897B), Color(0xFF004D40)],
                                            ),
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              const Icon(Icons.headphones, color: Colors.white, size: 13),
                                              const SizedBox(width: 5),
                                              Text(l10n.sesli, style: GoogleFonts.outfit(
                                                  color: Colors.white,
                                                  fontSize: 10.5,
                                                  fontWeight: FontWeight.w800,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),

                                      // Categories
                                      if (categories.isNotEmpty)
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                          decoration: BoxDecoration(
                                            color: Colors.white.withValues(alpha: 0.12),
                                            borderRadius: BorderRadius.circular(16),
                                            border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                                          ),
                                          child: Text(
                                            CategoryHelper.getTranslatedCategoryWithL10n(l10n, categories.first).toUpperCase(),
                                            style: GoogleFonts.outfit(
                                              color: Colors.white.withValues(alpha: 0.9),
                                              fontSize: 11,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 14),

                                  // Title
                                  AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 300),
                                    child: Text(
                                      title,
                                      key: ValueKey<String>(title),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.outfit(
                                        color: Colors.white,
                                        fontSize: 32,
                                        fontWeight: FontWeight.w800,
                                        height: 1.2,
                                        shadows: [
                                          Shadow(
                                            color: Colors.black.withValues(alpha: 0.6),
                                            blurRadius: 12,
                                            offset: const Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 10),

                                  // Author & Stats Row
                                  Row(
                                    children: [
                                      Text(
                                        author,
                                        style: GoogleFonts.outfit(
                                          color: Colors.orange.shade300,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      Icon(Icons.visibility_outlined, size: 14, color: Colors.white.withValues(alpha: 0.7)),
                                      const SizedBox(width: 4),
                                      Text(
                                        "${_formatCount(views)} ${l10n.readsCountSuffix}",
                                        style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 12),
                                      ),
                                      const SizedBox(width: 16),
                                      Icon(Icons.favorite, size: 14, color: Colors.pinkAccent.shade100),
                                      const SizedBox(width: 4),
                                      Text(
                                        "${_formatCount(likes)} ${l10n.likesCountSuffix}",
                                        style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 12),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),

                                  // Synopsis
                                  if (synopsis.isNotEmpty)
                                    Text(
                                      synopsis,
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.outfit(
                                        color: Colors.white.withValues(alpha: 0.8),
                                        fontSize: 13.5,
                                        height: 1.45,
                                      ),
                                    ),
                                  const SizedBox(height: 22),

                                  // Action Buttons
                                  Row(
                                    children: [
                                      ElevatedButton.icon(
                                        onPressed: () => _startReading(currentStory),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.orange.shade600,
                                          foregroundColor: Colors.white,
                                          elevation: 4,
                                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(14),
                                          ),
                                        ),
                                        icon: const Icon(Icons.menu_book_rounded, size: 18),
                                        label: Text(
                                          l10n.startReading,
                                          style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      OutlinedButton.icon(
                                        onPressed: () => _openStory(currentStory),
                                        style: OutlinedButton.styleFrom(
                                          foregroundColor: Colors.white,
                                          side: BorderSide(color: Colors.white.withValues(alpha: 0.3)),
                                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(14),
                                          ),
                                        ),
                                        icon: const Icon(Icons.info_outline_rounded, size: 18),
                                        label: Text(l10n.incele, style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(width: 40),

                            // RIGHT: Layered 3D Book Cover (40% width)
                            Expanded(
                              flex: 4,
                              child: Center(
                                child: AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 500),
                                  child: Container(
                                    key: ValueKey<String>(coverUrl),
                                    width: 220,
                                    height: 315,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(18),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withValues(alpha: 0.7),
                                          blurRadius: 28,
                                          offset: const Offset(12, 16),
                                        ),
                                        BoxShadow(
                                          color: Colors.orange.withValues(alpha: 0.2),
                                          blurRadius: 36,
                                          offset: const Offset(-4, -4),
                                        ),
                                      ],
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(18),
                                      child: Stack(
                                        fit: StackFit.expand,
                                        children: [
                                          Image.network(
                                            coverUrl,
                                            fit: BoxFit.cover,
                                            errorBuilder: (_, __, ___) => Container(color: const Color(0xFF1E1E2C)),
                                          ),
                                          // Top-Left Badges Stack on Poster
                                          Positioned(
                                            top: 8,
                                            left: 8,
                                            child: Row(
                                              children: [
                                                if (isOriginal)
                                                  Container(
                                                    margin: const EdgeInsets.only(right: 4),
                                                    padding: const EdgeInsets.all(4),
                                                    decoration: BoxDecoration(
                                                      color: Colors.black.withValues(alpha: 0.7),
                                                      shape: BoxShape.circle,
                                                      border: Border.all(
                                                        color: Colors.amber.withValues(alpha: 0.85),
                                                        width: 1.2,
                                                      ),
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: Colors.amber.withValues(alpha: 0.25),
                                                          blurRadius: 6,
                                                        ),
                                                      ],
                                                    ),
                                                    child: Image.asset(
                                                      'assets/images/logo1.png',
                                                      height: 13,
                                                      width: 13,
                                                      fit: BoxFit.contain,
                                                    ),
                                                  ),
                                                if (isDuet)
                                                  Container(
                                                    margin: const EdgeInsets.only(right: 4),
                                                    padding: const EdgeInsets.all(2),
                                                    width: 23,
                                                    height: 23,
                                                    decoration: BoxDecoration(
                                                      color: Colors.black.withValues(alpha: 0.7),
                                                      shape: BoxShape.circle,
                                                      border: Border.all(
                                                        color: Colors.orangeAccent.withValues(alpha: 0.85),
                                                        width: 1.2,
                                                      ),
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: Colors.orangeAccent.withValues(alpha: 0.3),
                                                          blurRadius: 6,
                                                        ),
                                                      ],
                                                    ),
                                                    child: ClipOval(
                                                      child: Image.asset(
                                                        'assets/images/duet_badge_new.png',
                                                        fit: BoxFit.cover,
                                                        errorBuilder: (_, __, ___) => const Icon(
                                                          Icons.people_alt_rounded,
                                                          size: 13,
                                                          color: Colors.orangeAccent,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                if (isInteractive)
                                                  Container(
                                                    margin: const EdgeInsets.only(right: 4),
                                                    padding: const EdgeInsets.all(4),
                                                    decoration: BoxDecoration(
                                                      color: Colors.black.withValues(alpha: 0.7),
                                                      shape: BoxShape.circle,
                                                      border: Border.all(
                                                        color: Colors.orangeAccent.withValues(alpha: 0.85),
                                                        width: 1.2,
                                                      ),
                                                    ),
                                                    child: const Icon(
                                                      Icons.account_tree_rounded,
                                                      color: Colors.white,
                                                      size: 12,
                                                    ),
                                                  ),
                                                if (isAudio)
                                                  Container(
                                                    padding: const EdgeInsets.all(4),
                                                    decoration: BoxDecoration(
                                                      color: Colors.black.withValues(alpha: 0.7),
                                                      shape: BoxShape.circle,
                                                      border: Border.all(
                                                        color: Colors.tealAccent.withValues(alpha: 0.85),
                                                        width: 1.2,
                                                      ),
                                                    ),
                                                    child: const Icon(
                                                      Icons.headphones,
                                                      color: Colors.tealAccent,
                                                      size: 12,
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                          // Top-Right Completion Badge
                                          if (isCompleted)
                                            Positioned(
                                              top: 8,
                                              right: 8,
                                              child: Container(
                                                padding: const EdgeInsets.all(4),
                                                decoration: BoxDecoration(
                                                  color: Colors.black.withValues(alpha: 0.7),
                                                  shape: BoxShape.circle,
                                                  border: Border.all(
                                                    color: Colors.greenAccent.withValues(alpha: 0.85),
                                                    width: 1.2,
                                                  ),
                                                ),
                                                child: const Icon(
                                                  Icons.task_alt,
                                                  size: 12,
                                                  color: Colors.greenAccent,
                                                ),
                                              ),
                                            ),
                                          // Subtle book spine shadow on the left edge
                                          Positioned(
                                            left: 0,
                                            top: 0,
                                            bottom: 0,
                                            width: 14,
                                            child: Container(
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  colors: [
                                                    Colors.black.withValues(alpha: 0.5),
                                                    Colors.transparent,
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // 4. Navigation Chevrons (Left & Right)
                      Positioned(
                        left: 14,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: IconButton(
                            onPressed: _prevStory,
                            icon: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.45),
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
                              ),
                              child: const Icon(Icons.chevron_left_rounded, color: Colors.white, size: 22),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 14,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: IconButton(
                            onPressed: _nextStory,
                            icon: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.45),
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
                              ),
                              child: const Icon(Icons.chevron_right_rounded, color: Colors.white, size: 22),
                            ),
                          ),
                        ),
                      ),

                      // 5. Bottom Thumbnail Strip Selector
                      Positioned(
                        bottom: 12,
                        left: 48,
                        right: 48,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(_stories.take(6).length, (index) {
                            final isSelected = _currentIndex == index;
                            final thumbStory = _stories[index].data() as Map<String, dynamic>;
                            final rawThumb = thumbStory['coverUrl'] as String?;
                            final thumbCover = (rawThumb != null && rawThumb.isNotEmpty && rawThumb.startsWith('http'))
                                ? rawThumb
                                : '';

                            return MouseRegion(
                              cursor: SystemMouseCursors.click,
                              child: GestureDetector(
                                onTap: () => _selectStory(index),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 250),
                                  margin: const EdgeInsets.symmetric(horizontal: 5),
                                  width: isSelected ? 48 : 34,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(
                                      color: isSelected ? Colors.orange : Colors.white.withValues(alpha: 0.25),
                                      width: isSelected ? 2 : 1,
                                    ),
                                    image: CodexCachedImage.safeProvider(thumbCover) != null
                                        ? DecorationImage(
                                            image: CodexCachedImage.safeProvider(thumbCover)!,
                                            fit: BoxFit.cover,
                                            colorFilter: isSelected
                                                ? null
                                                : ColorFilter.mode(
                                                    Colors.black.withValues(alpha: 0.4),
                                                    BlendMode.darken,
                                                  ),
                                          )
                                        : null,
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      loading: () => Container(
        height: 440,
        margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: CodexTokens.of(context).surfaceCard,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: CodexTokens.of(context).borderSubtle),
        ),
        child: Center(
          child: Icon(
            Icons.auto_stories_rounded,
            size: 48,
            color: CodexTokens.of(context).textMuted,
          ),
        ),
      ),
      error: (_, __) => const SizedBox.shrink(),
    );
  }
}
