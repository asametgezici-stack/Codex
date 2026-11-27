import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:async';

class VoiceChatService {
  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  MediaStream? _localStream;
  final Map<String, RTCPeerConnection> _peerConnections = {};
  final Map<String, MediaStream> _remoteStreams = {};

  final StreamController<Map<String, MediaStream>> _streamsController = StreamController.broadcast();
  Stream<Map<String, MediaStream>> get remoteStreamsStream => _streamsController.stream;

  bool _isMuted = false;
  bool get isMuted => _isMuted;

  Map<String, dynamic> configuration = {
    'iceServers': [
      {'urls': 'stun:stun.l.google.com:19302'},
      {'urls': 'stun:stun1.l.google.com:19302'},
    ]
  };

  Future<void> init() async {
    final Map<String, dynamic> mediaConstraints = {
      'audio': true,
      'video': false,
    };
    _localStream = await navigator.mediaDevices.getUserMedia(mediaConstraints);
  }

  Future<void> joinRoom(String channelId, String roomId) async {
    if (_localStream == null) await init();
    final String currentUserId = _auth.currentUser!.uid;

    final roomRef = _firestore
        .collection('channels')
        .doc(channelId)
        .collection('rooms')
        .doc(roomId)
        .collection('webrtc_signaling');

    // 1. Announce presence
    await roomRef.doc(currentUserId).set({
      'joinedAt': FieldValue.serverTimestamp(),
      'name': _auth.currentUser!.displayName ?? 'User',
    });

    // 2. Listen for other participants
    roomRef.snapshots().listen((snapshot) async {
      for (var change in snapshot.docChanges) {
        final otherUserId = change.doc.id;
        if (otherUserId == currentUserId) continue;

        if (change.type == DocumentChangeType.added) {
          // New person joined, initiate call if we joined earlier (or based on ID comparison)
          // Simple rule: alphabetical ID comparison to decide who initiates
          if (currentUserId.compareTo(otherUserId) < 0) {
            await _createPeerConnection(channelId, roomId, otherUserId, true);
          }
        } else if (change.type == DocumentChangeType.removed) {
          _closePeerConnection(otherUserId);
        }
      }
    });

    // 3. Listen for incoming offers/answers/candidates targeting us
    _firestore
        .collection('channels')
        .doc(channelId)
        .collection('rooms')
        .doc(roomId)
        .collection('webrtc_signaling')
        .doc(currentUserId)
        .collection('messages')
        .snapshots()
        .listen((snapshot) async {
      for (var change in snapshot.docChanges) {
        if (change.type == DocumentChangeType.added) {
          final data = change.doc.data()!;
          final fromId = data['from'];
          final type = data['type'];

          if (type == 'offer') {
            await _handleOffer(channelId, roomId, fromId, data['sdp']);
          } else if (type == 'answer') {
            await _handleAnswer(fromId, data['sdp']);
          } else if (type == 'candidate') {
            await _handleCandidate(fromId, data['candidate']);
          }
          
          // Cleanup message after processing
          await change.doc.reference.delete();
        }
      }
    });
  }

  Future<void> _createPeerConnection(String channelId, String roomId, String otherUserId, bool isOffer) async {
    final pc = await createPeerConnection(configuration);
    _peerConnections[otherUserId] = pc;

    _localStream?.getTracks().forEach((track) {
      pc.addTrack(track, _localStream!);
    });

    pc.onIceCandidate = (candidate) {
      _sendSignalingMessage(channelId, roomId, otherUserId, {
        'type': 'candidate',
        'candidate': {
          'candidate': candidate.candidate,
          'sdpMid': candidate.sdpMid,
          'sdpMLineIndex': candidate.sdpMLineIndex,
        }
      });
    };

    pc.onTrack = (event) {
      if (event.streams.isNotEmpty) {
        _remoteStreams[otherUserId] = event.streams[0];
        _streamsController.add(Map.from(_remoteStreams));
      }
    };

    if (isOffer) {
      final offer = await pc.createOffer();
      await pc.setLocalDescription(offer);
      await _sendSignalingMessage(channelId, roomId, otherUserId, {
        'type': 'offer',
        'sdp': offer.sdp,
      });
    }
  }

  Future<void> _handleOffer(String channelId, String roomId, String fromId, String sdp) async {
    await _createPeerConnection(channelId, roomId, fromId, false);
    final pc = _peerConnections[fromId]!;
    await pc.setRemoteDescription(RTCSessionDescription(sdp, 'offer'));
    
    final answer = await pc.createAnswer();
    await pc.setLocalDescription(answer);
    
    await _sendSignalingMessage(channelId, roomId, fromId, {
      'type': 'answer',
      'sdp': answer.sdp,
    });
  }

  Future<void> _handleAnswer(String fromId, String sdp) async {
    final pc = _peerConnections[fromId];
    if (pc != null) {
      await pc.setRemoteDescription(RTCSessionDescription(sdp, 'answer'));
    }
  }

  Future<void> _handleCandidate(String fromId, Map<String, dynamic> candidate) async {
    final pc = _peerConnections[fromId];
    if (pc != null) {
      await pc.addCandidate(RTCIceCandidate(
        candidate['candidate'],
        candidate['sdpMid'],
        candidate['sdpMLineIndex'],
      ));
    }
  }

  Future<void> _sendSignalingMessage(String channelId, String roomId, String toId, Map<String, dynamic> message) async {
    message['from'] = _auth.currentUser!.uid;
    message['timestamp'] = FieldValue.serverTimestamp();
    
    await _firestore
        .collection('channels')
        .doc(channelId)
        .collection('rooms')
        .doc(roomId)
        .collection('webrtc_signaling')
        .doc(toId)
        .collection('messages')
        .add(message);
  }

  void _closePeerConnection(String userId) {
    _peerConnections[userId]?.close();
    _peerConnections.remove(userId);
    _remoteStreams.remove(userId);
    _streamsController.add(Map.from(_remoteStreams));
  }

  Future<void> toggleMute() async {
    _isMuted = !_isMuted;
    _localStream?.getAudioTracks().forEach((track) {
      track.enabled = !_isMuted;
    });
  }

  Future<void> dispose(String channelId, String roomId) async {
    final currentUserId = _auth.currentUser?.uid;
    if (currentUserId != null) {
      await _firestore
          .collection('channels')
          .doc(channelId)
          .collection('rooms')
          .doc(roomId)
          .collection('webrtc_signaling')
          .doc(currentUserId)
          .delete();
    }

    for (var pc in _peerConnections.values) {
      pc.close();
    }
    _peerConnections.clear();
    _remoteStreams.clear();
    _localStream?.dispose();
    _streamsController.close();
  }
}
