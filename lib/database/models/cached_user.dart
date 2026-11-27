import 'package:hive/hive.dart';
import 'package:flutter/foundation.dart';

class CachedUser extends HiveObject {
  String uid;
  String username;
  String? displayName;
  String? photoURL;
  String? bio;
  String? email;
  bool isPremium;
  bool isVerified;
  String? role;
  Map<String, dynamic>? stats;
  int? coinBalance;
  DateTime cachedAt;
  DateTime? lastSyncedAt;

  CachedUser({
    required this.uid,
    required this.username,
    this.displayName,
    this.photoURL,
    this.bio,
    this.email,
    required this.isPremium,
    required this.isVerified,
    this.role,
    this.stats,
    this.coinBalance,
    required this.cachedAt,
    this.lastSyncedAt,
  });

  // Check if cache is stale (older than 15 minutes for user profile)
  bool isStale() {
    final now = DateTime.now();
    final age = now.difference(lastSyncedAt ?? cachedAt);
    return age.inMinutes > 15;
  }

  // Convert from Firestore DocumentSnapshot
  factory CachedUser.fromFirestore(Map<String, dynamic> data, String uid) {
    // Sanitize stats map to convert Timestamp values to DateTime for Hive compatibility
    Map<String, dynamic>? sanitizedStats;
    if (data['stats'] != null) {
      sanitizedStats = Map<String, dynamic>.from(data['stats']);
      sanitizedStats.forEach((key, value) {
        if (value is DateTime) {
          // Already DateTime, keep it
        } else if (value.runtimeType.toString() == 'Timestamp') {
          // Use dynamic check for Timestamp to avoid direct dependency/crash if type is unknown
          try {
            sanitizedStats![key] = (value as dynamic).toDate();
          } catch (e) {
            debugPrint('⚠️ Error converting timestamp key $key: $e');
          }
        }
      });
    }

    final rawName = data['name']?.toString().trim() ?? '';
    final rawDisplayName = data['displayName']?.toString().trim() ?? '';
    final rawUsername = data['username']?.toString().trim() ?? '';
    final resolvedDisplayName = (rawName.isNotEmpty && rawName.toLowerCase() != 'user' && rawName.toLowerCase() != 'users')
        ? rawName
        : (rawDisplayName.isNotEmpty && rawDisplayName.toLowerCase() != 'user' && rawDisplayName.toLowerCase() != 'users')
            ? rawDisplayName
            : (rawUsername.isNotEmpty && rawUsername != '@new_user')
                ? rawUsername.replaceAll('@', '')
                : 'Okur';

    final resolvedPhotoURL = (data['profilePic'] ??
            data['photoURL'] ??
            data['photoUrl'] ??
            data['profileImageUrl'] ??
            data['avatarUrl'] ??
            data['avatar'])
        ?.toString();

    return CachedUser(
      uid: uid,
      username: data['username'] ?? '',
      displayName: resolvedDisplayName,
      photoURL: resolvedPhotoURL,
      bio: data['bio'],
      email: data['email'],
      isPremium: data['isPremium'] ?? false,
      isVerified: data['isVerified'] ?? false,
      role: data['role'],
      stats: sanitizedStats,
      coinBalance: (data['coinBalance'] ?? data['codexCoins']) as int?,
      cachedAt: DateTime.now(),
      lastSyncedAt: DateTime.now(),
    );
  }

  // Convert to Map
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'username': username,
      'name': displayName ?? username,
      'displayName': displayName ?? username,
      'photoURL': photoURL,
      'profilePic': photoURL,
      'bio': bio,
      'email': email,
      'isPremium': isPremium,
      'isVerified': isVerified,
      'role': role,
      'stats': stats,
      'coinBalance': coinBalance,
      'codexCoins': coinBalance,
      'cachedAt': cachedAt.toIso8601String(),
      'lastSyncedAt': lastSyncedAt?.toIso8601String(),
    };
  }
}
