import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart'; // For XFile
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:just_audio/just_audio.dart';

/// Service for managing voice notes on chapters
class VoiceNoteService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final AudioRecorder _recorder = AudioRecorder();
  final AudioPlayer _player = AudioPlayer();
  
  bool _isRecording = false;
  bool _isPlaying = false;
  String? _currentRecordingPath;
  String? _currentlyPlayingId;

  bool get isRecording => _isRecording;
  bool get isPlaying => _isPlaying;
  String? get currentlyPlayingId => _currentlyPlayingId;

  /// Start recording a voice note
  Future<bool> startRecording() async {
    try {
      if (await _recorder.hasPermission()) {
        final dir = await getTemporaryDirectory();
        _currentRecordingPath = '${dir.path}/voice_note_${DateTime.now().millisecondsSinceEpoch}.m4a';
        
        await _recorder.start(
          const RecordConfig(
            encoder: AudioEncoder.aacLc,
            bitRate: 128000,
            sampleRate: 44100,
          ),
          path: _currentRecordingPath!,
        );
        
        _isRecording = true;
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Error starting recording: $e');
      return false;
    }
  }

  /// Stop recording and get the file path
  Future<String?> stopRecording() async {
    try {
      final path = await _recorder.stop();
      _isRecording = false;
      return path;
    } catch (e) {
      debugPrint('Error stopping recording: $e');
      _isRecording = false;
      return null;
    }
  }

  /// Cancel the current recording
  Future<void> cancelRecording() async {
    try {
      await _recorder.stop();
      if (_currentRecordingPath != null) {
        final file = File(_currentRecordingPath!);
        if (await file.exists()) {
          await file.delete();
        }
      }
    } catch (e) {
      debugPrint('Error canceling recording: $e');
    } finally {
      _isRecording = false;
      _currentRecordingPath = null;
    }
  }

  /// Upload voice note to Firebase Storage and save to Firestore
  Future<String?> uploadVoiceNote({
    required String storyId,
    required String chapterId,
    required String filePath,
    required int paragraphIndex,
    required int duration,
  }) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return null;

      // Get user details
      final userDoc = await _firestore.collection('users').doc(user.uid).get();
      final userData = userDoc.data() ?? {};

      // Upload to Storage
      final file = File(filePath);
      final fileName = 'voice_notes/${storyId}/${chapterId}/${user.uid}_${DateTime.now().millisecondsSinceEpoch}.m4a';
      final ref = _storage.ref().child(fileName);
      
      if (kIsWeb) {
        final xfile = XFile(filePath);
        final bytes = await xfile.readAsBytes();
        await ref.putData(bytes, SettableMetadata(contentType: 'audio/m4a'));
      } else {
        await ref.putFile(file);
      }
      final audioUrl = await ref.getDownloadURL();

      // Save to Firestore
      final noteRef = _firestore
          .collection('stories')
          .doc(storyId)
          .collection('chapters')
          .doc(chapterId)
          .collection('voice_notes')
          .doc();

      await noteRef.set({
        'userId': user.uid,
        'userName': userData['displayName'] ?? 'Anonim',
        'userPhoto': userData['photoURL'] ?? '',
        'audioUrl': audioUrl,
        'duration': duration,
        'paragraphIndex': paragraphIndex,
        'timestamp': FieldValue.serverTimestamp(),
        'likes': 0,
      });

      // Clean up local file
      await file.delete();

      return noteRef.id;
    } catch (e) {
      debugPrint('Error uploading voice note: $e');
      return null;
    }
  }

  StreamSubscription<PlayerState>? _playerStateSub;

  /// Stream voice notes for a chapter (bounded)
  Stream<List<VoiceNote>> streamVoiceNotes({
    required String storyId,
    required String chapterId,
    int limit = 50,
  }) {
    return _firestore
        .collection('stories')
        .doc(storyId)
        .collection('chapters')
        .doc(chapterId)
        .collection('voice_notes')
        .orderBy('timestamp', descending: true)
        .limit(limit)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => VoiceNote.fromFirestore(doc))
            .toList());
  }

  /// Get voice notes for a specific paragraph (bounded)
  Stream<List<VoiceNote>> streamParagraphVoiceNotes({
    required String storyId,
    required String chapterId,
    required int paragraphIndex,
    int limit = 50,
  }) {
    return _firestore
        .collection('stories')
        .doc(storyId)
        .collection('chapters')
        .doc(chapterId)
        .collection('voice_notes')
        .where('paragraphIndex', isEqualTo: paragraphIndex)
        .orderBy('timestamp', descending: true)
        .limit(limit)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => VoiceNote.fromFirestore(doc))
            .toList());
  }

  /// Play a voice note
  Future<void> playVoiceNote(String noteId, String audioUrl) async {
    try {
      if (_isPlaying && _currentlyPlayingId == noteId) {
        await _player.pause();
        _isPlaying = false;
        return;
      }

      await _playerStateSub?.cancel();
      _playerStateSub = _player.playerStateStream.listen((state) {
        if (state.processingState == ProcessingState.completed) {
          _isPlaying = false;
          _currentlyPlayingId = null;
        }
      });

      await _player.setUrl(audioUrl);
      await _player.play();
      _isPlaying = true;
      _currentlyPlayingId = noteId;
    } catch (e) {
      debugPrint('Error playing voice note: $e');
    }
  }

  /// Stop playback
  Future<void> stopPlayback() async {
    await _player.stop();
    _isPlaying = false;
    _currentlyPlayingId = null;
  }

  /// Like a voice note
  Future<void> likeVoiceNote({
    required String storyId,
    required String chapterId,
    required String noteId,
  }) async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return;

    final noteRef = _firestore
        .collection('stories')
        .doc(storyId)
        .collection('chapters')
        .doc(chapterId)
        .collection('voice_notes')
        .doc(noteId);

    final likeRef = noteRef.collection('likes').doc(userId);
    final likeDoc = await likeRef.get();

    final batch = _firestore.batch();
    if (likeDoc.exists) {
      batch.delete(likeRef);
      batch.update(noteRef, {'likes': FieldValue.increment(-1)});
    } else {
      batch.set(likeRef, {'timestamp': FieldValue.serverTimestamp()});
      batch.update(noteRef, {'likes': FieldValue.increment(1)});
    }
    await batch.commit();
  }

  /// Delete own voice note
  Future<void> deleteVoiceNote({
    required String storyId,
    required String chapterId,
    required String noteId,
    required String audioUrl,
  }) async {
    try {
      // Delete from Storage
      final ref = _storage.refFromURL(audioUrl);
      await ref.delete();

      // Delete from Firestore
      await _firestore
          .collection('stories')
          .doc(storyId)
          .collection('chapters')
          .doc(chapterId)
          .collection('voice_notes')
          .doc(noteId)
          .delete();
    } catch (e) {
      debugPrint('Error deleting voice note: $e');
    }
  }

  /// Get recording amplitude for visualization
  Stream<double> get amplitudeStream async* {
    while (_isRecording) {
      try {
        final amplitude = await _recorder.getAmplitude();
        yield amplitude.current;
      } catch (_) {
        yield -160.0;
      }
      await Future.delayed(const Duration(milliseconds: 100));
    }
  }

  void dispose() {
    _playerStateSub?.cancel();
    _recorder.dispose();
    _player.dispose();
  }
}

/// Voice note data model
class VoiceNote {
  final String id;
  final String userId;
  final String userName;
  final String userPhoto;
  final String audioUrl;
  final int duration;
  final int paragraphIndex;
  final DateTime timestamp;
  final int likes;

  VoiceNote({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userPhoto,
    required this.audioUrl,
    required this.duration,
    required this.paragraphIndex,
    required this.timestamp,
    required this.likes,
  });

  factory VoiceNote.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return VoiceNote(
      id: doc.id,
      userId: data['userId'] ?? '',
      userName: data['userName'] ?? 'Anonim',
      userPhoto: data['userPhoto'] ?? '',
      audioUrl: data['audioUrl'] ?? '',
      duration: data['duration'] ?? 0,
      paragraphIndex: data['paragraphIndex'] ?? 0,
      timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
      likes: data['likes'] ?? 0,
    );
  }

  String get formattedDuration {
    final minutes = duration ~/ 60;
    final seconds = duration % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }
}
