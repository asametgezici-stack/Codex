import '../utils/co_author_helper.dart';

/// Lightweight pre-publication screening for common adult-language terms.
/// This is a first-pass label guard, not an automated policy decision system.
class ContentModerationService {
  ContentModerationService._();

  static const Set<String> _adultLanguageTokens = {
    // English
    'fuck',
    'fucked',
    'fucking',
    'motherfucker',
    'shit',
    'bullshit',
    'bitch',
    'asshole',
    'cunt',
    'whore',
    'slut',
    // Turkish
    'amk',
    'aq',
    'amina',
    'amini',
    'ibne',
    'kahpe',
    'orospu',
    'sik',
    'sikik',
    'siktir',
    'yarrak',
  };

  // Turkish diacritic-sensitive profanity tokens checked BEFORE stripping diacritics
  // (prevents false-positive flagging of normal English word "pic")
  static const Set<String> _diacriticSensitiveTokens = {
    'piç',
    'piçlik',
  };

  static bool isMatureStory(Map<String, dynamic> story) {
    if (story['isMature'] == true) return true;
    final rawCategories = story['categories'];
    final categories = rawCategories is List
        ? rawCategories.map((value) => _normalize(value.toString())).toSet()
        : <String>{};
    return categories.any(const {'adult', 'mature', 'yetiskin'}.contains) ||
        const {'adult', 'mature', 'yetiskin'}
            .contains(_normalize(story['category']?.toString() ?? ''));
  }

  static bool containsAdultLanguage(Iterable<String> texts) {
    for (final text in texts) {
      final rawTokens = text
          .toLowerCase()
          .replaceAll(RegExp(r'[^\p{L}\p{N}]+', unicode: true), ' ')
          .split(' ');
      if (rawTokens.any(_diacriticSensitiveTokens.contains)) {
        return true;
      }
      if (_normalize(text).split(' ').any(_adultLanguageTokens.contains)) {
        return true;
      }
    }
    return false;
  }

  static String richTextToPlainText(String value) {
    return CoAuthorHelper.extractParagraphTexts(value).join('\n');
  }

  static String _normalize(String value) {
    var normalized = value.toLowerCase();
    const replacements = <String, String>{
      'ı': 'i',
      'ç': 'c',
      'ğ': 'g',
      'ö': 'o',
      'ş': 's',
      'ü': 'u',
      'â': 'a',
      'î': 'i',
      'û': 'u',
      'á': 'a',
      'à': 'a',
      'ä': 'a',
      'ã': 'a',
      'å': 'a',
      'é': 'e',
      'è': 'e',
      'ë': 'e',
      'ê': 'e',
      'í': 'i',
      'ì': 'i',
      'ï': 'i',
      'ó': 'o',
      'ò': 'o',
      'ô': 'o',
      'õ': 'o',
      'ú': 'u',
      'ù': 'u',
      'ñ': 'n',
    };
    replacements.forEach((from, to) {
      normalized = normalized.replaceAll(from, to);
    });
    normalized = normalized.replaceAll('\u0307', '');
    return normalized.replaceAll(RegExp(r'[^a-z0-9]+'), ' ').trim();
  }
}
