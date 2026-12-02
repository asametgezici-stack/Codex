import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:path_provider/path_provider.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

class EdgeTtsService {
  final AudioPlayer _audioPlayer = AudioPlayer();

  bool isSpeaking = false;
  bool isPaused = false;
  double speechRate =
      0.5; // 0.5 is visually the middle of the slider. We map 0.5 -> 1.0x speed.
  String? currentText;

  String selectedVoice = "tr-TR-AhmetNeural"; // Default male

  final List<Map<String, String>> voices = [
    {"name": "tr-TR-EmelNeural", "label": "Emel (Kadın)"},
    {"name": "tr-TR-AhmetNeural", "label": "Ahmet (Erkek)"},
    {"name": "en-US-EmmaMultilingualNeural", "label": "Emma (English)"},
    {"name": "en-US-AndrewMultilingualNeural", "label": "Andrew (English)"},
    {"name": "de-DE-KatjaNeural", "label": "Katja (Deutsch)"},
    {"name": "de-DE-ConradNeural", "label": "Conrad (Deutsch)"},
    {"name": "fr-FR-DeniseNeural", "label": "Denise (Français)"},
    {"name": "fr-FR-HenriNeural", "label": "Henri (Français)"},
    {"name": "ru-RU-SvetlanaNeural", "label": "Svetlana (Русский)"},
    {"name": "ru-RU-DmitryNeural", "label": "Dmitry (Русский)"},
    {"name": "es-ES-ElviraNeural", "label": "Elvira (Español)"},
    {"name": "es-ES-AlvaroNeural", "label": "Alvaro (Español)"},
  ];

  List<String> get installedLanguages => [
        "tr",
        "tr-TR",
        "en",
        "en-US",
        "de",
        "de-DE",
        "fr",
        "fr-FR",
        "ru",
        "ru-RU",
        "es",
        "es-ES"
      ];

  Function(bool)? onSpeakingStateChanged;
  Function(bool)? onPausedStateChanged;
  Function(double)? onProgressChanged;
  StreamSubscription<PlayerState>? _playerStateSub;
  StreamSubscription<Duration>? _positionSub;

  EdgeTtsService() {
    _playerStateSub = _audioPlayer.onPlayerStateChanged.listen((state) {
      if (state == PlayerState.completed) {
        isSpeaking = false;
        isPaused = false;
        onSpeakingStateChanged?.call(false);
        onPausedStateChanged?.call(false);
        onProgressChanged?.call(1.0);
      }
    });

    _positionSub = _audioPlayer.onPositionChanged.listen((position) async {
      var duration = await _audioPlayer.getDuration();
      if (duration != null && duration.inMilliseconds > 0) {
        onProgressChanged
            ?.call(position.inMilliseconds / duration.inMilliseconds);
      }
    });
  }

  void setHandlers({
    required Function(bool) onSpeaking,
    required Function(bool) onPaused,
    Function(double)? onProgress,
  }) {
    onSpeakingStateChanged = onSpeaking;
    onPausedStateChanged = onPaused;
    onProgressChanged = onProgress;
  }

  String _generateMuid() {
    var random = Random.secure();
    var values = List<int>.generate(16, (i) => random.nextInt(256));
    return values
        .map((e) => e.toRadixString(16).padLeft(2, '0'))
        .join()
        .toUpperCase();
  }

  String _generateConnectionId() {
    var random = Random.secure();
    var values = List<int>.generate(16, (i) => random.nextInt(256));
    return values.map((e) => e.toRadixString(16).padLeft(2, '0')).join();
  }

  String _generateSecMsGec() {
    double ticks = DateTime.now().toUtc().millisecondsSinceEpoch / 1000.0;
    ticks += 11644473600;
    ticks -= ticks % 300;
    ticks *= 10000000;
    String strToHash =
        ticks.toStringAsFixed(0) + "6A5AA1D4EAFF4E9FB37E23D68491D6F4";
    var bytes = utf8.encode(strToHash);
    var digest = sha256.convert(bytes);
    return digest.toString().toUpperCase();
  }

  /// Always generate normal speed, handle rate dynamically via audio player.
  String _getRateString() {
    return "+0%";
  }

  String _generateTimestamp() {
    // Return Javascript-style date string: "Thu Feb 23 2023 10:20:30 GMT+0000 (Coordinated Universal Time)"
    final now = DateTime.now().toUtc();
    final weekdays = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
    final months = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec"
    ];

    String weekday = weekdays[now.weekday - 1];
    String month = months[now.month - 1];
    String day = now.day.toString().padLeft(2, '0');
    String year = now.year.toString();
    String hour = now.hour.toString().padLeft(2, '0');
    String minute = now.minute.toString().padLeft(2, '0');
    String second = now.second.toString().padLeft(2, '0');
    return weekday +
        " " +
        month +
        " " +
        day +
        " " +
        year +
        " " +
        hour +
        ":" +
        minute +
        ":" +
        second +
        " GMT+0000 (Coordinated Universal Time)";
  }

  // We chunk the text because Edge TTS might have limits
  // But for now, we just request the whole text directly
  Future<File?> _synthesizeText(String text) async {
    final String token = "6A5AA1D4EAFF4E9FB37E23D68491D6F4";
    final String secMsGec = _generateSecMsGec();
    final String secMsGecVersion = "1-143.0.3650.75";
    final String connectionId = _generateConnectionId();
    final String timestamp = _generateTimestamp();
    final String muid = _generateMuid();

    final String url =
        "wss://speech.platform.bing.com/consumer/speech/synthesize/readaloud/edge/v1"
                "?TrustedClientToken=" +
            token +
            "&ConnectionId=" +
            connectionId +
            "&Sec-MS-GEC=" +
            secMsGec +
            "&Sec-MS-GEC-Version=" +
            secMsGecVersion;

    HttpClient? client;
    WebSocket? ws;
    IOSink? fileStream;
    try {
      debugPrint("EdgeTtsService: Connecting to WebSocket...");
      client = HttpClient();
      client.userAgent =
          "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0";

      ws = await WebSocket.connect(url,
          headers: {
            "Pragma": "no-cache",
            "Cache-Control": "no-cache",
            "Origin": "chrome-extension://jdiccldimpdaibmpdkjnbmckianbfold",
            "Accept-Encoding": "gzip, deflate, br, zstd",
            "Accept-Language": "en-US,en;q=0.9",
            "User-Agent":
                "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0",
            "Cookie": "muid=" + muid + ";",
          },
          customClient: client);

      debugPrint("EdgeTtsService: WebSocket connected, sending config...");
      final configMessage = 'X-Timestamp:' +
          timestamp +
          'Z\r\n'
              'Content-Type:application/json; charset=utf-8\r\n'
              'Path:speech.config\r\n\r\n'
              '{"context":{"synthesis":{"audio":{"metadataoptions":{"sentenceBoundaryEnabled":"false","wordBoundaryEnabled":"false"},"outputFormat":"audio-24khz-48kbitrate-mono-mp3"}}}}';
      ws.add(configMessage);

      // XML escape text
      if (text.trim().isEmpty) return null;
      final escapedText = text
          .replaceAll('&', '&amp;')
          .replaceAll('<', '&lt;')
          .replaceAll('>', '&gt;');

      final ssml =
          '<speak version="1.0" xmlns="http://www.w3.org/2001/10/synthesis" xml:lang="en-US">' +
              '<voice name="' +
              selectedVoice +
              '">' +
              '<prosody pitch="+0Hz" rate="' +
              _getRateString() +
              '" volume="+0%">' +
              escapedText +
              '</prosody>' +
              '</voice>' +
              '</speak>';

      final ssmlMessage = 'X-RequestId:' +
          _generateConnectionId() +
          '\r\n'
              'Content-Type:application/ssml+xml\r\n'
              'X-Timestamp:' +
          timestamp +
          'Z\r\n'
              'Path:ssml\r\n\r\n'
              '' +
          ssml;
      ws.add(ssmlMessage);

      // Save to temp file
      Directory tempDir = await getTemporaryDirectory();
      File audioFile = File(tempDir.path + '/edge_tts_output.mp3');
      if (audioFile.existsSync()) audioFile.deleteSync();
      final sink = audioFile.openWrite(mode: FileMode.append);
      fileStream = sink;
      final socket = ws;

      bool receivedAudio = false;

      await for (var data in socket) {
        if (data is String) {
          debugPrint("EdgeTtsService TEXT Data received: $data");
          if (data.contains("Path: turn.end") ||
              data.contains("Path:turn.end")) {
            await sink.close();
            fileStream = null;
            await socket.close();
            ws = null;
            break;
          }
        } else if (data is List<int>) {
          if (!receivedAudio) {
            debugPrint(
                "EdgeTtsService BINARY Data (Audio) started arriving...");
          }
          receivedAudio = true;
          final binaryData = data;

          int headerEndIndex = -1;
          for (int i = 0; i < binaryData.length - 3; i++) {
            if (binaryData[i] == 13 &&
                binaryData[i + 1] == 10 &&
                binaryData[i + 2] == 13 &&
                binaryData[i + 3] == 10) {
              headerEndIndex = i + 4;
              break;
            }
          }
          if (headerEndIndex != -1) {
            sink.add(binaryData.sublist(headerEndIndex));
          } else {
            sink.add(binaryData);
          }
        } else {
          debugPrint(
              "EdgeTtsService: Unknown data chunk type: ${data.runtimeType}");
        }
      }

      if (receivedAudio) return audioFile;
      return null;
    } on SocketException catch (e, stackTrace) {
      debugPrint("EdgeTtsService SocketException: " +
          e.toString() +
          "\\n" +
          stackTrace.toString());
      return null;
    } on WebSocketException catch (e, stackTrace) {
      debugPrint("EdgeTtsService WebSocketException: " +
          e.toString() +
          "\\n" +
          stackTrace.toString());
      return null;
    } catch (e, stackTrace) {
      debugPrint("EdgeTtsService Error: " +
          e.toString() +
          "\\n" +
          stackTrace.toString());
      return null;
    } finally {
      try {
        await fileStream?.close();
      } catch (_) {}
      try {
        await ws?.close();
      } catch (_) {}
      client?.close(force: true);
    }
  }

  Future<void> speak(String text) async {
    currentText = text;
    debugPrint(
        "EdgeTtsService: speak() called. Text length: \${text.length}, isSpeaking: \$isSpeaking");
    isSpeaking = true;
    isPaused = false;
    onSpeakingStateChanged?.call(true);

    try {
      File? audioFile = await _synthesizeText(text);
      if (audioFile != null && audioFile.existsSync()) {
        int length = await audioFile.length();
        debugPrint("EdgeTtsService: Audio file ready, size: \$length bytes");
        if (length > 0) {
          await _audioPlayer.play(DeviceFileSource(audioFile.path));

          // Apply current playback rate instantly
          double audioSpeed = speechRate * 2.0;
          if (audioSpeed < 0.25) audioSpeed = 0.25;
          if (audioSpeed > 2.0) audioSpeed = 2.0;
          await _audioPlayer.setPlaybackRate(audioSpeed);
        } else {
          debugPrint("EdgeTtsService: Audio file is empty.");
          isSpeaking = false;
          onSpeakingStateChanged?.call(false);
        }
      } else {
        // Failed
        debugPrint(
            "EdgeTtsService: Audio file synthesis failed or returned null.");
        isSpeaking = false;
        onSpeakingStateChanged?.call(false);
      }
    } catch (e) {
      debugPrint("EdgeTtsService play Error: \$e\\n\$stackTrace");
      isSpeaking = false;
      onSpeakingStateChanged?.call(false);
    }
  }

  Future<void> pause() async {
    isSpeaking = false;
    isPaused = true;
    onSpeakingStateChanged?.call(false);
    onPausedStateChanged?.call(true);
    await _audioPlayer.pause();
  }

  Future<void> stop() async {
    isSpeaking = false;
    isPaused = false;
    onSpeakingStateChanged?.call(false);
    onPausedStateChanged?.call(false);
    await _audioPlayer.stop();
  }

  Future<void> resume() async {
    isSpeaking = true;
    isPaused = false;
    onSpeakingStateChanged?.call(true);
    onPausedStateChanged?.call(false);
    await _audioPlayer.resume();
  }

  void setSpeechRate(double rate) {
    speechRate = rate;
    double audioSpeed = rate * 2.0; // Slider values are 0.1 to 1.0
    if (audioSpeed < 0.25) audioSpeed = 0.25;
    if (audioSpeed > 2.0) audioSpeed = 2.0;
    _audioPlayer.setPlaybackRate(audioSpeed);
  }

  void setVoice(String voiceName) {
    if (selectedVoice == voiceName) return;
    selectedVoice = voiceName;
    if (isSpeaking && currentText != null) {
      // Re-synthesize with the new voice automatically if currently playing
      stop().then((_) {
        Future.delayed(const Duration(milliseconds: 100), () {
          speak(currentText!);
        });
      });
    }
  }

  Future<void> setLanguage(String lang) async {
    // Basic mapping
    if (lang.startsWith("tr"))
      selectedVoice = "tr-TR-AhmetNeural";
    else if (lang.startsWith("en"))
      selectedVoice = "en-US-EmmaMultilingualNeural";
    else if (lang.startsWith("de"))
      selectedVoice = "de-DE-ConradNeural";
    else if (lang.startsWith("fr"))
      selectedVoice = "fr-FR-HenriNeural";
    else if (lang.startsWith("ru"))
      selectedVoice = "ru-RU-DmitryNeural";
    else if (lang.startsWith("es")) selectedVoice = "es-ES-AlvaroNeural";
  }

  /// Multi-voice narration: parse dialogue and speak each part with mapped voice
  /// [voiceMapping] is a Map<characterName, voiceId> from the story's voiceMapping field
  /// [narratorVoice] is the fallback voice for non-dialogue text
  Future<void> speakWithVoiceMapping(
    String text, {
    required Map<String, String> voiceMapping,
    String narratorVoice = 'tr-TR-AhmetNeural',
  }) async {
    if (text.isEmpty) return;
    
    final segments = _parseDialogue(text, voiceMapping);
    
    for (final segment in segments) {
      if (!isSpeaking && segments.indexOf(segment) > 0) break; // stopped
      
      final originalVoice = selectedVoice;
      selectedVoice = segment.voiceId;
      
      await speak(segment.text);
      
      // Wait for this segment to finish
      while (isSpeaking) {
        await Future.delayed(const Duration(milliseconds: 200));
      }
      
      selectedVoice = originalVoice;
    }
  }

  /// Parse text into dialogue/narration segments
  /// Detects patterns like: "Merhaba," dedi Ahmet.  or  —Merhaba, dedi Ahmet.
  List<_DialogueSegment> _parseDialogue(
    String text,
    Map<String, String> voiceMapping,
  ) {
    final segments = <_DialogueSegment>[];
    final narratorVoice = voiceMapping['Anlatıcı'] ?? selectedVoice;
    
    // Split by dialogue markers (Turkish quotation marks and em dash)
    final dialogueRegex = RegExp(
      r'[""«]([^""»]+)[""»]\s*(?:dedi|diye|sordu|bağırdı|fısıldadı|söyledi)\s+(\w+)',
      caseSensitive: false,
    );
    
    int lastEnd = 0;
    for (final match in dialogueRegex.allMatches(text)) {
      // Narration before this dialogue
      if (match.start > lastEnd) {
        final narration = text.substring(lastEnd, match.start).trim();
        if (narration.isNotEmpty) {
          segments.add(_DialogueSegment(narration, narratorVoice));
        }
      }
      
      // The dialogue itself
      final dialogueText = match.group(1) ?? '';
      final characterName = match.group(2) ?? '';
      final voice = voiceMapping[characterName] ?? narratorVoice;
      
      if (dialogueText.isNotEmpty) {
        segments.add(_DialogueSegment(dialogueText, voice));
      }
      
      lastEnd = match.end;
    }
    
    // Remaining text as narration
    if (lastEnd < text.length) {
      final remaining = text.substring(lastEnd).trim();
      if (remaining.isNotEmpty) {
        segments.add(_DialogueSegment(remaining, narratorVoice));
      }
    }
    
    // If no dialogue found, treat entire text as single narration
    if (segments.isEmpty) {
      segments.add(_DialogueSegment(text, narratorVoice));
    }
    
    return segments;
  }

  void dispose() {
    _playerStateSub?.cancel();
    _positionSub?.cancel();
    _audioPlayer.dispose();
  }
}

class _DialogueSegment {
  final String text;
  final String voiceId;
  _DialogueSegment(this.text, this.voiceId);
}
