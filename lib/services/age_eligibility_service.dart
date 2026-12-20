import 'package:cloud_firestore/cloud_firestore.dart';

class AgeEligibilityService {
  static bool isMatureStory(Map<String, dynamic> story) {
    if (story['isMature'] == true) return true;
    final rawCategories = story['categories'];
    final categories = rawCategories is List
        ? rawCategories.map((category) => category.toString()).toSet()
        : <String>{};
    return categories.contains('Yetişkin') ||
        story['category']?.toString() == 'Yetişkin';
  }

  /// Parses a stored birth date (`YYYY-MM-DD`, `DD/MM/YYYY`, `Timestamp`, or `DateTime`)
  /// and returns age in years, or `null` when unavailable/unparseable.
  static int? calculateAgeFromBirthDate(dynamic rawBirthDate) {
    if (rawBirthDate == null) return null;
    DateTime? parsed;
    if (rawBirthDate is Timestamp) {
      parsed = rawBirthDate.toDate();
    } else if (rawBirthDate is DateTime) {
      parsed = rawBirthDate;
    } else if (rawBirthDate is String) {
      final trimmed = rawBirthDate.trim();
      if (trimmed.isEmpty) return null;
      parsed = DateTime.tryParse(trimmed);
      if (parsed == null) {
        final clean = trimmed.replaceAll('.', '/').replaceAll('-', '/');
        final parts = clean.split('/');
        if (parts.length == 3) {
          final a = int.tryParse(parts[0]);
          final b = int.tryParse(parts[1]);
          final c = int.tryParse(parts[2]);
          if (a != null && b != null && c != null) {
            if (a > 1900) {
              parsed = DateTime(a, b, c);
            } else if (c > 1900) {
              parsed = DateTime(c, b, a);
            }
          }
        }
      }
    }
    if (parsed == null) return null;
    final now = DateTime.now();
    int age = now.year - parsed.year;
    if (now.month < parsed.month ||
        (now.month == parsed.month && now.day < parsed.day)) {
      age--;
    }
    return age;
  }

  /// Returns `true` when the provided profile/account data indicates a minor
  /// user (ages 13–17) whose followers/following lists must remain private.
  static bool isMinorProfileData(Map<String, dynamic>? data) {
    if (data == null) return false;
    if (data['hideFollowLists'] == true || data['isMinor'] == true) {
      return true;
    }
    final level = data['ageDeclarationLevel']?.toString().trim();
    if (level == '13_plus') return true;
    final minAge = (data['ageDeclarationMinimum'] as num?)?.toInt();
    if (minAge == 13) return true;
    final age = calculateAgeFromBirthDate(data['birthDate']);
    if (age != null && age < 18) return true;
    return false;
  }

  static Future<bool> canAccessMatureContent(
    String uid,
  ) async {
    final normalizedUid = uid.trim();
    if (normalizedUid.isEmpty) return false;

    try {
      final results = await Future.wait([
        FirebaseFirestore.instance
            .collection('users')
            .doc(normalizedUid)
            .collection('private')
            .doc('account')
            .get(),
        FirebaseFirestore.instance
            .collection('users')
            .doc(normalizedUid)
            .get(),
      ]);
      final privateAccount = results[0].data();
      final publicProfile = results[1].data();
      final isDeclaredAdult = privateAccount?['ageDeclarationVersion'] == 2 &&
          privateAccount?['ageDeclarationLevel'] == '18_plus';
      if (!isDeclaredAdult) return false;
      // Respect user's explicit Settings adult content preference (isAdultMode).
      if (publicProfile?['isAdultMode'] == false) return false;
      return true;
    } catch (_) {
      // Unknown age is treated as under 18, so mature stories remain hidden.
      return false;
    }
  }

}
