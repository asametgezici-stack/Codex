import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:ui' as ui;
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../database/models/cached_story.dart';
import 'reading_screen.dart';
import 'public_profile_screen.dart';
import '../providers/story_provider.dart';

class SwipeableStoryDetails extends StatefulWidget {
  final int initialIndex;
  final List<dynamic> stories;
  final VoidCallback onLoadMore;

  const SwipeableStoryDetails({
    super.key,
    required this.initialIndex,
    required this.stories,
    required this.onLoadMore,
  });

  @override
  State<SwipeableStoryDetails> createState() => _SwipeableStoryDetailsState();
}

class _SwipeableStoryDetailsState extends State<SwipeableStoryDetails> {
  PageController? _pageController;
  late int _currentIndex;
  double _viewportFraction = 0.55; // Default value
  bool _isControllerReady = false;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex.clamp(0, widget.stories.isEmpty ? 0 : widget.stories.length - 1);
  }
  
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    
    // Only create controller once
    if (!_isControllerReady) {
      double screenWidth = MediaQuery.of(context).size.width;
      if (screenWidth >= 1000) {
        _viewportFraction = 0.20;
      } else if (screenWidth >= 600) {
        _viewportFraction = 0.35;
      } else {
        _viewportFraction = 0.55;
      }

      _pageController = PageController(
        initialPage: _currentIndex,
        viewportFraction: _viewportFraction,
      );
      _isControllerReady = true;
    }
  }

  @override
  void dispose() {
    _pageController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Guard: Check if stories is empty
    if (widget.stories.isEmpty) {
      return Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: Center(
          child: Text(AppLocalizations.of(context)!.storyNotFound, style: const TextStyle(color: Colors.white)),
        ),
      );
    }
    
    // Guard: Wait for controller to be initialized
    if (_pageController == null) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(child: CircularProgressIndicator(color: Colors.orange)),
      );
    }
    
    // Ensure currentIndex is valid
    final safeIndex = _currentIndex.clamp(0, widget.stories.length - 1);
    if (safeIndex != _currentIndex) {
      _currentIndex = safeIndex;
    }
    
    final currentDoc = widget.stories[_currentIndex];
    final String currentId = (currentDoc is DocumentSnapshot) ? currentDoc.id : (currentDoc is CachedStory ? currentDoc.id : currentDoc['id']);
    final Map<String, dynamic>? currentData = (currentDoc is DocumentSnapshot) 
        ? currentDoc.data() as Map<String, dynamic>? 
        : (currentDoc is CachedStory ? currentDoc.toMap() : currentDoc as Map<String, dynamic>?);
    
    final currentCover = currentData?['coverUrl'] ?? "";

    double screenWidth = MediaQuery.of(context).size.width;
    double cardWidth = screenWidth * _viewportFraction;
    double autoSliderHeight = cardWidth * 1.5;

    if (autoSliderHeight > 450) autoSliderHeight = 450;
    if (autoSliderHeight < 250) autoSliderHeight = 250;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          if (currentCover.isNotEmpty)
            Positioned.fill(
              child: Image.network(
                currentCover,
                fit: BoxFit.cover,
                errorBuilder: (c, o, s) => Container(color: Colors.black),
              ),
            ),
          Positioned.fill(
            child: BackdropFilter(
              filter: ui.ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(color: Colors.black.withValues(alpha: 0.7)),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                SizedBox(
                  height: autoSliderHeight,
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: widget.stories.length,
                    onPageChanged: (index) {
                      setState(() => _currentIndex = index);
                      if (index >= widget.stories.length - 2) {
                        widget.onLoadMore();
                      }
                    },
                    itemBuilder: (context, index) {
                      final doc = widget.stories[index];
                      final Map<String, dynamic> data = (doc is DocumentSnapshot) 
                          ? doc.data() as Map<String, dynamic> 
                          : (doc is CachedStory ? doc.toMap() : doc as Map<String, dynamic>);
                      final isActive = index == _currentIndex;

                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: EdgeInsets.symmetric(
                            horizontal: 12, vertical: isActive ? 5 : 35),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          boxShadow: isActive
                              ? [
                                  BoxShadow(
                                      color: Colors.black.withValues(alpha: 0.6),
                                      blurRadius: 25,
                                      offset: const Offset(0, 12))
                                ]
                              : [],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(25),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.network(
                                (data['coverUrl'] != null && data['coverUrl'].toString().isNotEmpty)
                                    ? data['coverUrl']
                                    : "https://picsum.photos/150",
                                fit: BoxFit.cover,
                                errorBuilder: (c, e, s) =>
                                    Container(color: Colors.grey[900]),
                              ),
                              if (!isActive)
                                Container(color: Colors.black.withValues(alpha: 0.6))
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: _SwipeableContentBody(
                    key: ValueKey(currentId),
                    storyDoc: widget.stories[_currentIndex],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SwipeableContentBody extends ConsumerStatefulWidget {
  final dynamic storyDoc;

  const _SwipeableContentBody({super.key, required this.storyDoc});

  @override
  ConsumerState<_SwipeableContentBody> createState() =>
      _SwipeableContentBodyState();
}

class _SwipeableContentBodyState extends ConsumerState<_SwipeableContentBody> {
  late Future<QuerySnapshot> _chaptersFuture;
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

  @override
  void initState() {
    super.initState();
    _chaptersFuture = FirebaseFirestore.instance
        .collection('stories')
        .doc(widget.storyDoc.id)
        .collection('chapters')
        .orderBy('publishedDate')
        .get();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final doc = widget.storyDoc;
    final String storyId = (doc is DocumentSnapshot) ? doc.id : (doc is CachedStory ? doc.id : doc['id']);
    final Map<String, dynamic> data = (doc is DocumentSnapshot) 
        ? doc.data() as Map<String, dynamic> 
        : (doc is CachedStory ? doc.toMap() : doc as Map<String, dynamic>);
    

    final String authorName = data['authorName'] ?? l10n.author;
    final String authorId = data['authorId'] ?? "";
    final String summary = data['summary'] ?? l10n.noSummary;
    final String title = data['title'] ?? l10n.untitled;
    final stats = data['stats'] as Map<String, dynamic>? ?? {};

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;
    final surfaceColor =
        isDark ? Colors.black.withValues(alpha: 0.8) : Colors.white.withValues(alpha: 0.9);

    final storyState = ref.watch(storyDetailsProvider(storyId));

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(40)),
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          decoration: BoxDecoration(
            color: surfaceColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(40)),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
            child: Column(
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: textColor,
                    letterSpacing: -0.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 15),
                GestureDetector(
                  onTap: () {
                    if (authorId.isNotEmpty) {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (c) =>
                                  PublicProfileScreen(userId: authorId)));
                    }
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 14,
                        backgroundColor: Colors.orange.withValues(alpha: 0.2),
                        child: const Icon(Icons.person,
                            size: 16, color: Colors.orange),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        authorName,
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: Colors.orange),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                // Stats Island
                Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.05)
                        : Colors.black.withValues(alpha: 0.03),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatItem(
                          Icons.favorite_rounded,
                          "${stats['likes'] ?? 0}",
                          l10n.likes,
                          Colors.redAccent,
                          textColor),
                      _buildStatItem(
                          Icons.remove_red_eye_rounded,
                          "${stats['views'] ?? 0}",
                          l10n.views,
                          Colors.orange,
                          textColor),
                      _buildStatItem(
                          Icons.menu_book_rounded,
                          "${stats['chapters'] ?? 0}",
                          l10n.chapter,
                          Colors.blueAccent,
                          textColor),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                Text(
                  summary,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    height: 1.7,
                    color: textColor?.withValues(alpha: 0.8),
                  ),
                  textAlign: TextAlign.center,
                ),
                StreamBuilder<DocumentSnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('users')
                      .doc(currentUserId)
                      .collection('library')
                      .doc(storyId)
                      .snapshots(),
                  builder: (context, libSnap) {
                    if (libSnap.hasData && libSnap.data!.exists) {
                        final l10n = AppLocalizations.of(context)!;
                      final libData =
                          libSnap.data!.data() as Map<String, dynamic>;
                      final lastChapterId = libData['lastChapterId'];
                      final lastChapterTitle = libData['lastChapterTitle'];
                      if (lastChapterId != null) {
                        return FutureBuilder<QuerySnapshot>(
                          future: _chaptersFuture,
                          builder: (context, chaptersSnap) {
                            bool isAudio = false;
                            if (chaptersSnap.hasData && chaptersSnap.data!.docs.isNotEmpty) {
                              try {
                                final chapterDoc = chaptersSnap.data!.docs.firstWhere((doc) => doc.id == lastChapterId);
                                final cData = chapterDoc.data() as Map<String, dynamic>;
                                isAudio = cData['isAudioChapter'] == true || cData.containsKey('audioUrl');
                              } catch (_) {
                                // Chapter not found in current snapshot
                              }
                            }

                            final textPrefix = isAudio ? l10n.continueListening : l10n.continueReadingPrefix;
                            final icon = isAudio ? Icons.headphones : Icons.history_rounded;

                            return Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: TextButton.icon(
                                onPressed: () => _continueReading(
                                    storyId,
                                    title,
                                    authorId,
                                    authorName,
                                    lastChapterId,
                                    lastChapterTitle,
                                    data['coverUrl'] ?? ""),
                                icon: Icon(icon,
                                    size: 18, color: Colors.orange),
                                label: Text(
                                  "$textPrefix: $lastChapterTitle",
                                  style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.orange,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            );
                          }
                        );
                      }
                    }
                    return const SizedBox.shrink();
                  },
                ),
                const SizedBox(height: 30),
                // Buton metnini dinamik olarak belirlemek için FutureBuilder
                FutureBuilder<QuerySnapshot>(
                  future: _chaptersFuture,
                  builder: (context, chaptersSnap) {
                    // İlk bölüm sesli mi kontrol et
                    bool isAudioStory = false;
                    if (chaptersSnap.hasData && chaptersSnap.data!.docs.isNotEmpty) {
                      final firstChapterData = chaptersSnap.data!.docs.first.data() as Map<String, dynamic>;
                      isAudioStory = firstChapterData['isAudioChapter'] == true || 
                                     firstChapterData.containsKey('audioUrl');
                    }
                    
                    final buttonText = isAudioStory 
                        ? l10n.startListening 
                        : l10n.startReading.toUpperCase();
                    final buttonIcon = isAudioStory 
                        ? Icons.headphones_rounded 
                        : Icons.play_arrow_rounded;
                    
                    return Row(
                      children: [
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              gradient: LinearGradient(
                                colors: isAudioStory 
                                    ? [Colors.orange, Colors.orange] 
                                    : [Colors.orange, Colors.deepOrange]),
                              boxShadow: [
                                BoxShadow(
                                    color: (isAudioStory ? Colors.orange : Colors.orange).withValues(alpha: 0.4),
                                    blurRadius: 15,
                                    offset: const Offset(0, 8))
                              ],
                            ),
                            child: ElevatedButton.icon(
                              onPressed: () => _startReading(
                                  storyId, title, authorId, authorName),
                              icon: Icon(buttonIcon, color: Colors.white, size: 20),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                padding: const EdgeInsets.symmetric(vertical: 18),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20)),
                              ),
                              label: Text(
                                buttonText,
                                style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1.2),
                              ),
                            ),
                          ),
                        ),
                    const SizedBox(width: 15),
                    _buildActionButton(
                      icon: storyState.isInLibrary
                          ? Icons.bookmark_added_rounded
                          : Icons.bookmark_add_outlined,
                      onTap: () => _toggleLibrary(
                          storyId, title, data['coverUrl'] ?? ""),
                      isActive: storyState.isInLibrary,
                      isDark: isDark,
                      activeColor: Colors.orange,
                    ),
                  ],
                );
              },
            ),
                const SizedBox(height: 40),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    l10n.chapters.toUpperCase(),
                    style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.5,
                        color: textColor?.withValues(alpha: 0.5)),
                  ),
                ),
                const SizedBox(height: 15),
                FutureBuilder<QuerySnapshot>(
                  future: _chaptersFuture,
                  builder: (context, snap) {
                    if (snap.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (!snap.hasData || snap.data!.docs.isEmpty) {
                        final l10n = AppLocalizations.of(context)!;
                      return Text(l10n.noChapters,
                          style: const TextStyle(color: Colors.grey));
                    }

                    final chapters = snap.data!.docs;
                    return ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: chapters.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final cData =
                            chapters[index].data() as Map<String, dynamic>;
                        final int wordCount = cData['wordCount'] ?? 0;
                        final int minutes = (wordCount / 200).ceil();
                        return Container(
                          decoration: BoxDecoration(
                            color: isDark
                                ? Colors.white.withValues(alpha: 0.03)
                                : Colors.black.withValues(alpha: 0.02),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 5),
                            leading: Text(
                              "${index + 1}".padLeft(2, '0'),
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w900,
                                  color: Colors.orange.withValues(alpha: 0.5),
                                  fontSize: 18),
                            ),
                            title: Text(
                              cData['title'] ?? l10n.chapter,
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w600,
                                  color: textColor,
                                  fontSize: 14),
                            ),
                            subtitle: Row(
                              children: [
                                Text(_formatDate(cData['publishedDate']),
                                    style: GoogleFonts.poppins(
                                        fontSize: 11, color: Colors.grey)),
                                const SizedBox(width: 10),
                                Icon(Icons.timer_outlined,
                                    size: 12,
                                    color: Colors.grey.withValues(alpha: 0.6)),
                                const SizedBox(width: 4),
                                Text("$minutes ${l10n.minutesAbbr}",
                                    style: GoogleFonts.poppins(
                                        fontSize: 11, color: Colors.grey)),
                              ],
                            ),
                            trailing: const Icon(Icons.play_circle_fill_rounded,
                                color: Colors.orange, size: 30),
                            onTap: () {
                              // Always open text reading screen (audio chapters removed)
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ReadingScreen(
                                    storyTitle: title,
                                    chapterTitle: cData['title'] ?? l10n.chapter,
                                    chapterContent: cData['content'] ?? "",
                                    storyId: storyId,
                                    chapterId: chapters[index].id,
                                    imageUrl: "",
                                    authorId: authorId,
                                    authorName: authorName,
                                    chapterIndex: index,
                                    authorNoteAudioUrl: cData['authorNoteAudioUrl'],
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _continueReading(
      String storyId,
      String storyTitle,
      String authorId,
      String authorName,
      String chapterId,
      String chapterTitle,
      String coverUrl) async {
    final snapshot = await _chaptersFuture;
    final index = snapshot.docs.indexWhere((doc) => doc.id == chapterId);
    if (!mounted) return;
    
    if (index != -1) {
      final cData = snapshot.docs[index].data() as Map<String, dynamic>;
      final bool isAudio = cData['isAudioChapter'] == true || cData.containsKey('audioUrl');
      
      // Always open text reading screen (audio chapters removed)
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ReadingScreen(
            storyTitle: storyTitle,
            chapterTitle: chapterTitle,
            chapterContent: cData['content'] ?? "",
            storyId: storyId,
            chapterId: chapterId,
            imageUrl: coverUrl,
            authorId: authorId,
            authorName: authorName,
            chapterIndex: index,
            authorNoteAudioUrl: cData['authorNoteAudioUrl'],
          ),
        ),
      );
    }
  }

  void _startReading(String storyId, String storyTitle, String authorId,
      String authorName) async {
    final l10n = AppLocalizations.of(context)!;
    final snapshot = await _chaptersFuture;
    if (snapshot.docs.isNotEmpty) {
        final l10n = AppLocalizations.of(context)!;
      final firstChapter = snapshot.docs.first;
      final cData = firstChapter.data() as Map<String, dynamic>;
      final bool isAudio = cData['isAudioChapter'] == true || cData.containsKey('audioUrl');
      
      if (!mounted) return;
      // Always open text reading screen (audio chapters removed)
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ReadingScreen(
            storyTitle: storyTitle,
            chapterTitle: cData['title'] ?? l10n.chapter,
            chapterContent: cData['content'] ?? "",
            storyId: storyId,
            chapterId: firstChapter.id,
            imageUrl: "",
            authorId: authorId,
            authorName: authorName,
            chapterIndex: 0,
            authorNoteAudioUrl: cData['authorNoteAudioUrl'],
          ),
        ),
      );
    }
  }

  Future<void> _toggleLibrary(
      String storyId, String title, String coverUrl) async {
    final notifier = ref.read(storyDetailsProvider(storyId).notifier);
    await notifier.toggleLibrary(title, coverUrl);
  }

  Widget _buildStatItem(IconData icon, String count, String label, Color color,
      Color? textColor) {
    return Column(
      children: [
        Icon(icon, size: 24, color: color),
        const SizedBox(height: 4),
        Text(count,
            style: TextStyle(
                color: textColor, fontWeight: FontWeight.bold, fontSize: 14)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 10)),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required VoidCallback? onTap,
    required bool isActive,
    required bool isDark,
    Color activeColor = Colors.grey,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          border:
              Border.all(color: Colors.grey.withValues(alpha: isDark ? 0.5 : 0.3)),
          shape: BoxShape.circle,
          color: isActive ? activeColor.withValues(alpha: 0.2) : Colors.transparent,
        ),
        child: Icon(icon,
            color: isActive
                ? activeColor
                : (isDark ? Colors.white : Colors.black)),
      ),
    );
  }

  String _formatDate(dynamic timestamp) {
    if (timestamp == null) return "";
    DateTime date;
    if (timestamp is Timestamp) {
      date = timestamp.toDate();
    } else if (timestamp is String) {
      date = DateTime.parse(timestamp);
    } else {
      return "";
    }
    String day = date.day.toString().padLeft(2, '0');
    String month = date.month.toString().padLeft(2, '0');
    return "$day/$month/${date.year}";
  }
}
