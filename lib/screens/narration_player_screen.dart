import 'dart:async';
import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:share_plus/share_plus.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../services/podcast_service.dart';
import '../providers/story_provider.dart';
import '../providers/audio_player_provider.dart';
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
  late AnimationController _pulseController;
  late AnimationController _colorController;
  
  // Streams
  StreamSubscription<Duration>? _positionSubscription;
  StreamSubscription<Duration?>? _durationSubscription;

  // Waveform colors that change with audio
  List<Color> _gradientColors = [const Color(0xFF1A1A2E), const Color(0xFF252540)];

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
    
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true);
    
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
    _pulseController.dispose();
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

  void _updateGradientColors() {
    // Create dynamic gradient based on playback progress
    final progress = _duration.inMilliseconds > 0 
        ? _position.inMilliseconds / _duration.inMilliseconds 
        : 0.0;
    
    // Shift hue based on progress
    final baseHue = 250 + (progress * 60); // Purple to blue range
    setState(() {
      _gradientColors = [
        HSLColor.fromAHSL(1.0, baseHue % 360, 0.3, 0.12).toColor(),
        HSLColor.fromAHSL(1.0, (baseHue + 30) % 360, 0.4, 0.18).toColor(),
      ];
    });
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

  void _showComments() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.75,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (_, controller) => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: CommentsBottomSheet(
            storyId: widget.storyId,
            chapterId: widget.chapterId,
            controller: TextEditingController(),
            onSubmit: () {}, 
          ),
        ),
      ),
    );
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
    final link = _podcastService.generateShareLink(
      storyId: widget.storyId,
      chapterId: widget.chapterId,
      narrationId: widget.narration.id,
      timestamp: _position,
    );
    
    Share.share(
      '${widget.storyTitle} - ${widget.chapterTitle}\n${_formatDuration(_position)} dakikasından dinle:\n$link',
      subject: widget.storyTitle,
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
                  SnackBar(content: Text("$min ${l10n.minutes} sonra duracak.")),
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
             if (_isPlaying) _rotationController.repeat(); else _rotationController.stop();
           }
           if (_position != next.position) {
             setState(() => _position = next.position);
             _updateGradientColors();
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
          transform: Matrix4.translationValues(0, _dragOffset, 0)..scale(scale),
          transformAlignment: Alignment.topCenter,
          child: RepaintBoundary(
            child: Opacity(
              opacity: opacity,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(borderRadius),
                child: Stack(
                  children: [
                    // Dynamic gradient background
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              _gradientColors[0],
                              _gradientColors[1],
                              const Color(0xFF0F0F13),
                            ],
                          ),
                        ),
                      ),
                    ),
                    
                    // Blurred cover background - OPTIMIZED: Disable during drag
                    if (widget.coverUrl.isNotEmpty && !isDragging)
                      Positioned.fill(
                        child: Opacity(
                          opacity: 0.1,
                          child: ImageFiltered(
                            imageFilter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
                            child: CachedNetworkImage(
                              imageUrl: widget.coverUrl,
                              fit: BoxFit.cover,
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
                              onPageChanged: (i) => setState(() => _currentPage = i),
                              children: [
                                _buildAlbumArtPage(size),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16),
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
                            children: [0, 1].map((i) => Container(
                              width: _currentPage == i ? 24 : 8,
                              height: 8,
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              decoration: BoxDecoration(
                                color: _currentPage == i ? Colors.orangeAccent : Colors.white24,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            )).toList(),
                          ),
                          const SizedBox(height: 16),
                          if (_currentPage == 0) _buildTitleSection(),
                          const SizedBox(height: 8),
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
                                  onClose: () => setState(() => _showEqualizer = false),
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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white70, size: 32),
            onPressed: () => Navigator.pop(context),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white10,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              _currentPage == 0 ? "NOW PLAYING" : "SCRIPT VIEW",
              style: GoogleFonts.montserrat(color: Colors.white38, fontSize: 10, letterSpacing: 2),
            ),
          ),
          Row(
            children: [
              IconButton(
                icon: Icon(
                  _currentPage == 0 ? Icons.text_snippet_outlined : Icons.album_outlined, 
                  color: Colors.white70,
                ),
                onPressed: () {
                  _pageController.animateToPage(
                    _currentPage == 0 ? 1 : 0, 
                    duration: const Duration(milliseconds: 400), 
                    curve: Curves.easeInOut,
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.more_vert, color: Colors.white70),
                onPressed: () => _showMoreOptions(l10n),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showMoreOptions(AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1E24),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (c) => Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.equalizer, color: Colors.orangeAccent),
              title: Text(l10n.equalizer, style: const TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(c);
                setState(() => _showEqualizer = true);
              },
            ),
            ListTile(
              leading: Icon(Icons.bookmark_add, color: _bookmarks.isNotEmpty ? Colors.amber : Colors.white54),
              title: Text(l10n.addBookmark, style: const TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(c);
                _addBookmark();
              },
            ),
            ListTile(
              leading: Icon(Icons.bookmarks, color: _bookmarks.isNotEmpty ? Colors.orangeAccent : Colors.white54),
              title: Text(l10n.bookmarks, style: const TextStyle(color: Colors.white)),
              trailing: _bookmarks.isNotEmpty 
                  ? Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(color: Colors.orangeAccent, shape: BoxShape.circle),
                      child: Text('${_bookmarks.length}', style: const TextStyle(color: Colors.white, fontSize: 10)),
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
                color: _isDownloaded ? Colors.green : Colors.white54,
              ),
              title: Text(
                _isDownloaded 
                    ? (l10n.downloaded) 
                    : (l10n.downloadForOffline),
                style: const TextStyle(color: Colors.white),
              ),
              onTap: () {
                Navigator.pop(c);
                _downloadNarration();
              },
            ),
            ListTile(
              leading: const Icon(Icons.share, color: Colors.white54),
              title: Text(l10n.shareAtTime, style: const TextStyle(color: Colors.white)),
              subtitle: Text(_formatDuration(_position), style: const TextStyle(color: Colors.white38, fontSize: 12)),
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
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Vinyl with glow effect
          AnimatedBuilder(
            animation: Listenable.merge([_rotationController, _pulseController]),
            child: Container(
              width: size.width * 0.75,
              height: size.width * 0.75,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: Colors.black45, blurRadius: 30, offset: const Offset(0, 15)),
                  BoxShadow(
                    color: Colors.orange.withValues(alpha: 0.3 + _pulseController.value * 0.2), 
                    blurRadius: 50 + _pulseController.value * 20, 
                    spreadRadius: -10,
                  ),
                ],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Vinyl disc
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [const Color(0xFF2A2A2A), const Color(0xFF000000)], 
                        stops: const [0.95, 1.0],
                      ),
                    ),
                  ),
                  // Vinyl grooves
                  ...List.generate(5, (i) => Container(
                    width: size.width * (0.7 - i * 0.1),
                    height: size.width * (0.7 - i * 0.1),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white.withValues(alpha: 0.03), width: 1),
                    ),
                  )),
                  // Cover art
                  Hero(
                    tag: 'mini_player_cover',
                    child: ClipOval(
                      child: CachedNetworkImage(
                        imageUrl: widget.coverUrl,
                        width: size.width * 0.4,
                        height: size.width * 0.4,
                        fit: BoxFit.cover,
                        placeholder: (_, __) => Container(color: Colors.grey[800]),
                        errorWidget: (_, __, ___) => Container(
                          color: Colors.grey[800],
                          child: const Icon(Icons.music_note, color: Colors.white38, size: 48),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            builder: (context, child) => Transform.rotate(
              angle: _rotationController.value * 2 * math.pi, 
              child: child,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitleSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Text(
            widget.chapterTitle, 
            style: GoogleFonts.poppins(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(widget.authorName, style: TextStyle(color: Colors.white.withValues(alpha: 0.6))),
        ],
      ),
    );
  }

  Widget _buildControlsContainer(AppLocalizations l10n) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 20, spreadRadius: 5)],
      ),
      child: Column(
        children: [
          // Gradient Progress Bar
          _buildProgressBar(),
          const SizedBox(height: 20),
          
          // Play Controls
          _buildControls(),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
      final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: Colors.orangeAccent,
            inactiveTrackColor: Colors.white12,
            thumbColor: Colors.white,
            trackHeight: 4,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 16),
          ),
          child: Slider(
            value: _position.inMilliseconds.toDouble().clamp(0, _duration.inMilliseconds.toDouble()),
            min: 0,
            max: _duration.inMilliseconds.toDouble(),
            onChanged: _seekTo,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(_formatDuration(_position), style: GoogleFonts.robotoMono(color: Colors.white54, fontSize: 11)),
            if (_sleepTimerMinutes != null)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.timer, color: Colors.orange, size: 12),
                    const SizedBox(width: 4),
                    Text(l10n.sleepTimerDk(_sleepTimerMinutes ?? 0), style: const TextStyle(color: Colors.orange, fontSize: 10)),
                  ],
                ),
              ),
            Text(_formatDuration(_duration), style: GoogleFonts.robotoMono(color: Colors.white54, fontSize: 11)),
          ],
        ),
      ],
    );
  }

  Widget _buildControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // Speed
        GestureDetector(
          onTap: _changeSpeed,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              "${_playbackSpeed}x", 
              style: GoogleFonts.robotoMono(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
            ),
          ),
        ),
        
        // Skip back
        IconButton(
          onPressed: () => _skip(-10), 
          icon: const Icon(Icons.replay_10, color: Colors.white, size: 32),
        ),
        
        // Play/Pause
        GestureDetector(
          onTap: _togglePlay,
          child: Container(
            width: 72, 
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle, 
              gradient: const LinearGradient(
                colors: [Colors.orangeAccent, Colors.orangeAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [BoxShadow(color: Colors.orange.withValues(alpha: 0.5), blurRadius: 20)],
            ),
            child: Icon(_isPlaying ? Icons.pause : Icons.play_arrow_rounded, size: 42, color: Colors.white),
          ),
        ),
        
        // Skip forward
        IconButton(
          onPressed: () => _skip(30), 
          icon: const Icon(Icons.forward_30, color: Colors.white, size: 32),
        ),
        
        // Sleep timer
        IconButton(
          onPressed: _showSleepTimer, 
          icon: Icon(
            Icons.timer_outlined, 
            color: _sleepTimerMinutes != null ? Colors.orange : Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildInteractionBar(AppLocalizations l10n, StoryDetailsState storyState) {
      final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildIconBtn(
            _isLiked ? Icons.favorite : Icons.favorite_border, 
            l10n.likeVerb, 
            _toggleLike, 
            _isLiked ? Colors.redAccent : Colors.white,
          ),
          _buildIconBtn(Icons.chat_bubble_outline, l10n.comments, _showComments, Colors.white),
          _buildIconBtn(
            storyState.isInLibrary ? Icons.bookmark : Icons.bookmark_border, 
            l10n.save, 
            _toggleLibrary, 
            storyState.isInLibrary ? Colors.greenAccent : Colors.white,
          ),
          _buildIconBtn(Icons.share_outlined, l10n.share, _shareAtTime, Colors.white),
        ],
      ),
    );
  }

  Widget _buildIconBtn(IconData icon, String label, VoidCallback onTap, Color color) {
    return InkWell(
      onTap: () { HapticFeedback.lightImpact(); onTap(); },
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          children: [
            Icon(icon, color: color, size: 26), 
            const SizedBox(height: 4), 
            Text(label, style: const TextStyle(color: Colors.white54, fontSize: 10)),
          ],
        ),
      ),
    );
  }
}
