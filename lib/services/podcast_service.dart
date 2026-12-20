import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart'; // For XFile
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:record/record.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';

/// Service for managing podcast/narration features
class PodcastService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final AudioRecorder _recorder = AudioRecorder();
  final AudioPlayer _player = AudioPlayer();

  bool _isRecording = false;
  bool _isPlaying = false;
  String? _currentRecordingPath;

  bool get isRecording => _isRecording;
  bool get isPlaying => _isPlaying;

  /// Available sound effects
  static const List<SoundEffect> availableEffects = [
    SoundEffect(id: 'rain', nameKey: 'effectRain', icon: '🌧️', categoryKey: 'categoryNature'),
    SoundEffect(id: 'thunder', nameKey: 'effectThunder', icon: '⛈️', categoryKey: 'categoryNature'),
    SoundEffect(id: 'wind', nameKey: 'effectWind', icon: '💨', categoryKey: 'categoryNature'),
    SoundEffect(id: 'fire', nameKey: 'effectFire', icon: '🔥', categoryKey: 'categoryNature'),
    SoundEffect(id: 'ocean', nameKey: 'effectOcean', icon: '🌊', categoryKey: 'categoryNature'),
    SoundEffect(id: 'birds', nameKey: 'effectBirds', icon: '🐦', categoryKey: 'categoryNature'),
    SoundEffect(id: 'footsteps', nameKey: 'effectFootsteps', icon: '👣', categoryKey: 'categoryAction'),
    SoundEffect(id: 'door', nameKey: 'effectDoor', icon: '🚪', categoryKey: 'categoryAction'),
    SoundEffect(id: 'knock', nameKey: 'effectKnock', icon: '🤛', categoryKey: 'categoryAction'),
    SoundEffect(id: 'glass', nameKey: 'effectGlass', icon: '💔', categoryKey: 'categoryAction'),
    SoundEffect(id: 'suspense', nameKey: 'effectSuspense', icon: '😰', categoryKey: 'categoryMusic'),
    SoundEffect(id: 'romantic', nameKey: 'effectRomantic', icon: '💕', categoryKey: 'categoryMusic'),
    SoundEffect(id: 'happy', nameKey: 'effectHappy', icon: '😊', categoryKey: 'categoryMusic'),
    SoundEffect(id: 'sad', nameKey: 'effectSad', icon: '😢', categoryKey: 'categoryMusic'),
    SoundEffect(id: 'horror', nameKey: 'effectHorror', icon: '👻', categoryKey: 'categoryMusic'),
    SoundEffect(id: 'crowd', nameKey: 'effectCrowd', icon: '👥', categoryKey: 'categoryAmbience'),
    SoundEffect(id: 'city', nameKey: 'effectCity', icon: '🏙️', categoryKey: 'categoryAmbience'),
    SoundEffect(id: 'forest', nameKey: 'effectForest', icon: '🌲', categoryKey: 'categoryAmbience'),
  ];

  // ==================== AUDIO FILE MANAGEMENT ====================

  /// Uploads an audio file and returns the download URL
  Future<String?> uploadAudioFile(String filePath, String pathPrefix) async {
    debugPrint('🟣 [PodcastService] Starting upload...');
    debugPrint('🟣 [PodcastService] File path: $filePath');
    debugPrint('🟣 [PodcastService] Target path: $pathPrefix');

    try {
      final file = File(filePath);
      if (!file.existsSync()) {
        debugPrint('🔴 [PodcastService] File does not exist at $filePath');
        return null;
      }

      final fileName = '${pathPrefix}_${DateTime.now().millisecondsSinceEpoch}.m4a';
      final ref = _storage.ref().child(fileName);
      
      debugPrint('🟣 [PodcastService] Uploading to ${ref.fullPath}');
      
      if (kIsWeb) {
        final xfile = XFile(filePath);
        final bytes = await xfile.readAsBytes();
        await ref.putData(
          bytes,
          SettableMetadata(
            contentType: 'audio/mp4',
            cacheControl: 'public, max-age=31536000',
          ),
        );
      } else {
        await ref.putFile(
          file,
          SettableMetadata(
            contentType: 'audio/mp4',
            cacheControl: 'public, max-age=31536000',
          ),
        );
      }
      
      final url = await ref.getDownloadURL();
      debugPrint('🟢 [PodcastService] Upload success: $url');
      return url;
    } catch (e) {
      debugPrint('🔴 [PodcastService] Error uploading audio: $e');
      return null;
    }
  }

  // ==================== NARRATION CRUD ====================

  /// Create a new narration for a chapter
  Future<String?> createNarration({
    required String storyId,
    required String chapterId,
    required String audioPath,
    required int duration,
    String? narratorName,
    String? chapterTitle,
    String? scriptContent,
    bool deleteLocalFileAfterUpload = false,
    List<NarrationSoundEffect> soundEffects = const [],
  }) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return null;

      final userDoc = await _firestore.collection('users').doc(user.uid).get();
      final userData = userDoc.data() ?? {};

      final resolvedName = (narratorName != null && narratorName.trim().isNotEmpty)
          ? narratorName.trim()
          : (userData['name']?.toString().trim().isNotEmpty == true
              ? userData['name'].toString().trim()
              : (userData['username']?.toString().trim().isNotEmpty == true
                  ? userData['username'].toString().trim()
                  : (userData['displayName']?.toString().trim().isNotEmpty == true
                      ? userData['displayName'].toString().trim()
                      : (user.displayName?.trim().isNotEmpty == true
                          ? user.displayName!.trim()
                          : 'Anonim'))));
      final resolvedPhoto = (userData['profilePic']?.toString().trim().isNotEmpty == true
          ? userData['profilePic'].toString().trim()
          : (userData['photoURL']?.toString().trim().isNotEmpty == true
              ? userData['photoURL'].toString().trim()
              : (user.photoURL ?? '')));

      // Check if user is the author
      final storyDoc = await _firestore.collection('stories').doc(storyId).get();
      final isAuthor = storyDoc.data()?['authorId'] == user.uid;

      // Upload audio
      final file = File(audioPath);
      final rawExt = audioPath.contains('.') ? audioPath.split('.').last.toLowerCase() : 'm4a';
      final extension = ['mp3', 'wav', 'webm', 'ogg', 'm4a', 'aac'].contains(rawExt) ? rawExt : 'm4a';
      final fileName = 'narrations/$storyId/$chapterId/${user.uid}_${DateTime.now().millisecondsSinceEpoch}.$extension';
      final ref = _storage.ref().child(fileName);

      final mimeType = extension == 'mp3'
          ? 'audio/mpeg'
          : extension == 'wav'
              ? 'audio/wav'
              : extension == 'webm'
                  ? 'audio/webm'
                  : extension == 'ogg'
                      ? 'audio/ogg'
                      : 'audio/mp4';
      final metadata = SettableMetadata(
        contentType: mimeType,
        cacheControl: 'public, max-age=31536000',
      );
      if (kIsWeb) {
        final xfile = XFile(audioPath);
        final bytes = await xfile.readAsBytes();
        await ref.putData(bytes, metadata);
      } else {
        await ref.putFile(file, metadata);
      }
      final audioUrl = await ref.getDownloadURL();

      // Save to Firestore
      final narrationRef = _firestore
          .collection('stories')
          .doc(storyId)
          .collection('chapters')
          .doc(chapterId)
          .collection('narrations')
          .doc();

      await narrationRef.set({
        'id': narrationRef.id,
        'narratorId': user.uid,
        'narratorName': resolvedName,
        'narratorPhoto': resolvedPhoto,
        'audioUrl': audioUrl,
        'duration': duration,
        'isOfficial': isAuthor,
        'votes': 0,
        'status': isAuthor ? 'approved' : 'pending',
        'soundEffects': soundEffects.map((e) => e.toMap()).toList(),
        'createdAt': FieldValue.serverTimestamp(),
      });

      // Clean up temporary recording safely (never delete user's imported external files)
      if (!kIsWeb && deleteLocalFileAfterUpload) {
        try {
          if (await file.exists()) await file.delete();
        } catch (_) {}
      }

      // If user is author, update or create the chapter document
      if (isAuthor) {
        final chapterRef = _firestore
            .collection('stories')
            .doc(storyId)
            .collection('chapters')
            .doc(chapterId);

        final chapterDoc = await chapterRef.get();
        final trimmedScript = scriptContent?.trim() ?? '';

        final chapterData = <String, dynamic>{
          'audioUrl': audioUrl,
          'duration': duration,
          'isAudioChapter': true,
          'hasAudio': true,
        };

        if (chapterTitle != null && chapterTitle.isNotEmpty) {
          chapterData['title'] = chapterTitle;
        }
        if (trimmedScript.isNotEmpty) {
          chapterData['content'] = trimmedScript;
          chapterData['wordCount'] = trimmedScript
              .split(RegExp(r'\s+'))
              .where((w) => w.isNotEmpty)
              .length;
        }

        if (!chapterDoc.exists) {
          chapterData['publishedDate'] = FieldValue.serverTimestamp();
          chapterData['content'] ??=
              'Audio Chapter: ${chapterTitle ?? "Audio Recording"}';
          chapterData['wordCount'] ??= 0;
          chapterData['status'] = 'published';
          chapterData['isPublished'] = true;
          chapterData['likes'] = 0;
          chapterData['comments'] = 0;

          await chapterRef.set(chapterData);

          await _firestore.collection('stories').doc(storyId).update({
            'stats.chapters': FieldValue.increment(1),
            'podcast.isEnabled': true,
            'hasAudio': true,
          });
        } else {
          await chapterRef.update(chapterData);
          await _firestore.collection('stories').doc(storyId).update({
            'podcast.isEnabled': true,
            'hasAudio': true,
          });
        }
      }

      return narrationRef.id;
    } catch (e) {
      debugPrint('Error creating narration: $e');
      rethrow;
    }
  }

  /// Get all narrations for a chapter
  Stream<List<Narration>> streamNarrations({
    required String storyId,
    required String chapterId,
  }) {
    return _firestore
        .collection('stories')
        .doc(storyId)
        .collection('chapters')
        .doc(chapterId)
        .collection('narrations')
        .where('status', isEqualTo: 'approved')
        .orderBy('votes', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => Narration.fromFirestore(doc)).toList());
  }

  /// Get pending narrations (for moderation)
  Stream<List<Narration>> streamPendingNarrations({
    required String storyId,
    required String chapterId,
  }) {
    return _firestore
        .collection('stories')
        .doc(storyId)
        .collection('chapters')
        .doc(chapterId)
        .collection('narrations')
        .where('status', isEqualTo: 'pending')
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => Narration.fromFirestore(doc)).toList());
  }

  // ==================== VOTING ====================

  /// Vote for a narration
  Future<void> voteNarration({
    required String storyId,
    required String chapterId,
    required String narrationId,
    required bool isUpvote,
  }) async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return;

    final narrationRef = _firestore
        .collection('stories')
        .doc(storyId)
        .collection('chapters')
        .doc(chapterId)
        .collection('narrations')
        .doc(narrationId);

    final voteRef = narrationRef.collection('votes').doc(userId);
    final voteDoc = await voteRef.get();

    final batch = _firestore.batch();

    if (voteDoc.exists) {
      final previousVote = voteDoc.data()?['isUpvote'] as bool?;
      if (previousVote == isUpvote) {
        // Remove vote
        batch.delete(voteRef);
        batch.update(narrationRef, {
          'votes': FieldValue.increment(isUpvote ? -1 : 1),
        });
      } else {
        // Change vote
        batch.update(voteRef, {'isUpvote': isUpvote});
        batch.update(narrationRef, {
          'votes': FieldValue.increment(isUpvote ? 2 : -2),
        });
      }
    } else {
      // New vote
      batch.set(voteRef, {
        'isUpvote': isUpvote,
        'timestamp': FieldValue.serverTimestamp(),
      });
      batch.update(narrationRef, {
        'votes': FieldValue.increment(isUpvote ? 1 : -1),
      });
    }

    await batch.commit();
  }

  // ==================== MODERATION ====================

  /// Approve or reject a narration (author only)
  Future<void> moderateNarration({
    required String storyId,
    required String chapterId,
    required String narrationId,
    required bool approve,
  }) async {
    await _firestore
        .collection('stories')
        .doc(storyId)
        .collection('chapters')
        .doc(chapterId)
        .collection('narrations')
        .doc(narrationId)
        .update({
      'status': approve ? 'approved' : 'rejected',
      'moderatedAt': FieldValue.serverTimestamp(),
    });
  }

  // ==================== PODCAST SETTINGS ====================

  /// Enable/disable podcast mode for a story
  Future<void> togglePodcastMode({
    required String storyId,
    required bool enabled,
  }) async {
    await _firestore.collection('stories').doc(storyId).update({
      'podcast.isEnabled': enabled,
    });
  }

  /// Update podcast settings
  Future<void> updatePodcastSettings({
    required String storyId,
    bool? allowCommunityNarrations,
    int? price,
  }) async {
    final updates = <String, dynamic>{};
    if (allowCommunityNarrations != null) {
      updates['podcast.allowCommunityNarrations'] = allowCommunityNarrations;
    }
    if (price != null) {
      updates['podcast.price'] = price;
    }
    if (updates.isNotEmpty) {
      await _firestore.collection('stories').doc(storyId).update(updates);
    }
  }

  /// Get podcast settings
  Future<PodcastSettings?> getPodcastSettings(String storyId) async {
    final doc = await _firestore.collection('stories').doc(storyId).get();
    final podcastData = doc.data()?['podcast'] as Map<String, dynamic>?;
    if (podcastData == null) return null;
    return PodcastSettings.fromMap(podcastData);
  }

  // ==================== RECORDING ====================

  Future<bool> startRecording() async {
    try {
      debugPrint('🟣 [PodcastService] Checking permissions...');
      if (await _recorder.hasPermission()) {
        final dir = await getTemporaryDirectory();
        _currentRecordingPath = '${dir.path}/narration_${DateTime.now().millisecondsSinceEpoch}.m4a';
        
        debugPrint('🟣 [PodcastService] Starting recording at $_currentRecordingPath');
        
        // Use mono 44.1kHz AAC with explicit mic source + legacy fallback for broad device compatibility
        try {
          await _recorder.start(
            const RecordConfig(
              encoder: AudioEncoder.aacLc,
              bitRate: 128000,
              sampleRate: 44100,
              numChannels: 1,
              androidConfig: AndroidRecordConfig(
                audioSource: AndroidAudioSource.mic,
              ),
            ),
            path: _currentRecordingPath!,
          );
        } catch (primaryErr) {
          debugPrint(
              '🟠 [PodcastService] Primary recorder failed ($primaryErr), retrying legacy...');
          await _recorder.start(
            const RecordConfig(
              encoder: AudioEncoder.aacLc,
              bitRate: 128000,
              sampleRate: 44100,
              numChannels: 1,
              androidConfig: AndroidRecordConfig(
                useLegacy: true,
                audioSource: AndroidAudioSource.mic,
              ),
            ),
            path: _currentRecordingPath!,
          );
        }
        
        _isRecording = true;
        debugPrint('🟢 [PodcastService] Recording started successfully');
        return true;
      }
      debugPrint('🔴 [PodcastService] Permission denied');
      return false;
    } catch (e) {
      debugPrint('🔴 [PodcastService] Error starting recording: $e');
      return false;
    }
  }

  Future<String?> stopRecording() async {
    try {
      final path = await _recorder.stop();
      _isRecording = false;
      _isPaused = false;
      return path;
    } catch (e) {
      debugPrint('Error stopping recording: $e');
      _isRecording = false;
      _isPaused = false;
      return null;
    }
  }

  Future<void> pauseRecording() async {
    try {
      await _recorder.pause();
      _isPaused = true;
    } catch (e) {
      debugPrint('Error pausing recording: $e');
    }
  }

  Future<void> resumeRecording() async {
    try {
      await _recorder.resume();
      _isPaused = false;
    } catch (e) {
      debugPrint('Error resuming recording: $e');
    }
  }

  bool _isPaused = false;
  bool get isPaused => _isPaused;

  Future<double> getAmplitude() async {
    try {
      final amp = await _recorder.getAmplitude();
      return amp.current; // Returns dB value typically -160 to 0
    } catch (e) {
      return -160.0;
    }
  }

  // ==================== PLAYBACK ====================

  Future<void> playNarration(Narration narration) async {
    try {
      await _player.setUrl(narration.audioUrl);
      await _player.play();
      _isPlaying = true;
    } catch (e) {
      debugPrint('Error playing narration: $e');
    }
  }

  Future<void> playPreview(String filePath) async {
    try {
      await _player.setFilePath(filePath);
      await _player.play();
      _isPlaying = true;
    } catch (e) {
      debugPrint('Error playing preview: $e');
    }
  }

  Future<void> pausePlayback() async {
    await _player.pause();
    _isPlaying = false;
  }

  Future<void> stopPlayback() async {
    await _player.stop();
    _isPlaying = false;
  }

  Future<void> seekTo(Duration position) async {
    await _player.seek(position);
  }

  Future<void> setSpeed(double speed) async {
    await _player.setSpeed(speed);
  }

  Stream<Duration> get positionStream => _player.positionStream;
  Stream<Duration?> get durationStream => _player.durationStream;

  // ==================== NEW: DOWNLOAD & SHARE ====================

  /// Download narration for offline listening
  Future<String?> downloadNarration({
    required String narrationId,
    required String audioUrl,
    required String storyId,
    required String chapterId,
  }) async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final downloadDir = Directory('${dir.path}/offline_narrations');
      if (!await downloadDir.exists()) {
        await downloadDir.create(recursive: true);
      }

      final filePath = '${downloadDir.path}/$narrationId.m4a';
      final file = File(filePath);

      // Download using HTTP
      final response = await HttpClient().getUrl(Uri.parse(audioUrl));
      final httpResponse = await response.close();
      await httpResponse.pipe(file.openWrite());

      // Save metadata to Firestore for offline access
      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId != null) {
        await _firestore
            .collection('users')
            .doc(userId)
            .collection('downloaded_narrations')
            .doc(narrationId)
            .set({
          'narrationId': narrationId,
          'storyId': storyId,
          'chapterId': chapterId,
          'localPath': filePath,
          'downloadedAt': FieldValue.serverTimestamp(),
        });
      }

      return filePath;
    } catch (e) {
      debugPrint('Download error: $e');
      return null;
    }
  }

  /// Check if narration is downloaded
  Future<String?> getOfflinePath(String narrationId) async {
    try {
      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId == null) return null;

      final doc = await _firestore
          .collection('users')
          .doc(userId)
          .collection('downloaded_narrations')
          .doc(narrationId)
          .get();

      if (!doc.exists) return null;

      final localPath = doc.data()?['localPath'] as String?;
      if (localPath != null && await File(localPath).exists()) {
        return localPath;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Delete downloaded narration
  Future<void> deleteDownload(String narrationId) async {
    try {
      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId == null) return;

      final doc = await _firestore
          .collection('users')
          .doc(userId)
          .collection('downloaded_narrations')
          .doc(narrationId)
          .get();

      if (doc.exists) {
        final localPath = doc.data()?['localPath'] as String?;
        if (localPath != null) {
          final file = File(localPath);
          if (await file.exists()) {
            await file.delete();
          }
        }
        await doc.reference.delete();
      }
    } catch (e) {
      debugPrint('Delete download error: $e');
    }
  }

  /// Generate shareable link with timestamp
  String generateShareLink({
    required String storyId,
    required String chapterId,
    required String narrationId,
    Duration? timestamp,
  }) {
    final baseUrl = 'https://codexstories.com/read';
    var link = '$baseUrl/$storyId/$chapterId?narration=$narrationId';
    if (timestamp != null) {
      final seconds = timestamp.inSeconds;
      link += '&t=$seconds';
    }
    return link;
  }

  // ==================== BOOKMARKS ====================

  /// Add bookmark at specific position
  Future<void> addBookmark({
    required String narrationId,
    required String storyId,
    required String chapterId,
    required Duration position,
    String? note,
  }) async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return;

    await _firestore
        .collection('users')
        .doc(userId)
        .collection('bookmarks')
        .add({
      'narrationId': narrationId,
      'storyId': storyId,
      'chapterId': chapterId,
      'positionMs': position.inMilliseconds,
      'note': note ?? '',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  /// Get bookmarks for a narration
  Stream<List<AudioBookmark>> streamBookmarks(String narrationId) {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return Stream.value([]);

    return _firestore
        .collection('users')
        .doc(userId)
        .collection('bookmarks')
        .where('narrationId', isEqualTo: narrationId)
        .orderBy('positionMs')
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => AudioBookmark.fromFirestore(doc)).toList());
  }

  /// Delete bookmark
  Future<void> deleteBookmark(String bookmarkId) async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return;

    await _firestore
        .collection('users')
        .doc(userId)
        .collection('bookmarks')
        .doc(bookmarkId)
        .delete();
  }

  // ==================== SCRIPT TIMESTAMPS ====================

  /// Save script timestamps (paragraph -> time mapping)
  Future<void> saveScriptTimestamps({
    required String narrationId,
    required List<ScriptTimestamp> timestamps,
    String? storyId,
    String? chapterId,
  }) async {
    final payload = {
      'scriptTimestamps': timestamps.map((t) => t.toMap()).toList(),
    };

    if (storyId != null && chapterId != null) {
      await _firestore
          .collection('stories')
          .doc(storyId)
          .collection('chapters')
          .doc(chapterId)
          .collection('narrations')
          .doc(narrationId)
          .update(payload);
      return;
    }

    final snapshot = await _firestore
        .collectionGroup('narrations')
        .where('id', isEqualTo: narrationId)
        .limit(1)
        .get();
    if (snapshot.docs.isEmpty) return;

    await snapshot.docs.first.reference.update(payload);
  }

  void dispose() {
    _recorder.dispose();
    _player.dispose();
  }
}

// ==================== DATA MODELS ====================

class SoundEffect {
  final String id;
  final String nameKey;
  final String icon;
  final String categoryKey;

  const SoundEffect({
    required this.id,
    required this.nameKey,
    required this.icon,
    required this.categoryKey,
  });
}

class NarrationSoundEffect {
  final String effectId;
  final int startTimeMs;
  final int durationMs;
  final double volume;

  NarrationSoundEffect({
    required this.effectId,
    required this.startTimeMs,
    this.durationMs = 5000,
    this.volume = 0.5,
  });

  Map<String, dynamic> toMap() => {
        'effectId': effectId,
        'startTimeMs': startTimeMs,
        'durationMs': durationMs,
        'volume': volume,
      };

  factory NarrationSoundEffect.fromMap(Map<String, dynamic> map) {
    return NarrationSoundEffect(
      effectId: map['effectId'] ?? '',
      startTimeMs: map['startTimeMs'] ?? 0,
      durationMs: map['durationMs'] ?? 5000,
      volume: (map['volume'] ?? 0.5).toDouble(),
    );
  }
}

class Narration {
  final String id;
  final String narratorId;
  final String narratorName;
  final String narratorPhoto;
  final String audioUrl;
  final int duration;
  final bool isOfficial;
  final int votes;
  final String status;
  final List<NarrationSoundEffect> soundEffects;
  final DateTime createdAt;

  Narration({
    required this.id,
    required this.narratorId,
    required this.narratorName,
    required this.narratorPhoto,
    required this.audioUrl,
    required this.duration,
    required this.isOfficial,
    required this.votes,
    required this.status,
    required this.soundEffects,
    required this.createdAt,
  });

  factory Narration.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Narration(
      id: doc.id,
      narratorId: data['narratorId'] ?? '',
      narratorName: data['narratorName'] ?? 'Anonim',
      narratorPhoto: data['narratorPhoto'] ?? '',
      audioUrl: data['audioUrl'] ?? '',
      duration: data['duration'] ?? 0,
      isOfficial: data['isOfficial'] ?? false,
      votes: data['votes'] ?? 0,
      status: data['status'] ?? 'pending',
      soundEffects: (data['soundEffects'] as List<dynamic>?)
              ?.map((e) => NarrationSoundEffect.fromMap(e))
              .toList() ??
          [],
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  String get formattedDuration {
    final minutes = duration ~/ 60;
    final seconds = duration % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }
}

class PodcastSettings {
  final bool isEnabled;
  final String? officialNarratorId;
  final bool allowCommunityNarrations;
  final int price;

  PodcastSettings({
    this.isEnabled = false,
    this.officialNarratorId,
    this.allowCommunityNarrations = true,
    this.price = 0,
  });

  factory PodcastSettings.fromMap(Map<String, dynamic> map) {
    return PodcastSettings(
      isEnabled: map['isEnabled'] ?? false,
      officialNarratorId: map['officialNarratorId'],
      allowCommunityNarrations: map['allowCommunityNarrations'] ?? true,
      price: map['price'] ?? 0,
    );
  }
}

/// Audio bookmark model
class AudioBookmark {
  final String id;
  final String narrationId;
  final String storyId;
  final String chapterId;
  final Duration position;
  final String note;
  final DateTime createdAt;

  AudioBookmark({
    required this.id,
    required this.narrationId,
    required this.storyId,
    required this.chapterId,
    required this.position,
    required this.note,
    required this.createdAt,
  });

  factory AudioBookmark.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return AudioBookmark(
      id: doc.id,
      narrationId: data['narrationId'] ?? '',
      storyId: data['storyId'] ?? '',
      chapterId: data['chapterId'] ?? '',
      position: Duration(milliseconds: data['positionMs'] ?? 0),
      note: data['note'] ?? '',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  String get formattedPosition {
    final minutes = position.inMinutes;
    final seconds = position.inSeconds.remainder(60);
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }
}

/// Script timestamp for karaoke-style sync
class ScriptTimestamp {
  final int paragraphIndex;
  final Duration startTime;
  final Duration? endTime;
  final String text;

  ScriptTimestamp({
    required this.paragraphIndex,
    required this.startTime,
    this.endTime,
    required this.text,
  });

  Map<String, dynamic> toMap() => {
    'paragraphIndex': paragraphIndex,
    'startTimeMs': startTime.inMilliseconds,
    'endTimeMs': endTime?.inMilliseconds,
    'text': text,
  };

  factory ScriptTimestamp.fromMap(Map<String, dynamic> map) {
    return ScriptTimestamp(
      paragraphIndex: map['paragraphIndex'] ?? 0,
      startTime: Duration(milliseconds: map['startTimeMs'] ?? 0),
      endTime: map['endTimeMs'] != null 
          ? Duration(milliseconds: map['endTimeMs']) 
          : null,
      text: map['text'] ?? '',
    );
  }
}

/// Background music option
class BackgroundMusicOption {
  final String id;
  final String nameKey;
  final String icon;
  final String assetPath;

  const BackgroundMusicOption({
    required this.id,
    required this.nameKey,
    required this.icon,
    required this.assetPath,
  });

  static const List<BackgroundMusicOption> options = [
    BackgroundMusicOption(id: 'rain', nameKey: 'bgMusicRain', icon: '🌧️', assetPath: 'assets/audio/rain.mp3'),
    BackgroundMusicOption(id: 'forest', nameKey: 'bgMusicForest', icon: '🌲', assetPath: 'assets/audio/forest.mp3'),
    BackgroundMusicOption(id: 'piano', nameKey: 'bgMusicPiano', icon: '🎹', assetPath: 'assets/audio/piano.mp3'),
    BackgroundMusicOption(id: 'lofi', nameKey: 'bgMusicLofi', icon: '🎧', assetPath: 'assets/audio/lofi.mp3'),
    BackgroundMusicOption(id: 'ocean', nameKey: 'bgMusicOcean', icon: '🌊', assetPath: 'assets/audio/ocean.mp3'),
    BackgroundMusicOption(id: 'cafe', nameKey: 'bgMusicCafe', icon: '☕', assetPath: 'assets/audio/cafe.mp3'),
  ];
}
