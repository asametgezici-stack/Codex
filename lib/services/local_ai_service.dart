import 'dart:async';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';

/// Codex AI Engine — on-device character intelligence service.
/// Downloads the Codex engine on first use, then works fully offline.
class LocalAiService {
  static const _channel = MethodChannel('com.codex.story.official/local_ai');
  static const _eventChannel = EventChannel('com.codex.story.official/local_ai_stream');

  static final LocalAiService instance = LocalAiService._();
  LocalAiService._() {
    _initStream();
  }

  bool _isAvailable = false;
  String _activeBackend = 'none';

  // Persistent Download State Notifiers
  final ValueNotifier<bool> isDownloadingNotifier = ValueNotifier<bool>(false);
  final ValueNotifier<int> downloadProgressNotifier = ValueNotifier<int>(0);
  final ValueNotifier<String?> downloadErrorNotifier = ValueNotifier<String?>(null);

  Timer? _pollingTimer;
  Future<bool>? _ongoingDownloadFuture;

  // Stream for AI events (tokens, download progress, status)
  Stream<dynamic>? _aiStream;
  Stream<dynamic> get aiStream {
    _aiStream ??= _eventChannel.receiveBroadcastStream();
    return _aiStream!;
  }

  void _initStream() {
    aiStream.listen((event) {
      if (event is Map) {
        final status = event['status'];
        if (status == 'download_progress') {
          final p = event['progress'] as int? ?? 0;
          downloadProgressNotifier.value = p;
          if (p >= 100) {
            isDownloadingNotifier.value = false;
          }
        } else if (status == 'download_complete') {
          downloadProgressNotifier.value = 100;
          isDownloadingNotifier.value = false;
          initializeModel();
        } else if (status == 'download_error') {
          isDownloadingNotifier.value = false;
          downloadErrorNotifier.value = event['error']?.toString();
        }
      }
    }, onError: (e) {
      debugPrint('LocalAi stream error: $e');
    });
  }

  bool get isAvailable => _isAvailable;
  String get activeBackend => _activeBackend;

  /// Check device AI capability
  Future<bool> checkAvailability() async {
    try {
      final result = await _channel.invokeMethod<Map>('checkAvailability');
      _isAvailable = result?['available'] == true;
      _activeBackend = result?['backend'] as String? ?? 'none';
      debugPrint('🤖 Codex AI: available=$_isAvailable, backend=$_activeBackend');
      return _isAvailable;
    } on PlatformException catch (e) {
      debugPrint('⚠️ Codex AI check failed: ${e.message}');
      return false;
    }
  }

  /// Check if model file is already downloaded
  Future<bool> isModelDownloaded() async {
    try {
      final result = await _channel.invokeMethod<bool>('isModelDownloaded');
      return result ?? false;
    } on PlatformException {
      return false;
    }
  }

  /// Check if a download is currently in progress
  Future<bool> isDownloading() async {
    try {
      final result = await _channel.invokeMethod<bool>('isDownloading');
      final val = result ?? false;
      if (val != isDownloadingNotifier.value) {
        isDownloadingNotifier.value = val;
        if (val && _pollingTimer == null) {
          _startPolling();
        }
      }
      return val;
    } catch (_) {
      return false;
    }
  }

  /// Start background download. Runs independently of any screen!
  Future<bool> startBackgroundDownload() async {
    if (isDownloadingNotifier.value && _ongoingDownloadFuture != null) {
      return _ongoingDownloadFuture!;
    }

    isDownloadingNotifier.value = true;
    downloadProgressNotifier.value = 0;
    downloadErrorNotifier.value = null;

    _startPolling();

    _ongoingDownloadFuture = _executeDownload();
    return _ongoingDownloadFuture!;
  }

  void _startPolling() {
    _pollingTimer?.cancel();
    _pollingTimer = Timer.periodic(const Duration(milliseconds: 1000), (_) async {
      try {
        final progress = await getDownloadProgress();
        if (progress >= 0) {
          downloadProgressNotifier.value = progress;
        }
        final stillDownloading = await isDownloading();
        if (!stillDownloading || progress >= 100) {
          _pollingTimer?.cancel();
          _pollingTimer = null;
          isDownloadingNotifier.value = false;
        }
      } catch (_) {}
    });
  }

  Future<bool> _executeDownload() async {
    try {
      final result = await _channel.invokeMethod<Map>('downloadModel');
      final success = result?['success'] == true;
      if (success) {
        downloadProgressNotifier.value = 100;
        await initializeModel();
      }
      return success;
    } on PlatformException catch (e) {
      debugPrint('Codex AI download error: ${e.message}');
      downloadErrorNotifier.value = e.message;
      return false;
    } catch (e) {
      debugPrint('Codex AI download error: $e');
      downloadErrorNotifier.value = e.toString();
      return false;
    } finally {
      isDownloadingNotifier.value = false;
      _pollingTimer?.cancel();
      _pollingTimer = null;
      _ongoingDownloadFuture = null;
    }
  }

  /// Download the Codex engine (~2.5 GB) — legacy direct method
  Future<bool> downloadModel() async {
    return startBackgroundDownload();
  }

  /// Get current download progress (0-100, or -1 for error)
  Future<int> getDownloadProgress() async {
    try {
      final result = await _channel.invokeMethod<int>('getDownloadProgress');
      return result ?? 0;
    } on PlatformException {
      return -1;
    }
  }

  /// Cancel ongoing download and delete temp files
  Future<bool> cancelDownload() async {
    _pollingTimer?.cancel();
    _pollingTimer = null;
    isDownloadingNotifier.value = false;
    downloadProgressNotifier.value = 0;
    _ongoingDownloadFuture = null;
    try {
      final result = await _channel.invokeMethod<bool>('cancelDownload');
      return result ?? false;
    } on PlatformException {
      return false;
    }
  }

  /// Initialize the on-device model (call after download)
  Future<bool> initializeModel() async {
    try {
      final result = await _channel.invokeMethod<bool>('initializeModel');
      return result ?? false;
    } on PlatformException catch (e) {
      debugPrint('⚠️ Codex AI init failed: ${e.message}');
      return false;
    }
  }

  /// Start character session with full story context
  Future<bool> startCharacterSession({
    required String characterName,
    required String characterDescription,
    required String storyTitle,
    String? storySummary,
    String? glossaryContext,
    String? chaptersContext,
    String? characterAnalysis,
    String? deviceLanguage,
  }) async {
    try {
      final result = await _channel.invokeMethod<bool>('startSession', {
        'characterName': characterName,
        'characterDescription': characterDescription,
        'storyTitle': storyTitle,
        'storySummary': storySummary ?? '',
        'glossaryContext': glossaryContext ?? '',
        'chaptersContext': chaptersContext ?? '',
        'characterAnalysis': characterAnalysis ?? '',
        'deviceLanguage': deviceLanguage ?? '',
      });
      return result ?? false;
    } on PlatformException catch (e) {
      debugPrint('⚠️ Session failed: ${e.message}');
      return false;
    }
  }

  /// Send message — processed entirely on phone
  Future<String> sendMessage(String userMessage) async {
    try {
      final result = await _channel.invokeMethod<String>('sendMessage', {
        'message': userMessage,
      });
      return result ?? 'Yanıt alınamadı.';
    } on PlatformException catch (e) {
      return 'Hata: ${e.message}';
    }
  }

  /// Send message via Stream mode (Returns immediately, listen to aiStream)
  Future<void> sendMessageStream(String userMessage) async {
    try {
      await _channel.invokeMethod('sendMessageStream', {
        'message': userMessage,
      });
    } on PlatformException catch (e) {
      debugPrint("Stream trigger failed: ${e.message}");
      rethrow;
    }
  }

  /// Summarize a text chunk using on-device Codex AI / AICore model
  Future<String?> summarizeText(String text, {String language = 'tr'}) async {
    try {
      final result = await _channel.invokeMethod<String>('summarizeText', {
        'text': text,
        'language': language,
      });
      return result;
    } on PlatformException catch (e) {
      debugPrint('Codex AI summarizeText error: ${e.message}');
      return null;
    }
  }

  /// End session
  Future<void> endSession() async {
    try {
      await _channel.invokeMethod('endSession');
    } catch (_) {}
  }

  /// Get model info
  Future<Map<String, dynamic>> getModelInfo() async {
    try {
      final result = await _channel.invokeMethod<Map>('getModelInfo');
      return Map<String, dynamic>.from(result ?? {});
    } catch (_) {
      return {'backend': _activeBackend, 'model': 'Codex AI'};
    }
  }
}
