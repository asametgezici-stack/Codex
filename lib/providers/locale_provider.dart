import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/web_url_helper.dart';

const List<String> kSupportedLanguageCodes = [
  // 13 Existing Core Languages
  'tr', 'en', 'de', 'fr', 'es', 'it', 'pt', 'ru', 'zh', 'hi', 'ja', 'ko', 'ar',
  // Southeast Asia & Mobile Reading Giants
  'id', 'fil', 'vi', 'th', 'ms',
  // Turkic World & Caucasus
  'az', 'uz', 'kk', 'ky', 'tk', 'ka',
  // Europe & Scandinavia (Tier-1 Purchasing Power)
  'pl', 'nl', 'sv', 'nb', 'da', 'fi', 'cs', 'ro', 'hu', 'el', 'he',
  // Large Population & Global
  'bn', 'ur', 'fa', 'uk', 'my', 'km',
  // Indian Regional Languages
  'pa', 'mr', 'te', 'ta', 'gu', 'kn', 'ml',
  // Africa
  'sw', 'ha', 'yo', 'am', 'af',
  // Balkans & Eastern Europe
  'sr', 'hr', 'bs', 'bg', 'sq', 'sk', 'sl',
];

const Map<String, String> kLanguageNames = {
  // Existing 13
  'tr': '🇹🇷 Türkçe',
  'en': '🇬🇧 English',
  'de': '🇩🇪 Deutsch',
  'fr': '🇫🇷 Français',
  'es': '🇪🇸 Español',
  'it': '🇮🇹 Italiano',
  'pt': '🇵🇹 Português',
  'ru': '🇷🇺 Русский',
  'zh': '🇨🇳 中文',
  'ja': '🇯🇵 日本語',
  'ko': '🇰🇷 한국어',
  'hi': '🇮🇳 हिन्दी',
  'ar': '🇸🇦 العربية',
  // Southeast Asia
  'id': '🇮🇩 Bahasa Indonesia',
  'fil': '🇵🇭 Filipino',
  'vi': '🇻🇳 Tiếng Việt',
  'th': '🇹🇭 ไทย (Thai)',
  'ms': '🇲🇾 Bahasa Melayu',
  // Turkic & Caucasus
  'az': '🇦🇿 Azərbaycan dili',
  'uz': '🇺🇿 Oʻzbekcha',
  'kk': '🇰🇿 Qazaqsha (Қазақша)',
  'ky': '🇰🇬 Кыргызча',
  'tk': '🇹🇲 Türkmençe',
  'ka': '🇬🇪 ქართული (Kartuli)',
  // Europe & Scandinavia
  'pl': '🇵🇱 Polski',
  'nl': '🇳🇱 Nederlands',
  'sv': '🇸🇪 Svenska',
  'nb': '🇳🇴 Norsk Bokmål',
  'da': '🇩🇰 Dansk',
  'fi': '🇫🇮 Suomi',
  'cs': '🇨🇿 Čeština',
  'ro': '🇷🇴 Română',
  'hu': '🇭🇺 Magyar',
  'el': '🇬🇷 Ελληνικά',
  'he': '🇮🇱 עברית (Ivrit)',
  // Large Population & Global
  'bn': '🇧🇩 বাংলা (Bangla)',
  'ur': '🇵🇰 اردو (Urdu)',
  'fa': '🇮🇷 فارسی (Farsi)',
  'uk': '🇺🇦 Українська',
  'my': '🇲🇲 မြန်မာစာ (Burmese)',
  'km': '🇰🇭 ខ្មែរ (Khmer)',
  // Indian Regional
  'pa': '🇮🇳 ਪੰਜਾਬੀ (Punjabi)',
  'mr': '🇮🇳 मराठी (Marathi)',
  'te': '🇮🇳 తెలుగు (Telugu)',
  'ta': '🇮🇳 தமிழ் (Tamil)',
  'gu': '🇮🇳 ગુજરાતી (Gujarati)',
  'kn': '🇮🇳 ಕನ್ನಡ (Kannada)',
  'ml': '🇮🇳 മലയാളം (Malayalam)',
  // Africa
  'sw': '🇰🇪 Kiswahili',
  'ha': '🇳🇬 Hausa',
  'yo': '🇳🇬 Yorùbá',
  'am': '🇪🇹 አማርኛ (Amharic)',
  'af': '🇿🇦 Afrikaans',
  // Balkans & Eastern Europe
  'sr': '🇷🇸 Српски (Srpski)',
  'hr': '🇭🇷 Hrvatski',
  'bs': '🇧🇦 Bosanski',
  'bg': '🇧🇬 Български',
  'sq': '🇦🇱 Shqip',
  'sk': '🇸🇰 Slovenčina',
  'sl': '🇸🇮 Slovenščina',
};

class LocaleNotifier extends Notifier<Locale?> {
  static const String _prefsKey = 'codex.selectedLocale';

  @override
  Locale? build() {
    _restore();
    return null; // null means auto-detect from browser / device
  }

  Future<void> _restore() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final code = prefs.getString(_prefsKey);
      if (code != null && kSupportedLanguageCodes.contains(code)) {
        state = Locale(code);
        WebUrlHelper.updateLocale(code);
      }
    } catch (_) {}
  }

  Future<void> setLocale(String languageCode) async {
    final lower = languageCode.toLowerCase();
    if (kSupportedLanguageCodes.contains(lower)) {
      state = Locale(lower);
      WebUrlHelper.updateLocale(lower);
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_prefsKey, lower);
      } catch (_) {}
    }
  }

  Future<void> resetToSystem() async {
    state = null;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_prefsKey);
    } catch (_) {}
  }
}

final localeProvider = NotifierProvider<LocaleNotifier, Locale?>(() {
  return LocaleNotifier();
});
