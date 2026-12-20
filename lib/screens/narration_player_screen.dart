import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:share_plus/share_plus.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../services/podcast_service.dart';
import '../providers/story_provider.dart';
import '../providers/audio_player_provider.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/common/codex_cached_image.dart';
import '../widgets/reading/comments_bottom_sheet.dart';
import '../widgets/podcast/karaoke_script_view.dart';
import '../widgets/podcast/equalizer_panel.dart';

/// Premium Full-screen audiobook/narration player
/// Enhanced with karaoke script, equalizer, bookmarks, download, modern UI
class NarrationPlayerScreen extends ConsumerStatefulWidget {
  final Narration narration;
  final String storyId;
  final String chapterId;
  final String chapterContent;
  final String storyTitle;
  final String chapterTitle;
  final String coverUrl;
  final String authorId;
  final String authorName;

  const NarrationPlayerScreen({
    super.key,
    required this.narration,
    required this.storyId,
    required this.chapterId,
    required this.chapterContent,
    required this.storyTitle,
    required this.chapterTitle,
    required this.coverUrl,
    required this.authorId,
    required this.authorName,
  });

  @override
  ConsumerState<NarrationPlayerScreen> createState() => _NarrationPlayerScreenState();
}

class _NarrationPlayerScreenState extends ConsumerState<NarrationPlayerScreen>
    with TickerProviderStateMixin {
  final PodcastService _podcastService = PodcastService();
  
  bool _isPlaying = false;
  bool _isLiked = false;
  bool _isDownloaded = false;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
  double _playbackSpeed = 1.0;
  int? _sleepTimerMinutes;
  Timer? _sleepTimer;
  
  // Audio state is now managed via GlobalAudioPlayer, but we keep local variables for UI smoothness if needed
  // or primarily rely on provider.

  
  // EQ settings
  double _bass = 0;
  double _treble = 0;
  bool _showEqualizer = false;
  
  // Bookmarks
  List<AudioBookmark> _bookmarks = [];
  StreamSubscription? _bookmarkSubscription;
  
  // Script timestamps
  List<ScriptTimestamp> _timestamps = [];
  
  // Animation Controllers
  late AnimationController _rotationController;
  late AnimationController _colorController;

  // Streams
  StreamSubscription<Duration>? _positionSubscription;
  StreamSubscription<Duration?>? _durationSubscription;

  // PageView for content (Art <-> Script)
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();

    _rotationController = AnimationController(
      duration: const Duration(seconds: 30),
      vsync: this,
    );

    _colorController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _initPlayer();
    _checkLikeStatus();
    _checkDownloadStatus();
    _loadBookmarks();
    _loadTimestamps();
  }

  @override
  void dispose() {
    _sleepTimer?.cancel();
    _positionSubscription?.cancel();
    _durationSubscription?.cancel();
    _bookmarkSubscription?.cancel();
    _rotationController.dispose();
    _colorController.dispose();
    // Don't stop playback - mini player will take over
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _initPlayer() async {
    // Add a tiny delay to ensure the widget tree is done building
    // This avoids "Tried to modify a provider while the widget tree was building" error
    await Future.delayed(Duration.zero);
    if (!mounted) return;

    // Check if globally playing SAME narration
    final globalState = ref.read(globalAudioPlayerProvider);
    final isSameNarration = globalState.currentNarration?.id == widget.narration.id;

    if (isSameNarration && globalState.isActive) {
      // Already active with this track
      
      // If it was paused, resume it because the user explicitly tapped the chapter to play it
      if (!globalState.isPlaying) {
         ref.read(globalAudioPlayerProvider.notifier).resume();
      }

      if (mounted) {
        setState(() {
          _isPlaying = true; // We just resumed it
          _duration = globalState.duration;
          _position = globalState.position;
          _playbackSpeed = globalState.playbackSpeed;
        });
        _rotationController.repeat();
      }
    } else {
      debugPrint('🟣 [NarrationPlayerScreen] Configuring Global Player...');
      await ref.read(globalAudioPlayerProvider.notifier).play(
        narration: widget.narration,
        storyId: widget.storyId,
        chapterId: widget.chapterId,
        authorId: widget.authorId,
        chapterContent: widget.chapterContent,
        storyTitle: widget.storyTitle,
        chapterTitle: widget.chapterTitle,
        coverUrl: widget.coverUrl,
        authorName: widget.authorName,
      );
      debugPrint('🟢 [NarrationPlayerScreen] Player configured.');
      
      if (mounted) {
        setState(() => _isPlaying = true);
        _rotationController.repeat();
      }
    }
  }

  Future<void> _checkLikeStatus() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    try {
      final doc = await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('likes')
          .doc(uid)
          .get();
      if (mounted) setState(() => _isLiked = doc.exists);
    } catch (e) {
      debugPrint("Like check error: $e");
    }
  }

  Future<void> _checkDownloadStatus() async {
    final path = await _podcastService.getOfflinePath(widget.narration.id);
    if (mounted) setState(() => _isDownloaded = path != null);
  }

  void _loadBookmarks() {
    _bookmarkSubscription = _podcastService
        .streamBookmarks(widget.narration.id)
        .listen((bookmarks) {
          if (mounted) setState(() => _bookmarks = bookmarks);
        });
  }

  Future<void> _loadTimestamps() async {
    // Load timestamps from narration document
    // These would be saved during recording
    setState(() {
      _timestamps = widget.narration.soundEffects
          .map((e) => ScriptTimestamp(
                paragraphIndex: 0,
                startTime: Duration(milliseconds: e.startTimeMs),
                text: '',
              ))
          .toList();
    });
  }

  void _togglePlay() {
    HapticFeedback.mediumImpact();
    final notifier = ref.read(globalAudioPlayerProvider.notifier);
    
    if (_isPlaying) {
      notifier.pause();
      _rotationController.stop();
    } else {
      notifier.resume();
      _rotationController.repeat();
    }
    // State update will come from listener
  }

  void _seekTo(double value) {
    final position = Duration(milliseconds: value.toInt());
    ref.read(globalAudioPlayerProvider.notifier).seekTo(position);
  }

  void _skip(int seconds) {
    HapticFeedback.lightImpact();
    ref.read(globalAudioPlayerProvider.notifier).skip(seconds);
  }

  String _formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return hours > 0 ? '$hours:$minutes:$seconds' : '$minutes:$seconds';
  }

  void _changeSpeed() {
    final speeds = [1.0, 1.25, 1.5, 2.0, 0.5];
    final currentIndex = speeds.indexOf(_playbackSpeed);
    final nextIndex = (currentIndex + 1) % speeds.length;
    final newSpeed = speeds[nextIndex];

    ref.read(globalAudioPlayerProvider.notifier).setSpeed(newSpeed);
  }

  void _toggleLike() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    
    HapticFeedback.mediumImpact();
    setState(() => _isLiked = !_isLiked);

    final ref = FirebaseFirestore.instance.collection('stories').doc(widget.storyId);
    final likeRef = ref.collection('likes').doc(uid);

    if (_isLiked) {
      await likeRef.set({'likedAt': FieldValue.serverTimestamp()});
      ref.update({'stats.likes': FieldValue.increment(1)});
    } else {
      await likeRef.delete();
      ref.update({'stats.likes': FieldValue.increment(-1)});
    }
  }
  
  void _toggleLibrary() {
    ref.read(storyDetailsProvider(widget.storyId).notifier).toggleLibrary(
      widget.storyTitle, 
      widget.coverUrl
    ).then((_) {
      if (!mounted) return;
      final isInLib = ref.read(storyDetailsProvider(widget.storyId)).isInLibrary;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(isInLib 
              ? (AppLocalizations.of(context)!.addedToLibrary) 
              : (AppLocalizations.of(context)!.removedFromLibrary)),
          duration: const Duration(seconds: 1),
          backgroundColor: isInLib ? Colors.green : Colors.grey,
        ) 
      );
    });
  }

  Future<void> _submitComment(TextEditingController commentCtrl) async {
    final text = commentCtrl.text.trim();
    if (text.isEmpty) return;
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    final l10n = AppLocalizations.of(context)!;

    try {
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();
      final userData = userDoc.data() ?? {};
      final commentData = {
        'text': text,
        'userId': user.uid,
        'userName': userData['name'] ?? user.displayName ?? l10n.userColumn,
        'userPic': userData['profilePic'] ?? '',
        'createdAt': FieldValue.serverTimestamp(),
      };

      final storyRef = FirebaseFirestore.instance.collection('stories').doc(widget.storyId);
      final chapterRef = storyRef.collection('chapters').doc(widget.chapterId);
      final commentId = chapterRef.collection('comments').doc().id;

      await chapterRef.collection('comments').doc(commentId).set(commentData);
      await storyRef.collection('comments').doc(commentId).set({
        ...commentData,
        'chapterId': widget.chapterId,
        'chapterTitle': widget.chapterTitle,
      });
      await chapterRef.update({'comments': FieldValue.increment(1)});
      await storyRef.update({'stats.comments': FieldValue.increment(1)});

      commentCtrl.clear();
    } catch (e) {
      debugPrint('Narration comment submit error: $e');
    }
  }

  void _showComments() {
    final commentCtrl = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => CommentsBottomSheet(
        storyId: widget.storyId,
        chapterId: widget.chapterId,
        controller: commentCtrl,
        onSubmit: () => _submitComment(commentCtrl),
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) => commentCtrl.dispose());
    });
  }

  Future<void> _addBookmark() async {
    final l10n = AppLocalizations.of(context)!;
    HapticFeedback.mediumImpact();
    
    await _podcastService.addBookmark(
      narrationId: widget.narration.id,
      storyId: widget.storyId,
      chapterId: widget.chapterId,
      position: _position,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.bookmark_added, color: Colors.white),
            const SizedBox(width: 8),
            Text('${l10n.addBookmark}: ${_formatDuration(_position)}'),
          ],
        ),
        backgroundColor: Colors.orangeAccent,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showBookmarks() {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1E24),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.bookmarks,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            if (_bookmarks.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Text(
                    l10n.noBookmarks,
                    style: const TextStyle(color: Colors.white54),
                  ),
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                itemCount: _bookmarks.length,
                itemBuilder: (context, index) {
                  final bookmark = _bookmarks[index];
                  return ListTile(
                    leading: const Icon(Icons.bookmark, color: Colors.orangeAccent),
                    title: Text(
                      bookmark.formattedPosition,
                      style: GoogleFonts.robotoMono(color: Colors.white),
                    ),
                    subtitle: bookmark.note.isNotEmpty
                        ? Text(bookmark.note, style: const TextStyle(color: Colors.white54))
                        : null,
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.white38),
                      onPressed: () {
                        _podcastService.deleteBookmark(bookmark.id);
                        Navigator.pop(context);
                      },
                    ),
                    onTap: () {
                      _seekTo(bookmark.position.inMilliseconds.toDouble());
                      Navigator.pop(context);
                    },
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _downloadNarration() async {
    final l10n = AppLocalizations.of(context)!;
    
    if (_isDownloaded) {
        final l10n = AppLocalizations.of(context)!;
      // Show delete confirmation
      final confirm = await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(
          backgroundColor: const Color(0xFF1E1E24),
          title: Text(l10n.deleteDownload, style: const TextStyle(color: Colors.white)),
          content: Text(l10n.deleteDownloadConfirm, 
              style: const TextStyle(color: Colors.white70)),
          actions: [
            TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l10n.cancel)),
            TextButton(
              onPressed: () => Navigator.pop(c, true), 
              child: Text(l10n.delete, style: const TextStyle(color: Colors.red)),
            ),
          ],
        ),
      );
      
      if (confirm == true) {
        await _podcastService.deleteDownload(widget.narration.id);
        setState(() => _isDownloaded = false);
      }
      return;
    }
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.downloading)),
    );
    
    final path = await _podcastService.downloadNarration(
      narrationId: widget.narration.id,
      audioUrl: widget.narration.audioUrl,
      storyId: widget.storyId,
      chapterId: widget.chapterId,
    );
    
    if (path != null && mounted) {
        final l10n = AppLocalizations.of(context)!;
      setState(() => _isDownloaded = true);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.downloadComplete),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  void _shareAtTime() {
    final l10n = AppLocalizations.of(context)!;
    final link = _podcastService.generateShareLink(
      storyId: widget.storyId,
      chapterId: widget.chapterId,
      narrationId: widget.narration.id,
      timestamp: _position,
    );
    
    SharePlus.instance.share(
      ShareParams(
        text: l10n.narrationShareAtPosition(
          widget.storyTitle,
          widget.chapterTitle,
          _formatDuration(_position),
          link,
        ),
        subject: widget.storyTitle,
      ),
    );
  }

  void _showSleepTimer() {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1E1E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (c) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.sleepTimer, style: GoogleFonts.poppins(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ...[5, 10, 15, 30, 45, 60].map((min) => ListTile(
              title: Text('$min ${l10n.minutes}', style: const TextStyle(color: Colors.white)),
              onTap: () {
                _sleepTimer?.cancel();
                setState(() => _sleepTimerMinutes = min);
                Navigator.pop(context);
                _sleepTimer = Timer(Duration(minutes: min), () {
                  if (mounted) { 
                    ref.read(globalAudioPlayerProvider.notifier).pause(); 
                    setState(() { _isPlaying = false; _sleepTimerMinutes = null; }); 
                  }
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.sleepTimerMinutesSet(min))),
                );
              },
              trailing: _sleepTimerMinutes == min ? const Icon(Icons.check, color: Colors.orange) : null,
            )),
            if (_sleepTimerMinutes != null)
              ListTile(
                title: Text(l10n.cancel, style: const TextStyle(color: Colors.redAccent)),
                onTap: () {
                  _sleepTimer?.cancel();
                  setState(() => _sleepTimerMinutes = null);
                  Navigator.pop(context);
                },
              ),
          ],
        ),
      ),
    );
  }

  void _onWordTap(String word) {
    // Show word definition or search
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (c) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E24),
        title: Text(word, style: GoogleFonts.lora(color: Colors.white, fontSize: 24)),
        content: Text(l10n.searchWord, style: const TextStyle(color: Colors.white70)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c), child: Text(l10n.close)),
        ],
      ),
    );
  }

  double _dragOffset = 0.0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final size = MediaQuery.of(context).size;
    final storyState = ref.watch(storyDetailsProvider(widget.storyId));
    
    // Calculate scale and opacity based on drag offset
    final double dragPercentage = (_dragOffset / (size.height * 0.5)).clamp(0.0, 1.0);
    final double scale = 1.0 - (dragPercentage * 0.15); // Scales down to 0.85
    final double opacity = 1.0 - (dragPercentage * 0.4);
    final double borderRadius = dragPercentage * 32.0; 

    // Performance Hack: Disable blur during intensive drag
    final bool isDragging = _dragOffset > 0;

    // Listen to global player state changes
    ref.listen(globalAudioPlayerProvider, (prev, next) {
      if (next.currentNarration?.id == widget.narration.id) {
          final l10n = AppLocalizations.of(context)!;
        if (mounted) {
           if (_isPlaying != next.isPlaying) {
             setState(() => _isPlaying = next.isPlaying);
             if (_isPlaying) {
               _rotationController.repeat();
             } else {
               _rotationController.stop();
             }
           }
           if (_position != next.position) {
             setState(() => _position = next.position);
           }
           if (_duration != next.duration) {
             setState(() => _duration = next.duration);
           }
           if (next.error != null && next.error!.isNotEmpty) {
             ScaffoldMessenger.of(context).showSnackBar(
               SnackBar(content: Text(l10n.hataNexterror), backgroundColor: Colors.red),
             );
           }
        }
      }
    });
    
    return Scaffold(
      backgroundColor: Colors.transparent, // Crucial for showing previous screen
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onVerticalDragUpdate: (details) {
          if (details.delta.dy > 0 || _dragOffset > 0) {
            setState(() {
              _dragOffset += details.delta.dy;
              if (_dragOffset < 0) _dragOffset = 0;
            });
          }
        },
        onVerticalDragEnd: (details) {
          if (_dragOffset > size.height * 0.2 || (details.primaryVelocity ?? 0) > 600) {
            Navigator.of(context).pop();
          } else {
            // Smoothly snap back
            setState(() => _dragOffset = 0);
          }
        },
        child: AnimatedContainer(
          duration: _dragOffset == 0 ? const Duration(milliseconds: 300) : Duration.zero,
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(0, _dragOffset, 0)
            ..scaleByDouble(scale, scale, 1.0, 1.0),
          transformAlignment: Alignment.topCenter,
          child: RepaintBoundary(
            child: Opacity(
              opacity: opacity,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(borderRadius),
                child: Stack(
                  children: [
                    // Obsidian Studio Background
                    Positioned.fill(
                      child: Container(color: FolioTokens.dark.bgCanvas),
                    ),

                    if (widget.coverUrl.isNotEmpty && !isDragging)
                      Positioned.fill(
                        child: Opacity(
                          opacity: 0.12,
                          child: CodexCachedImage(
                            imageUrl: widget.coverUrl,
                            fit: BoxFit.cover,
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
                              FolioTokens.dark.bgCanvas.withValues(alpha: 0.65),
                              FolioTokens.dark.bgCanvas.withValues(alpha: 0.94),
                            ],
                          ),
                        ),
                      ),
                    ),

                    SafeArea(
                      child: Column(
                        children: [
                          _buildTopBar(l10n),
                          Expanded(
                            child: PageView(
                              controller: _pageController,
                              onPageChanged: (i) =>
                                  setState(() => _currentPage = i),
                              children: [
                                _buildAlbumArtPage(size),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16),
                                  child: KaraokeScriptView(
                                    content: widget.chapterContent,
                                    currentPosition: _position,
                                    totalDuration: _duration,
                                    timestamps: _timestamps,
                                    onWordTap: _onWordTap,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [0, 1].map((i) {
                              final active = _currentPage == i;
                              return AnimatedContainer(
                                duration: const Duration(milliseconds: 220),
                                width: active ? 26 : 8,
                                height: 6,
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 4),
                                decoration: BoxDecoration(
                                  color: active
                                      ? FolioTokens.dark.signalCoral
                                      : FolioTokens.dark.borderSubtle,
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 14),
                          if (_currentPage == 0) _buildTitleSection(),
                          const SizedBox(height: 6),
                          _buildControlsContainer(l10n),
                          _buildInteractionBar(l10n, storyState),
                          const SizedBox(height: 8),
                        ],
                      ),
                    ),

                    if (_showEqualizer)
                      Positioned.fill(
                        child: GestureDetector(
                          onTap: () => setState(() => _showEqualizer = false),
                          child: Container(
                            color: Colors.black54,
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.all(24),
                                child: EqualizerPanel(
                                  initialBass: _bass,
                                  initialTreble: _treble,
                                  onChanged: (bass, treble) {
                                    setState(() {
                                      _bass = bass;
                                      _treble = treble;
                                    });
                                  },
                                  onClose: () =>
                                      setState(() => _showEqualizer = false),
                                ),
                              ),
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
    );
  }

  Widget _buildTopBar(AppLocalizations l10n) {
    final t = FolioTokens.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          FolioIconButton(
            icon: Icons.keyboard_arrow_down_rounded,
            onPressed: () => Navigator.pop(context),
            size: 40,
            backgroundColor: t.surfaceCard,
            iconColor: t.inkPrimary,
          ),
          // Nocturnal Literary Segmented Mode Switcher: Listen <-> Read Along
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: t.surfaceCard,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: t.borderSubtle, width: FolioMetrics.hairline),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _modePill(
                  t: t,
                  icon: Icons.headphones_rounded,
                  label: l10n.audioV2ListenMode,
                  active: _currentPage == 0,
                  onTap: () => _pageController.animateToPage(
                    0,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOutCubic,
                  ),
                ),
                _modePill(
                  t: t,
                  icon: Icons.menu_book_rounded,
                  label: l10n.audioV2ReadAlongMode,
                  active: _currentPage == 1,
                  onTap: () => _pageController.animateToPage(
                    1,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOutCubic,
                  ),
                ),
              ],
            ),
          ),
          FolioIconButton(
            icon: Icons.more_vert_rounded,
            onPressed: () => _showMoreOptions(l10n),
            size: 40,
            backgroundColor: t.surfaceCard,
            iconColor: t.inkPrimary,
          ),
        ],
      ),
    );
  }

  Widget _modePill({
    required FolioTokens t,
    required IconData icon,
    required String label,
    required bool active,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
        decoration: BoxDecoration(
          color: active ? t.signalCoral : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: active ? Colors.white : t.inkSecondary),
            const SizedBox(width: 5),
            Text(
              label,
              style: FolioTypography.mono(
                fontSize: 10.5,
                color: active ? Colors.white : t.inkSecondary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showMoreOptions(AppLocalizations l10n) {
    final l10n = AppLocalizations.of(context)!;
    final t = FolioTokens.dark;
    showModalBottomSheet(
      context: context,
      backgroundColor: t.surfaceCard,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(
            top: Radius.circular(FolioMetrics.outerRadius)),
        side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      builder: (c) => Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 4,
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: t.borderSubtle,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            ListTile(
              leading: Icon(Icons.equalizer, color: t.signalCoral),
              title: Text(l10n.equalizer,
                  style: FolioTypography.body(color: t.inkPrimary)),
              onTap: () {
                Navigator.pop(c);
                setState(() => _showEqualizer = true);
              },
            ),
            ListTile(
              leading: Icon(Icons.bookmark_add,
                  color: _bookmarks.isNotEmpty
                      ? t.statusWarning
                      : t.inkSecondary),
              title: Text(l10n.addBookmark,
                  style: FolioTypography.body(color: t.inkPrimary)),
              onTap: () {
                Navigator.pop(c);
                _addBookmark();
              },
            ),
            ListTile(
              leading: Icon(Icons.bookmarks,
                  color: _bookmarks.isNotEmpty
                      ? t.signalCoral
                      : t.inkSecondary),
              title: Text(l10n.bookmarks,
                  style: FolioTypography.body(color: t.inkPrimary)),
              trailing: _bookmarks.isNotEmpty
                  ? FolioMonoBadge(
                      label: '${_bookmarks.length}',
                      backgroundColor: t.signalCoral,
                      textColor: Colors.white,
                    )
                  : null,
              onTap: () {
                Navigator.pop(c);
                _showBookmarks();
              },
            ),
            ListTile(
              leading: Icon(
                _isDownloaded ? Icons.download_done : Icons.download_outlined,
                color: _isDownloaded ? t.statusSuccess : t.inkSecondary,
              ),
              title: Text(
                _isDownloaded ? l10n.downloaded : l10n.downloadForOffline,
                style: FolioTypography.body(color: t.inkPrimary),
              ),
              onTap: () {
                Navigator.pop(c);
                _downloadNarration();
              },
            ),
            ListTile(
              leading: Icon(Icons.share, color: t.inkSecondary),
              title: Text(l10n.shareAtTime,
                  style: FolioTypography.body(color: t.inkPrimary)),
              subtitle: Text(_formatDuration(_position),
                  style: FolioTypography.mono(color: t.inkMuted)),
              onTap: () {
                Navigator.pop(c);
                _shareAtTime();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAlbumArtPage(Size size) {
    final t = FolioTokens.dark;
    final artSize = (size.width * 0.64).clamp(190.0, 275.0);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              // Nocturnal Literary Warm Amber/Coral Chiaroscuro Aura
              AnimatedContainer(
                duration: const Duration(milliseconds: 450),
                width: artSize + (_isPlaying ? 26 : 10),
                height: artSize + (_isPlaying ? 26 : 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: [
                    BoxShadow(
                      color: t.signalCoral
                          .withValues(alpha: _isPlaying ? 0.36 : 0.14),
                      blurRadius: _isPlaying ? 46 : 22,
                      spreadRadius: _isPlaying ? 4 : 0,
                    ),
                  ],
                ),
              ),
              Hero(
                tag: 'mini_player_cover',
                child: Container(
                  width: artSize,
                  height: artSize,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(26),
                    border: Border.all(
                      color: _isPlaying
                          ? t.signalCoral.withValues(alpha: 0.75)
                          : t.borderSubtle,
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.55),
                        blurRadius: 28,
                        offset: const Offset(0, 14),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: CodexCachedImage(
                      imageUrl: widget.coverUrl,
                      width: artSize,
                      height: artSize,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          // Acoustic Studio Ribbon Indicator synced to playback state
          AnimatedBuilder(
            animation: _rotationController,
            builder: (_, __) {
              const barCount = 18;
              return SizedBox(
                height: 22,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(barCount, (i) {
                    final wave = _isPlaying
                        ? (0.28 +
                            0.72 *
                                ((math.sin((_rotationController.value * 28) +
                                            i * 0.75) +
                                        1) /
                                    2))
                        : 0.22;
                    return Container(
                      width: 3,
                      height: (wave * 20).clamp(4.0, 20.0),
                      margin: const EdgeInsets.symmetric(horizontal: 2.2),
                      decoration: BoxDecoration(
                        color: _isPlaying
                            ? t.signalCoral.withValues(alpha: 0.55 + wave * 0.45)
                            : t.borderSubtle,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    );
                  }),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTitleSection() {
    final t = FolioTokens.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Text(
            widget.chapterTitle,
            style: FolioTypography.display(fontSize: 22, color: t.inkPrimary),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            widget.authorName,
            style: FolioTypography.mono(
              color: t.inkSecondary,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlsContainer(AppLocalizations l10n) {
    final t = FolioTokens.dark;
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
        border: Border.all(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      child: Column(
        children: [
          _buildProgressBar(),
          const SizedBox(height: 18),
          _buildControls(),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    final l10n = AppLocalizations.of(context)!;
    final t = FolioTokens.dark;
    return Column(
      children: [
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: t.signalCoral,
            inactiveTrackColor: t.surfaceElevated,
            thumbColor: t.inkPrimary,
            trackHeight: 4,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
          ),
          child: Slider(
            value: _position.inMilliseconds
                .toDouble()
                .clamp(0, _duration.inMilliseconds.toDouble()),
            min: 0,
            max: _duration.inMilliseconds.toDouble() > 0
                ? _duration.inMilliseconds.toDouble()
                : 1.0,
            onChanged: _seekTo,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _formatDuration(_position),
              style: FolioTypography.mono(color: t.inkSecondary),
            ),
            if (_sleepTimerMinutes != null)
              FolioMonoBadge(
                label: l10n.sleepTimerDk(_sleepTimerMinutes ?? 0),
                icon: Icons.timer_rounded,
                backgroundColor: t.signalCoral.withValues(alpha: 0.16),
                textColor: t.signalCoral,
              ),
            Text(
              _formatDuration(_duration),
              style: FolioTypography.mono(color: t.inkSecondary),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildControls() {
    final t = FolioTokens.dark;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        GestureDetector(
          onTap: () {
            HapticFeedback.selectionClick();
            _changeSpeed();
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
            decoration: BoxDecoration(
              color: t.surfaceElevated,
              borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
              border: Border.all(
                  color: t.borderSubtle, width: FolioMetrics.hairline),
            ),
            child: Text(
              "${_playbackSpeed}x",
              style: FolioTypography.mono(
                fontSize: 12,
                color: t.inkPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        IconButton(
          onPressed: () {
            HapticFeedback.lightImpact();
            _skip(-10);
          },
          icon: Icon(Icons.replay_10, color: t.inkPrimary, size: 30),
        ),
        GestureDetector(
          onTap: () {
            HapticFeedback.mediumImpact();
            _togglePlay();
          },
          child: Container(
            width: 68,
            height: 68,
            decoration: BoxDecoration(
              color: t.signalCoral,
              borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.25),
                width: FolioMetrics.hairline,
              ),
            ),
            child: Icon(
              _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
              size: 40,
              color: Colors.white,
            ),
          ),
        ),
        IconButton(
          onPressed: () {
            HapticFeedback.lightImpact();
            _skip(30);
          },
          icon: Icon(Icons.forward_30, color: t.inkPrimary, size: 30),
        ),
        IconButton(
          onPressed: () {
            HapticFeedback.selectionClick();
            _showSleepTimer();
          },
          icon: Icon(
            Icons.timer_outlined,
            color: _sleepTimerMinutes != null ? t.signalCoral : t.inkPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildInteractionBar(
      AppLocalizations l10n, StoryDetailsState storyState) {
    final l10n = AppLocalizations.of(context)!;
    final t = FolioTokens.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildIconBtn(
            _isLiked ? Icons.favorite : Icons.favorite_border,
            l10n.likeVerb,
            _toggleLike,
            _isLiked ? t.signalCoral : t.inkPrimary,
          ),
          _buildIconBtn(Icons.chat_bubble_outline, l10n.comments,
              _showComments, t.inkPrimary),
          _buildIconBtn(
            storyState.isInLibrary ? Icons.bookmark : Icons.bookmark_border,
            l10n.save,
            _toggleLibrary,
            storyState.isInLibrary ? t.statusSuccess : t.inkPrimary,
          ),
          _buildIconBtn(
              Icons.share_outlined, l10n.share, _shareAtTime, t.inkPrimary),
        ],
      ),
    );
  }

  Widget _buildIconBtn(
      IconData icon, String label, VoidCallback onTap, Color color) {
    final t = FolioTokens.dark;
    return InkWell(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 4),
            Text(
              label,
              style: FolioTypography.mono(fontSize: 10, color: t.inkMuted),
            ),
          ],
        ),
      ),
    );
  }
}
