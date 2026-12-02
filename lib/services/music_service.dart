import 'dart:async';
import 'package:just_audio/just_audio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Music service with complete error isolation 
/// Works gracefully even when native audio plugin isn't available
class MusicService {
  static final MusicService instance = MusicService._internal();
  factory MusicService() => instance;
  MusicService._internal();

  AudioPlayer? _playerInstance;
  StreamSubscription<PlayerState>? _playerStateSub;
  bool _isAvailable = true; // Track if plugin is available
  bool _isInitialized = false;

  /// Safely get player, returns null if plugin not available
  AudioPlayer? _getPlayer() {
    if (!_isAvailable) return null;
    
    try {
      _playerInstance ??= AudioPlayer();
      return _playerInstance;
    } catch (e) {
      debugPrint("AudioPlayer oluşturulamadı: $e");
      _isAvailable = false;
      return null;
    }
  }

  // Stream for UI (only if available)
  Stream<PlayerState>? get playerStateStream {
    final player = _getPlayer();
    return player?.playerStateStream;
  }

  Future<void> playIntroMusic() async {
    if (!_isAvailable) {
      debugPrint("Müzik servisi kullanılamıyor - atlanıyor.");
      return;
    }

    try {
      final player = _getPlayer();
      if (player == null) return;

      // Already playing check
      if (player.playing) {
        debugPrint("Müzik zaten çalıyor.");
        return;
      }

      if (!_isInitialized) {
        await _setupAudio(player);
        _isInitialized = true;
      }

      // Note: On web, audio may not play until user interacts with the page
      await player.setAsset('assets/audio/background_music.mp3');
      await player.setLoopMode(LoopMode.off);
      await player.play();
      debugPrint("Müzik just_audio ile başlatıldı.");
    } on MissingPluginException catch (e) {
      debugPrint("Just Audio plugin bulunamadı: $e");
      if (!kIsWeb) _isAvailable = false;
    } on PlatformException catch (e) {
      debugPrint("Platform hatası (müzik): $e");
      if (!kIsWeb) _isAvailable = false;
    } catch (e) {
      debugPrint("Müzik çalma hatası: $e");
    }
  }

  Future<void> _setupAudio(AudioPlayer player) async {
    try {
      await player.setVolume(0.8);

      await _playerStateSub?.cancel();
      _playerStateSub = player.playerStateStream.listen((state) {
        if (state.processingState == ProcessingState.completed) {
          debugPrint("Müzik bitti ve durdu.");
          player.stop();
        }
      });
    } catch (e) {
      debugPrint("Audio setup hatası: $e");
    }
  }

  Future<void> stop() async {
    if (!_isAvailable || _playerInstance == null) return;
    
    try {
      await _playerInstance?.stop();
      debugPrint("Müzik manuel olarak durduruldu.");
    } catch (e) {
      debugPrint("Durdurma hatası: $e");
    }
  }

  void dispose() {
    try {
      _playerStateSub?.cancel();
      _playerStateSub = null;
      _playerInstance?.dispose();
      _playerInstance = null;
      _isInitialized = false;
    } catch (e) {
      debugPrint("Player dispose hatası: $e");
    }
  }
}
