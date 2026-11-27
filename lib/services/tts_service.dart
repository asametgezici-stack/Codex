import 'package:flutter_tts/flutter_tts.dart';

class TtsService {
  final FlutterTts _flutterTts = FlutterTts();
  bool isSpeaking = false;
  bool isPaused = false;
  double speechRate = 0.65;
  List<dynamic> voices = [];
  List<String> installedLanguages = [];
  String? selectedVoice;
  Function(int)? onProgressChanged;

  Future<void> initTts({
    String? languageCode,
    required Function(bool) onSpeakingStateChanged,
    required Function(bool) onPausedStateChanged,
    Function(int)? onProgressChanged,
  }) async {
    this.onProgressChanged = onProgressChanged;
    final lang = languageCode ?? "tr-TR";
    await _flutterTts.setLanguage(lang);
    await _flutterTts.setPitch(1.0);
    await _flutterTts.setSpeechRate(speechRate);

    // Get all languages
    try {
      final List<dynamic>? langs = await _flutterTts.getLanguages;
      if (langs != null) {
        installedLanguages = langs.map((e) => e.toString()).toList();
      }
    } catch (e) {
      installedLanguages = [];
    }

    voices = await _flutterTts.getVoices;
    voices = voices
        .where((voice) => voice['locale'].toString().startsWith(lang))
        .toList();

    if (voices.isNotEmpty) {
      var femaleVoice = voices.firstWhere(
          (v) => v['name'].toString().toLowerCase().contains('female'),
          orElse: () => null);
      selectedVoice = (femaleVoice ?? voices.first)['name'];
      await _flutterTts.setVoice({'name': selectedVoice!, 'locale': lang});
    }

    _flutterTts.setStartHandler(() {
      isSpeaking = true;
      onSpeakingStateChanged(true);
    });

    _flutterTts.setCompletionHandler(() {
      isSpeaking = false;
      isPaused = false;
      onSpeakingStateChanged(false);
      onPausedStateChanged(false);
      if (this.onProgressChanged != null) this.onProgressChanged!(0);
    });

    _flutterTts.setCancelHandler(() {
      isSpeaking = false;
      isPaused = false;
      onSpeakingStateChanged(false);
      onPausedStateChanged(false);
    });

    _flutterTts.setPauseHandler(() {
      isSpeaking = false;
      isPaused = true;
      onSpeakingStateChanged(false);
      onPausedStateChanged(true);
    });

    _flutterTts.setProgressHandler((String text, int start, int end, String word) {
      if (this.onProgressChanged != null) {
        // Simplified: use start index as progress
        this.onProgressChanged!(start);
      }
    });
  }

  Future<void> setLanguage(String code) async {
    await _flutterTts.setLanguage(code);
    voices = await _flutterTts.getVoices;
    voices = voices
        .where((voice) => voice['locale'].toString().startsWith(code))
        .toList();
    
    if (voices.isNotEmpty) {
      var femaleVoice = voices.firstWhere(
          (v) => v['name'].toString().toLowerCase().contains('female'),
          orElse: () => null);
      selectedVoice = (femaleVoice ?? voices.first)['name'];
      await _flutterTts.setVoice({'name': selectedVoice!, 'locale': code});
    }
  }

  String _lastText = "";

  Future<void> speak(String text, {int fromIndex = 0}) async {
    if (text.isEmpty && _lastText.isEmpty) return;
    
    if (text.isNotEmpty) {
      _lastText = text;
    }

    String textToSpeak = text.isNotEmpty ? text : _lastText;
    if (fromIndex > 0 && fromIndex < textToSpeak.length) {
      textToSpeak = textToSpeak.substring(fromIndex);
    }

    await _flutterTts.speak(textToSpeak);
  }

  Future<void> resume() async {
    if (_lastText.isNotEmpty) {
      await _flutterTts.speak(_lastText);
    }
  }

  Future<void> pause() async {
    await _flutterTts.pause();
  }

  Future<void> stop() async {
    await _flutterTts.stop();
  }

  Future<void> setRate(double rate) async {
    speechRate = rate;
    await _flutterTts.setSpeechRate(rate);
  }

  Future<void> setVoice(String voiceName, [String? locale]) async {
    selectedVoice = voiceName;
    await _flutterTts.setVoice({'name': voiceName, 'locale': locale ?? 'tr-TR'});
  }

  void dispose() {
    _flutterTts.stop();
  }
}
