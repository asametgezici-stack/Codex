import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../database/app_database.dart';
import '../database/models/cached_user.dart';

class LeaderboardService {
  
  /// Get leaderboard for a specific metric
  /// Strategy: Cache First -> Network -> Update Cache
  static Future<List<CachedUser>> getLeaderboard(String metricKey) async {
    final connectivity = await Connectivity().checkConnectivity();
    final isOffline = connectivity.contains(ConnectivityResult.none);

    // 1. If online, fetch from network and update cache
    if (!isOffline) {
      try {
        // "stats.words" -> orderBy "stats.words"
        final snapshot = await FirebaseFirestore.instance
            .collection('users')
            .orderBy(metricKey, descending: true)
            .limit(25)
            .get();

        final users = <CachedUser>[];
        for (var doc in snapshot.docs) {
          final data = doc.data();
          if (data['isDeleted'] == true || data['deleted'] == true || data['status'] == 'deleted') {
            continue;
          }
          final user = CachedUser.fromFirestore(data, doc.id);
          await AppDatabase.saveUser(user);
          users.add(user);
          if (users.length >= 10) break;
        }
        
        // Save leaderboard list to cache? 
        // For now we just cache the users. 
        // To be strictly offline-first for THIS list, we would need to store the list of IDs for this metric.
        // But simply returning the fresh list is enough for online.
        
        return users;
      } catch (e) {
        debugPrint("Error fetching leaderboard: $e");
      }
    }

    // 2. Offline Fallback: Query local cache
    // We get all cached users and sort them manually
    // This is expensive if we have thousands of users, but we likely only have hundreds cached.
    final allUsers = AppDatabase.getAllUsers();
    
    // Sort manually based on metric
    allUsers.sort((a, b) {
      final scoreA = getScore(a, metricKey);
      final scoreB = getScore(b, metricKey);
      return scoreB.compareTo(scoreA); // Descending
    });

    return allUsers.take(10).toList();
  }
  
  static int getScore(dynamic userOrMap, String metricKey) {
    try {
      Map<String, dynamic> stats;
      
      if (userOrMap is CachedUser) {
        stats = userOrMap.stats ?? {};
      } else if (userOrMap is Map<String, dynamic>) {
        stats = userOrMap['stats'] as Map<String, dynamic>? ?? {};
      } else {
        return 0;
      }

      final key = metricKey.split('.')[1]; // e.g., "words" from "stats.words"

      if (key == "published_stories" || key == "books") {
        return (stats['works'] as num?)?.toInt() ?? 0;
      }
      return (stats[key] as num?)?.toInt() ?? 0;
    } catch (e) {
      return 0;
    }
  }
}

