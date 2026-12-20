import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:just_audio/just_audio.dart';
import '../services/podcast_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

part 'audio_player_provider.g.dart';

/// Global audio player state for mini player and full player
class AudioPlayerState {
  final Narration? currentNarration;
  final String? storyTitle;
  final String? chapterTitle;
  final String? coverUrl;
  final String? authorName;
  final String? storyId;
  final String? chapterId;
  final int? chapterIndex;
  final String? authorId;
  final String? chapterContent;
  final bool isPlaying;
  final bool isLoading;
  final Duration position;
  final Duration duration;
  final double playbackSpeed;
  final bool isActive;
  final String? error;

  const AudioPlayerState({
    this.currentNarration,
    this.storyTitle,
    this.chapterTitle,
    this.coverUrl,
    this.authorName,
    this.storyId,
    this.chapterId,
    this.chapterIndex,
    this.authorId,
    this.chapterContent,
    this.isPlaying = false,
    this.isLoading = false,
    this.position = Duration.zero,
    this.duration = Duration.zero,
    this.playbackSpeed = 1.0,
    this.isActive = false,
    this.error,
  });

  AudioPlayerState copyWith({
    Narration? currentNarration,
    String? storyTitle,
    String? chapterTitle,
    String? coverUrl,
    String? authorName,
    String? storyId,
    String? chapterId,
    int? chapterIndex,
    String? authorId,
    String? chapterContent,
    bool? isPlaying,
    bool? isLoading,
    Duration? position,
    Duration? duration,
    double? playbackSpeed,
    bool? isActive,
    String? error,
  }) {
    return AudioPlayerState(
      currentNarration: currentNarration ?? this.currentNarration,
      storyTitle: storyTitle ?? this.storyTitle,
      chapterTitle: chapterTitle ?? this.chapterTitle,
      coverUrl: coverUrl ?? this.coverUrl,
      authorName: authorName ?? this.authorName,
      storyId: storyId ?? this.storyId,
      chapterId: chapterId ?? this.chapterId,
      chapterIndex: chapterIndex ?? this.chapterIndex,
      authorId: authorId ?? this.authorId,
      chapterContent: chapterContent ?? this.chapterContent,
      isPlaying: isPlaying ?? this.isPlaying,
      isLoading: isLoading ?? this.isLoading,
      position: position ?? this.position,
      duration: duration ?? this.duration,
      playbackSpeed: playbackSpeed ?? this.playbackSpeed,
      isActive: isActive ?? this.isActive,
      error: error,
    );
  }

  String get formattedPosition {
    final hours = position.inHours;
    final minutes = position.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = position.inSeconds.remainder(60).toString().padLeft(2, '0');
    return hours > 0 ? '$hours:$minutes:$seconds' : '$minutes:$seconds';
  }

  String get formattedDuration {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return hours > 0 ? '$hours:$minutes:$seconds' : '$minutes:$seconds';
  }

  double get progress {
    if (duration.inMilliseconds == 0) return 0;
    return position.inMilliseconds / duration.inMilliseconds;
  }
}

@Riverpod(keepAlive: true)
class GlobalAudioPlayer extends _$GlobalAudioPlayer {
  AudioPlayer? _player;
  StreamSubscription<Duration>? _positionSubscription;
  StreamSubscription<Duration?>? _durationSubscription;
  StreamSubscription<PlayerState>? _playerStateSubscription;
  StreamSubscription<PlaybackEvent>? _playbackEventSubscription;
  Timer? _progressSaveTimer;
  String? _lastSavedChapterId;
  Duration _lastSavedPosition = Duration.zero;

  @override
  AudioPlayerState build() {
    ref.onDispose(() {
      _progressSaveTimer?.cancel();
      _progressSaveTimer = null;
      _saveProgressToFirestore();
      _positionSubscription?.cancel();
      _durationSubscription?.cancel();
      _playerStateSubscription?.cancel();
      _playbackEventSubscription?.cancel();
      _player?.dispose();
      _player = null;
    });

    return const AudioPlayerState();
  }

  AudioPlayer _ensurePlayer() {
    if (_player != null) return _player!;
    final player = AudioPlayer();
    _player = player;
    _setupListeners(player);
    return player;
  }

  void _setupListeners(AudioPlayer player) {
    _positionSubscription = player.positionStream.listen((pos) {
      state = state.copyWith(position: pos);
    });

    _durationSubscription = player.durationStream.listen((dur) {
      if (dur != null) {
        state = state.copyWith(duration: dur);
      }
    });

    _playerStateSubscription = player.playerStateStream.listen((playerState) {
      state = state.copyWith(
        isPlaying: playerState.playing,
        isLoading: playerState.processingState == ProcessingState.loading ||
            playerState.processingState == ProcessingState.buffering,
      );

      // Handle completion
      if (playerState.processingState == ProcessingState.completed) {
        state = state.copyWith(isPlaying: false, position: Duration.zero);
        _saveProgressToFirestore(isCompleted: true);
      }

      // Manage progress timer
      if (playerState.playing) {
        _startProgressTimer();
      } else {
        _stopProgressTimer();
        _saveProgressToFirestore(); // Save on pause
      }
    });

    // Listen for errors
    _playbackEventSubscription = player.playbackEventStream.listen(
      (event) {},
      onError: (Object e, StackTrace stackTrace) {
        debugPrint('🔴 [GlobalAudioPlayer] Playback Error: $e');
        state = state.copyWith(
            error: e.toString(), isLoading: false, isPlaying: false);
      },
    );
  }

  /// Start playing a narration
  Future<void> play({
    required Narration narration,
    required String storyId,
    required String chapterId,
    int? chapterIndex,
    required String authorId,
    required String chapterContent,
    required String storyTitle,
    required String chapterTitle,
    required String coverUrl,
    required String authorName,
    Duration? initialPosition,
  }) async {
    try {
      final player = _ensurePlayer();

      // If already playing THIS narration, just resume/do nothing
      if (state.currentNarration?.id == narration.id && state.isActive) {
        if (!player.playing) player.play();
        return;
      }

      state = state.copyWith(
        isLoading: true,
        isActive: true,
        currentNarration: narration,
        storyId: storyId,
        chapterId: chapterId,
        chapterIndex: chapterIndex ?? state.chapterIndex,
        authorId: authorId,
        chapterContent: chapterContent,
        storyTitle: storyTitle,
        chapterTitle: chapterTitle,
        coverUrl: coverUrl,
        authorName: authorName,
        error: null,
      );

      debugPrint('🟣 [GlobalAudioPlayer] Loading URL: ${narration.audioUrl}');
      await player.setUrl(narration.audioUrl);

      if (initialPosition != null && initialPosition > Duration.zero) {
        debugPrint('🟡 [GlobalAudioPlayer] Resuming from: $initialPosition');
        await player.seek(initialPosition);
      }

      debugPrint('🟢 [GlobalAudioPlayer] Loaded URL. Starting playback...');
      await player.play();
      debugPrint('🟢 [GlobalAudioPlayer] Playback started.');

      state = state.copyWith(isLoading: false, isPlaying: true);
    } catch (e, stack) {
      debugPrint('🔴 [GlobalAudioPlayer] Error in play(): $e');
      debugPrint(stack.toString());
      state = state.copyWith(
        isLoading: false,
        isPlaying: false,
        error: "Playback failed: ${e.toString()}",
      );
    }
  }

  /// Toggle play/pause
  void togglePlay() {
    final player = _player;
    if (player == null) return;
    if (state.isPlaying) {
      player.pause();
    } else {
      player.play();
    }
  }

  /// Pause playback
  void pause() {
    _player?.pause();
  }

  /// Resume playback
  void resume() {
    _player?.play();
  }

  /// Stop playback and hide mini player
  void stop() {
    _player?.stop();
    state = const AudioPlayerState();
  }

  /// Seek to position
  void seekTo(Duration position) {
    _player?.seek(position);
  }

  /// Skip forward/backward
  void skip(int seconds) {
    final player = _player;
    if (player == null) return;
    final newPosition = state.position + Duration(seconds: seconds);
    if (newPosition < Duration.zero) {
      player.seek(Duration.zero);
    } else if (newPosition > state.duration) {
      player.seek(state.duration);
    } else {
      player.seek(newPosition);
    }
  }

  /// Change playback speed
  void setSpeed(double speed) {
    _player?.setSpeed(speed);
    state = state.copyWith(playbackSpeed: speed);
  }

  /// Cycle through playback speeds
  void cycleSpeed() {
    final speeds = [1.0, 1.25, 1.5, 2.0, 0.5];
    final currentIndex = speeds.indexOf(state.playbackSpeed);
    final nextIndex = (currentIndex + 1) % speeds.length;
    setSpeed(speeds[nextIndex]);
  }

  /// Check if a specific narration is currently playing
  bool isNarrationPlaying(String narrationId) {
    return state.currentNarration?.id == narrationId && state.isPlaying;
  }

  /// Minimize to mini player (just updates UI state, doesn't affect playback)
  void minimize() {
    // This is called when navigating away from full player
    // Playback continues in background
  }

  /// Expand to full player (navigate to NarrationPlayerScreen)
  void expand() {
    // This is handled by navigation, not here
  }

  void _startProgressTimer() {
    _progressSaveTimer?.cancel();
    // Save periodically every 60s instead of every 5s (pause/seek/completion also save)
    _progressSaveTimer = Timer.periodic(const Duration(seconds: 60), (timer) {
      _saveProgressToFirestore();
    });
  }

  void _stopProgressTimer() {
    _progressSaveTimer?.cancel();
    _progressSaveTimer = null;
  }

  Future<void> _saveProgressToFirestore({bool isCompleted = false}) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null || state.storyId == null || state.chapterId == null) {
      return;
    }

    // Check if significant change or completion
    final currentPos = state.position;
    if (!isCompleted &&
        _lastSavedChapterId == state.chapterId &&
        (currentPos - _lastSavedPosition).inSeconds.abs() < 3) {
      return;
    }

    try {
      final docRef = FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('library')
          .doc(state.storyId);

      await docRef.set({
        'storyId': state.storyId,
        'lastChapterId': state.chapterId,
        if (state.chapterIndex != null) 'lastChapterIndex': state.chapterIndex,
        'lastChapterTitle': state.chapterTitle,
        'readChapters': FieldValue.arrayUnion([state.chapterId]),
        'hasAudio': true,
        'lastAudioPositionMs': isCompleted ? 0 : currentPos.inMilliseconds,
        'lastReadAt': FieldValue.serverTimestamp(),
        'isAudioLast': !isCompleted,
        'title': state.storyTitle,
        'coverUrl': state.coverUrl,
        if (state.authorName != null && state.authorName!.isNotEmpty)
          'authorName': state.authorName,
      }, SetOptions(merge: true));

      _lastSavedPosition = currentPos;
      _lastSavedChapterId = state.chapterId;
      debugPrint(
          '💾 [GlobalAudioPlayer] Progress saved: ${currentPos.inSeconds}s (Story: ${state.storyId})');
    } catch (e) {
      debugPrint('🔴 [GlobalAudioPlayer] Error saving progress: $e');
    }
  }
}

/// Convenience provider for checking if audio is active
final isAudioActiveProvider = Provider<bool>((ref) {
  return ref.watch(globalAudioPlayerProvider).isActive;
});

/// Convenience provider for current playback progress
final audioProgressProvider = Provider<double>((ref) {
  return ref.watch(globalAudioPlayerProvider).progress;
});
