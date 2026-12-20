import 'package:cloud_firestore/cloud_firestore.dart';
import '../widgets/user_badge_widget.dart';

/// Centralized utility to resolve live author names, avatars, and usernames
/// across all discussion feeds, detail screens, comments, and replies.
/// It eliminates "Anonim" / generic placeholders and caches user records in-memory.
class AuthorResolver {
  static final Map<String, Map<String, dynamic>> _cache = {};

  static Map<String, dynamic>? getCached(String authorId) {
    return _cache[authorId];
  }

  static Future<Map<String, dynamic>> resolveAuthor({
    required String authorId,
    String? fallbackName,
    String? fallbackUsername,
    String? fallbackImage,
    bool? isVerified,
    bool? isFounder,
    bool? isFoundingAuthor,
    int? foundingAuthorNumber,
    bool? isPremium,
  }) async {
    final String cleanFallbackName = (fallbackName ?? '').trim();
    final bool hasValidName = cleanFallbackName.isNotEmpty &&
        cleanFallbackName.toLowerCase() != 'anonim' &&
        cleanFallbackName.toLowerCase() != 'anonymous' &&
        cleanFallbackName.toLowerCase() != 'user' &&
        cleanFallbackName.toLowerCase() != 'users' &&
        cleanFallbackName.toLowerCase() != 'bir kullanıcı' &&
        cleanFallbackName.toLowerCase() != 'null';

    final String cleanFallbackImg = (fallbackImage ?? '').trim();
    final bool hasValidImg = cleanFallbackImg.isNotEmpty && cleanFallbackImg.startsWith('http');

    if (authorId.isEmpty) {
      return {
        'name': hasValidName ? cleanFallbackName : 'Okur',
        'username': fallbackUsername ?? '@okur',
        'image': cleanFallbackImg,
        'isVerified': isVerified ?? false,
        'isFounder': isFounder ?? false,
        if (isFoundingAuthor == true) 'isFoundingAuthor': true,
        if (foundingAuthorNumber != null)
          'foundingAuthorNumber': foundingAuthorNumber,
        'isPremium': isPremium ?? false,
      };
    }

    if (_cache.containsKey(authorId)) {
      final cached = _cache[authorId]!;
      final cachedName = (cached['name'] as String?) ?? '';
      if (cachedName.isNotEmpty &&
          cachedName.toLowerCase() != 'anonim' &&
          cachedName.toLowerCase() != 'anonymous') {
        return cached;
      }
    }

    if (hasValidName && hasValidImg) {
      final res = {
        'name': cleanFallbackName,
        'username': (fallbackUsername != null && fallbackUsername.isNotEmpty)
            ? fallbackUsername
            : '@${cleanFallbackName.toLowerCase().replaceAll(' ', '_')}',
        'image': cleanFallbackImg,
        'isVerified': isVerified ?? false,
        'isFounder': isFounder ?? false,
        if (isFoundingAuthor == true) 'isFoundingAuthor': true,
        if (foundingAuthorNumber != null)
          'foundingAuthorNumber': foundingAuthorNumber,
        'isPremium': isPremium ?? false,
      };
      _cache[authorId] = res;
      return res;
    }

    // Fetch live user document from Firestore
    try {
      final snap = await FirebaseFirestore.instance.collection('users').doc(authorId).get();
      if (snap.exists && snap.data() != null) {
        final u = snap.data()!;
        final rawName = (u['name'] ?? u['displayName'] ?? u['fullName'] ?? '').toString().trim();
        final rawUsername = (u['username'] ?? '').toString().trim();
        final rawEmail = (u['email'] ?? '').toString().trim();

        final resolvedName = (rawName.isNotEmpty &&
                rawName.toLowerCase() != 'user' &&
                rawName.toLowerCase() != 'users' &&
                rawName.toLowerCase() != 'anonim' &&
                rawName.toLowerCase() != 'anonymous' &&
                rawName.toLowerCase() != 'bir kullanıcı' &&
                rawName.toLowerCase() != 'null')
            ? rawName
            : (rawUsername.isNotEmpty && rawUsername != '@new_user' && rawUsername != '@okur')
                ? rawUsername.replaceAll('@', '')
                : (rawEmail.isNotEmpty && rawEmail.contains('@'))
                    ? rawEmail.split('@')[0]
                    : (hasValidName ? cleanFallbackName : 'Okur');

        final resolvedUsername = (rawUsername.isNotEmpty && rawUsername != '@new_user')
            ? (rawUsername.startsWith('@') ? rawUsername : '@$rawUsername')
            : (fallbackUsername != null && fallbackUsername.isNotEmpty && fallbackUsername != '@okur')
                ? fallbackUsername
                : '@${resolvedName.toLowerCase().replaceAll(' ', '_')}';

        final resolvedImg = (u['profilePic'] ??
                u['photoURL'] ??
                u['photoUrl'] ??
                u['profileImageUrl'] ??
                u['avatarUrl'] ??
                u['avatar'] ??
                cleanFallbackImg)
            .toString();

        final res = {
          'uid': authorId,
          'name': resolvedName,
          'username': resolvedUsername,
          'image': resolvedImg,
          'isVerified': u['isVerified'] ?? isVerified ?? false,
          'isFounder': u['isFounder'] ?? isFounder ?? false,
          if (u['isFoundingAuthor'] == true) 'isFoundingAuthor': true,
          if (u['foundingAuthorNumber'] != null)
            'foundingAuthorNumber': u['foundingAuthorNumber'],
          'isPremium': UserBadgeWidget.isActivePremium(u),
          if (u['premiumExpiryDate'] != null)
            'premiumExpiryDate': u['premiumExpiryDate'],
        };
        _cache[authorId] = res;
        return res;
      }
    } catch (_) {}

    final res = {
      'uid': authorId,
      'name': hasValidName ? cleanFallbackName : 'Okur',
      'username': fallbackUsername ?? '@okur',
      'image': cleanFallbackImg,
      'isVerified': isVerified ?? false,
      'isFounder': isFounder ?? false,
      'isPremium': isPremium ?? false,
    };
    _cache[authorId] = res;
    return res;
  }
}
