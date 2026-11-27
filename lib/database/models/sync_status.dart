import 'package:hive/hive.dart';

class SyncStatus extends HiveObject {
  String collectionName;
  DateTime lastSyncTime;
  int itemsSynced;
  bool isFullSync;
  String? errorMessage;

  SyncStatus({
    required this.collectionName,
    required this.lastSyncTime,
    required this.itemsSynced,
    required this.isFullSync,
    this.errorMessage,
  });

  // Check if it's time to sync again (30 minutes)
  bool shouldSync() {
    final now = DateTime.now();
    final age = now.difference(lastSyncTime);
    return age.inMinutes > 30;
  }

  // Convert to Map
  Map<String, dynamic> toMap() {
    return {
      'collectionName': collectionName,
      'lastSyncTime': lastSyncTime.toIso8601String(),
      'itemsSynced': itemsSynced,
      'isFullSync': isFullSync,
      'errorMessage': errorMessage,
    };
  }
}
