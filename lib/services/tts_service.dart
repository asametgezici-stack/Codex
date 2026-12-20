import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

/// Immutable snapshot of the currently spoken word & paragraph for live UI highlighting.
@immutable
class TtsHighlightState {
  final int paragraphIndex;
  final int wordStart;
  final int wordEnd;
  final String currentWord;
  final bool isPaused;

  const TtsHighlightState({
    required this.paragraphIndex,
    required this.wordStart,
    required this.wordEnd,
    required this.currentWord,
    this.isPaused = false,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TtsHighlightState &&
          paragraphIndex == other.paragraphIndex &&
          wordStart == other.wordStart &&
          wordEnd == other.wordEnd &&
          currentWord == other.currentWord &&
          isPaused == other.isPaused;

  @override
  int get hashCode =>
      Object.hash(paragraphIndex, wordStart, wordEnd, currentWord, isPaused);
}

class TtsService {
  final FlutterTts _flutterTts = FlutterTts();

  bool isSpeaking = false;
  bool isPaused = false;
  double speechRate = 0.52;
  String currentLanguage = 'tr-TR';

  /// Normalized voice maps with guaranteed `'name'`, `'locale'`, and `'label'`.
  List<Map<String, String>> voices = [];
  List<String> installedLanguages = [];
  String? selectedVoice;

  Function(bool)? onSpeakingStateChanged;
  Function(bool)? onPausedStateChanged;
  Function(int)? onProgressChanged;
  Function(int start, int end, String word)? onWordProgress;
  VoidCallback? onUtteranceComplete;

  String _currentFullText = '';
  int _spokenBaseOffset = 0;
  int _lastWordStart = 0;
  bool _initialized = false;
  bool _suppressNextCancelOrComplete = false;
  int _utteranceGeneration = 0;

  static const Map<String, String> _codeToLocale = {
    'tr': 'tr-TR',
    'en': 'en-US',
    'de': 'de-DE',
    'fr': 'fr-FR',
    'es': 'es-ES',
    'it': 'it-IT',
    'pt': 'pt-PT',
    'ru': 'ru-RU',
    'ar': 'ar-SA',
    'ja': 'ja-JP',
    'ko': 'ko-KR',
    'zh': 'zh-CN',
    'hi': 'hi-IN',
    'nl': 'nl-NL',
    'pl': 'pl-PL',
    'sv': 'sv-SE',
    'da': 'da-DK',
    'no': 'nb-NO',
    'nb': 'nb-NO',
    'fi': 'fi-FI',
    'el': 'el-GR',
    'cs': 'cs-CZ',
    'ro': 'ro-RO',
    'hu': 'hu-HU',
    'uk': 'uk-UA',
    'id': 'id-ID',
    'ms': 'ms-MY',
    'vi': 'vi-VN',
    'th': 'th-TH',
    'he': 'he-IL',
    'fa': 'fa-IR',
    'az': 'az-AZ',
    'uz': 'uz-UZ',
    'kk': 'kk-KZ',
    'bn': 'bn-BD',
    'ur': 'ur-PK',
    'ta': 'ta-IN',
    'te': 'te-IN',
    'mr': 'mr-IN',
    'bg': 'bg-BG',
    'hr': 'hr-HR',
    'sr': 'sr-RS',
    'sk': 'sk-SK',
    'sl': 'sl-SI',
    'ca': 'ca-ES',
    'et': 'et-EE',
    'lv': 'lv-LV',
    'lt': 'lt-LT',
    'is': 'is-IS',
    'ka': 'ka-GE',
    'hy': 'hy-AM',
    'sq': 'sq-AL',
    'mk': 'mk-MK',
    'sw': 'sw-KE',
    'af': 'af-ZA',
    'fil': 'fil-PH',
    'tl': 'fil-PH',
    'ne': 'ne-NP',
    'si': 'si-LK',
    'am': 'am-ET',
    'bs': 'bs-BA',
    'gu': 'gu-IN',
    'ha': 'ha-NG',
    'km': 'km-KH',
    'kn': 'kn-IN',
    'ky': 'ky-KG',
    'ml': 'ml-IN',
    'my': 'my-MM',
    'pa': 'pa-IN',
    'tk': 'tk-TM',
    'yo': 'yo-NG',
  };

  /// All 60 Codex platform languages for the TTS language picker.
  static const List<Map<String, String>> supportedTtsLanguages = [
    {'code': 'tr-TR', 'label': 'Türkçe'},
    {'code': 'en-US', 'label': 'English (US)'},
    {'code': 'en-GB', 'label': 'English (UK)'},
    {'code': 'de-DE', 'label': 'Deutsch'},
    {'code': 'fr-FR', 'label': 'Français'},
    {'code': 'es-ES', 'label': 'Español'},
    {'code': 'it-IT', 'label': 'Italiano'},
    {'code': 'pt-PT', 'label': 'Português'},
    {'code': 'ru-RU', 'label': 'Русский'},
    {'code': 'ar-SA', 'label': 'العربية'},
    {'code': 'ja-JP', 'label': '日本語'},
    {'code': 'ko-KR', 'label': '한국어'},
    {'code': 'zh-CN', 'label': '中文'},
    {'code': 'hi-IN', 'label': 'हिन्दी'},
    {'code': 'nl-NL', 'label': 'Nederlands'},
    {'code': 'pl-PL', 'label': 'Polski'},
    {'code': 'sv-SE', 'label': 'Svenska'},
    {'code': 'da-DK', 'label': 'Dansk'},
    {'code': 'nb-NO', 'label': 'Norsk'},
    {'code': 'fi-FI', 'label': 'Suomi'},
    {'code': 'el-GR', 'label': 'Ελληνικά'},
    {'code': 'cs-CZ', 'label': 'Čeština'},
    {'code': 'ro-RO', 'label': 'Română'},
    {'code': 'hu-HU', 'label': 'Magyar'},
    {'code': 'uk-UA', 'label': 'Українська'},
    {'code': 'bg-BG', 'label': 'Български'},
    {'code': 'hr-HR', 'label': 'Hrvatski'},
    {'code': 'sr-RS', 'label': 'Српски'},
    {'code': 'bs-BA', 'label': 'Bosanski'},
    {'code': 'sk-SK', 'label': 'Slovenčina'},
    {'code': 'sl-SI', 'label': 'Slovenščina'},
    {'code': 'sq-AL', 'label': 'Shqip'},
    {'code': 'id-ID', 'label': 'Bahasa Indonesia'},
    {'code': 'ms-MY', 'label': 'Bahasa Melayu'},
    {'code': 'vi-VN', 'label': 'Tiếng Việt'},
    {'code': 'th-TH', 'label': 'ไทย'},
    {'code': 'fil-PH', 'label': 'Filipino'},
    {'code': 'he-IL', 'label': 'עברית'},
    {'code': 'fa-IR', 'label': 'فارسی'},
    {'code': 'az-AZ', 'label': 'Azərbaycanca'},
    {'code': 'uz-UZ', 'label': 'Oʻzbekcha'},
    {'code': 'kk-KZ', 'label': 'Қазақша'},
    {'code': 'ky-KG', 'label': 'Кыргызча'},
    {'code': 'tk-TM', 'label': 'Türkmençe'},
    {'code': 'ka-GE', 'label': 'ქართული'},
    {'code': 'bn-BD', 'label': 'বাংলা'},
    {'code': 'ur-PK', 'label': 'اردو'},
    {'code': 'ta-IN', 'label': 'தமிழ்'},
    {'code': 'te-IN', 'label': 'తెలుగు'},
    {'code': 'mr-IN', 'label': 'मराठी'},
    {'code': 'gu-IN', 'label': 'ગુજરાતી'},
    {'code': 'kn-IN', 'label': 'ಕನ್ನಡ'},
    {'code': 'ml-IN', 'label': 'മലയാളം'},
    {'code': 'pa-IN', 'label': 'ਪੰਜਾਬੀ'},
    {'code': 'my-MM', 'label': 'မြန်မာ'},
    {'code': 'km-KH', 'label': 'ខ្មែរ'},
    {'code': 'sw-KE', 'label': 'Kiswahili'},
    {'code': 'af-ZA', 'label': 'Afrikaans'},
    {'code': 'am-ET', 'label': 'አማርኛ'},
    {'code': 'ha-NG', 'label': 'Hausa'},
    {'code': 'yo-NG', 'label': 'Yorùbá'},
  ];

  /// Maps raw Firestore `story['language']` (e.g. `'tr'`, `'en'`, `'en_GB'`, `'Türkçe'`)
  /// into a canonical BCP-47 locale tag such as `'tr-TR'` or `'en-US'`.
  static String normalizeLocale(String? rawLang) {
    final clean = (rawLang ?? '').trim();
    if (clean.isEmpty) return 'tr-TR';

    final hyphenated = clean.replaceAll('_', '-');
    final lower = hyphenated.toLowerCase();

    if (_codeToLocale.containsKey(lower)) {
      return _codeToLocale[lower]!;
    }

    // Check full name hints
    if (lower.contains('türk') || lower.contains('turk')) return 'tr-TR';
    if (lower.contains('english') || lower.contains('ingiliz')) return 'en-US';
    if (lower.contains('deutsch') || lower.contains('alman')) return 'de-DE';
    if (lower.contains('fran')) return 'fr-FR';
    if (lower.contains('espa') || lower.contains('span')) return 'es-ES';
    if (lower.contains('ital')) return 'it-IT';
    if (lower.contains('portu')) return 'pt-PT';
    if (lower.contains('russ') || lower.contains('rus')) return 'ru-RU';
    if (lower.contains('arab') || lower.contains('arap')) return 'ar-SA';
    if (lower.contains('japan') || lower.contains('japon')) return 'ja-JP';
    if (lower.contains('kore')) return 'ko-KR';
    if (lower.contains('chin') || lower.contains('çin')) return 'zh-CN';
    if (lower.contains('hind')) return 'hi-IN';

    final parts = hyphenated.split('-');
    if (parts.length >= 2 && parts[0].length >= 2 && parts[1].length >= 2) {
      return '${parts[0].toLowerCase()}-${parts[1].toUpperCase()}';
    }
    return _codeToLocale[parts.first.toLowerCase()] ?? hyphenated;
  }

  Future<void> initTts({
    String? languageCode,
    required Function(bool) onSpeakingStateChanged,
    required Function(bool) onPausedStateChanged,
    Function(int)? onProgressChanged,
    Function(int start, int end, String word)? onWordProgress,
    VoidCallback? onUtteranceComplete,
  }) async {
    this.onSpeakingStateChanged = onSpeakingStateChanged;
    this.onPausedStateChanged = onPausedStateChanged;
    this.onProgressChanged = onProgressChanged;
    this.onWordProgress = onWordProgress;
    this.onUtteranceComplete = onUtteranceComplete;

    if (!_initialized) {
      _initialized = true;
      await _configurePlatformAudio();
      _bindHandlers();
    }

    try {
      await _flutterTts.setPitch(1.0);
      await _flutterTts.setVolume(1.0);
      await _flutterTts.setSpeechRate(speechRate.clamp(0.1, 1.0));
      await _flutterTts.awaitSpeakCompletion(false);
    } catch (e) {
      debugPrint('TtsService config error: $e');
    }

    try {
      final List<dynamic>? langs = await _flutterTts.getLanguages;
      if (langs != null) {
        installedLanguages =
            langs.map((e) => e.toString().replaceAll('_', '-')).toList();
      }
    } catch (_) {
      installedLanguages = [];
    }

    await setLanguage(languageCode ?? currentLanguage);
  }

  Future<void> _configurePlatformAudio() async {
    if (kIsWeb) return;
    try {
      if (defaultTargetPlatform == TargetPlatform.iOS) {
        await _flutterTts.setSharedInstance(true);
        await _flutterTts.setIosAudioCategory(
          IosTextToSpeechAudioCategory.playback,
          [
            IosTextToSpeechAudioCategoryOptions.allowBluetooth,
            IosTextToSpeechAudioCategoryOptions.allowBluetoothA2DP,
            IosTextToSpeechAudioCategoryOptions.mixWithOthers,
          ],
          IosTextToSpeechAudioMode.spokenAudio,
        );
      }
    } catch (e) {
      debugPrint('TtsService platform audio config skipped: $e');
    }
  }

  void _bindHandlers() {
    _flutterTts.setStartHandler(() {
      _suppressNextCancelOrComplete = false;
      isSpeaking = true;
      isPaused = false;
      onSpeakingStateChanged?.call(true);
      onPausedStateChanged?.call(false);
    });

    _flutterTts.setCompletionHandler(() {
      if (_suppressNextCancelOrComplete) {
        _suppressNextCancelOrComplete = false;
        return;
      }
      isSpeaking = false;
      isPaused = false;
      onSpeakingStateChanged?.call(false);
      onPausedStateChanged?.call(false);
      onProgressChanged?.call(0);
      onUtteranceComplete?.call();
    });

    _flutterTts.setCancelHandler(() {
      if (_suppressNextCancelOrComplete) {
        _suppressNextCancelOrComplete = false;
        return;
      }
      isSpeaking = false;
      onSpeakingStateChanged?.call(false);
    });

    _flutterTts.setPauseHandler(() {
      isSpeaking = false;
      isPaused = true;
      onSpeakingStateChanged?.call(false);
      onPausedStateChanged?.call(true);
    });

    _flutterTts.setErrorHandler((msg) {
      debugPrint('TtsService error: $msg');
      isSpeaking = false;
      isPaused = false;
      _suppressNextCancelOrComplete = false;
      onSpeakingStateChanged?.call(false);
      onPausedStateChanged?.call(false);
    });

    _flutterTts
        .setProgressHandler((String text, int start, int end, String word) {
      final absStart = _spokenBaseOffset + start;
      final absEnd = _spokenBaseOffset + end;
      _lastWordStart = absStart.clamp(0, _currentFullText.length);
      onProgressChanged?.call(absStart);
      onWordProgress?.call(absStart, absEnd, word);
    });
  }

  Future<String> setLanguage(String rawCode) async {
    final target = normalizeLocale(rawCode);
    final prefix = target.split('-').first.toLowerCase();

    String resolved = target;
    if (installedLanguages.isNotEmpty) {
      final exact = installedLanguages.firstWhere(
        (l) => l.toLowerCase() == target.toLowerCase(),
        orElse: () => '',
      );
      if (exact.isNotEmpty) {
        resolved = exact;
      } else {
        final byPrefix = installedLanguages.firstWhere(
          (l) => l.toLowerCase().startsWith('$prefix-') || l.toLowerCase() == prefix,
          orElse: () => '',
        );
        if (byPrefix.isNotEmpty) {
          resolved = byPrefix;
        }
      }
    }

    currentLanguage = resolved;
    try {
      await _flutterTts.setLanguage(resolved);
    } catch (e) {
      debugPrint('TtsService setLanguage($resolved) error: $e');
      if (resolved != prefix) {
        try {
          await _flutterTts.setLanguage(prefix);
        } catch (_) {}
      }
    }

    await _loadVoicesForLanguage(resolved, prefix);
    return currentLanguage;
  }

  Future<void> _loadVoicesForLanguage(String locale, String prefix) async {
    try {
      final rawVoices = await _flutterTts.getVoices;
      if (rawVoices is! List) {
        voices = [];
        selectedVoice = null;
        return;
      }
      final seenNames = <String>{};
      final matching = <Map<String, String>>[];
      for (final item in rawVoices) {
        if (item is! Map) continue;
        final name = (item['name'] ?? '').toString().trim();
        final vLocale =
            (item['locale'] ?? '').toString().trim().replaceAll('_', '-');
        if (name.isEmpty || seenNames.contains(name)) continue;
        final vLower = vLocale.toLowerCase();
        if (vLower == locale.toLowerCase() ||
            vLower.startsWith('$prefix-') ||
            vLower == prefix) {
          seenNames.add(name);
          matching.add({
            'name': name,
            'locale': vLocale.isNotEmpty ? vLocale : locale,
            'label': _humanizeVoiceName(name, vLocale),
          });
        }
      }
      voices = matching;
      if (voices.isNotEmpty) {
        final preferred = voices.firstWhere(
          (v) {
            final lower = v['name']!.toLowerCase();
            return lower.contains('network') ||
                lower.contains('neural') ||
                lower.contains('local') ||
                lower.contains('female');
          },
          orElse: () => voices.first,
        );
        selectedVoice = preferred['name'];
        if (!kIsWeb) {
          await _flutterTts.setVoice({
            'name': preferred['name']!,
            'locale': preferred['locale']!,
          });
        }
      } else {
        selectedVoice = null;
      }
    } catch (e) {
      debugPrint('TtsService getVoices error: $e');
      voices = [];
      selectedVoice = null;
    }
  }

  String _humanizeVoiceName(String name, String locale) {
    final cleaned = name
        .replaceAll(RegExp(r'[-_]language$', caseSensitive: false), '')
        .replaceAll('Microsoft ', '')
        .replaceAll('Google ', '');
    return locale.isNotEmpty ? '$cleaned ($locale)' : cleaned;
  }

  Future<void> speak(String text, {int fromIndex = 0}) async {
    final cleanText = text.isNotEmpty ? text : _currentFullText;
    if (cleanText.trim().isEmpty) return;

    _currentFullText = cleanText;
    final safeStart = fromIndex.clamp(0, cleanText.length);
    _spokenBaseOffset = safeStart;
    _lastWordStart = safeStart;

    final snippet =
        safeStart > 0 ? cleanText.substring(safeStart) : cleanText;
    if (snippet.trim().isEmpty) return;

    _utteranceGeneration++;
    final gen = _utteranceGeneration;

    if (isSpeaking) {
      _suppressNextCancelOrComplete = true;
      try {
        await _flutterTts.stop();
      } catch (_) {}
      // Allow platform channel handler to settle before issuing next utterance
      await Future.delayed(const Duration(milliseconds: 30));
      if (gen != _utteranceGeneration) return;
      _suppressNextCancelOrComplete = false;
    }

    isPaused = false;
    isSpeaking = true;
    onPausedStateChanged?.call(false);
    onSpeakingStateChanged?.call(true);

    try {
      await _flutterTts.speak(snippet);
    } catch (e) {
      debugPrint('TtsService speak error: $e');
      isSpeaking = false;
      onSpeakingStateChanged?.call(false);
    }
  }

  Future<void> resume() async {
    if (_currentFullText.trim().isEmpty) return;
    // Align to word boundary at or before _lastWordStart so words aren't clipped
    int resumeOffset = _lastWordStart.clamp(0, _currentFullText.length);
    while (resumeOffset > 0 &&
        !RegExp(r'\s').hasMatch(_currentFullText[resumeOffset - 1])) {
      resumeOffset--;
    }
    await speak(_currentFullText, fromIndex: resumeOffset);
  }

  Future<void> pause() async {
    if (!isSpeaking) return;
    _utteranceGeneration++;
    _suppressNextCancelOrComplete = true;
    try {
      await _flutterTts.stop();
    } catch (_) {}
    isSpeaking = false;
    isPaused = true;
    onSpeakingStateChanged?.call(false);
    onPausedStateChanged?.call(true);
  }

  Future<void> stop() async {
    _utteranceGeneration++;
    _suppressNextCancelOrComplete = true;
    try {
      await _flutterTts.stop();
    } catch (_) {}
    isSpeaking = false;
    isPaused = false;
    _spokenBaseOffset = 0;
    _lastWordStart = 0;
    onSpeakingStateChanged?.call(false);
    onPausedStateChanged?.call(false);
  }

  Future<void> setSpeechRate(double rate) async {
    final clamped = rate.clamp(0.1, 1.0);
    speechRate = clamped;
    try {
      await _flutterTts.setSpeechRate(clamped);
    } catch (_) {}
  }

  Future<void> setRate(double rate) => setSpeechRate(rate);

  Future<void> setVoice(String voiceName, [String? locale]) async {
    selectedVoice = voiceName;
    final matched = voices.firstWhere(
      (v) => v['name'] == voiceName,
      orElse: () => {'name': voiceName, 'locale': locale ?? currentLanguage},
    );
    if (!kIsWeb) {
      try {
        await _flutterTts.setVoice({
          'name': voiceName,
          'locale': matched['locale'] ?? locale ?? currentLanguage,
        });
      } catch (e) {
        debugPrint('TtsService setVoice error: $e');
      }
    }
  }

  void dispose() {
    _utteranceGeneration++;
    _suppressNextCancelOrComplete = true;
    _flutterTts.stop();
  }
}
