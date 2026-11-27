import 'package:flutter/material.dart';
import 'package:codex_app/services/voice_chat_service.dart';
import 'package:codex_app/theme/channel_theme.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';

class VoiceChatOverlay extends StatefulWidget {
  final String roomName;
  final String roomId;
  final String channelId;
  final VoidCallback onLeave;

  const VoiceChatOverlay({
    super.key,
    required this.roomName,
    required this.roomId,
    required this.channelId,
    required this.onLeave,
  });

  @override
  State<VoiceChatOverlay> createState() => _VoiceChatOverlayState();
}

class _VoiceChatOverlayState extends State<VoiceChatOverlay> {
  final VoiceChatService _voiceService = VoiceChatService();
  bool _isMuted = false;

  @override
  void initState() {
    super.initState();
    _initVoice();
  }

  Future<void> _initVoice() async {
    await _voiceService.init();
    await _voiceService.joinRoom(widget.channelId, widget.roomId);
  }

  @override
  void dispose() {
    _voiceService.dispose(widget.channelId, widget.roomId);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ChannelTheme.darkBackground,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: ChannelTheme.accentColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.mic_rounded,
                    color: ChannelTheme.accentColor, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.roomName,
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      "P2P Voice Connected • Secure Mesh",
                      style: GoogleFonts.outfit(
                        color: Colors.white38,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: widget.onLeave,
                icon: const Icon(Icons.close_rounded, color: Colors.white24),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Participants Grid
          StreamBuilder<Map<String, MediaStream>>(
            stream: _voiceService.remoteStreamsStream,
            builder: (context, snapshot) {
              final remoteStreams = snapshot.data ?? {};
              return Wrap(
                spacing: 16,
                runSpacing: 16,
                alignment: WrapAlignment.center,
                children: [
                  // Local User
                  _buildParticipant("You", isLocal: true, isMuted: _isMuted),
                  // Remote Users
                  ...remoteStreams.keys
                      .map((uid) => _buildParticipant("Participant")),
                ],
              );
            },
          ),

          const SizedBox(height: 32),

          // Controls
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildControlButton(
                icon: _isMuted ? Icons.mic_off_rounded : Icons.mic_rounded,
                color: _isMuted ? Colors.redAccent : ChannelTheme.matteSurface,
                onPressed: () {
                  setState(() => _isMuted = !_isMuted);
                  _voiceService.toggleMute();
                },
              ),
              const SizedBox(width: 20),
              _buildControlButton(
                icon: Icons.call_end_rounded,
                color: Colors.redAccent,
                isLarge: true,
                onPressed: widget.onLeave,
              ),
              const SizedBox(width: 20),
              _buildControlButton(
                icon: Icons.volume_up_rounded,
                color: ChannelTheme.matteSurface,
                onPressed: () {},
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildParticipant(String name,
      {bool isLocal = false, bool isMuted = false}) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isLocal ? ChannelTheme.accentColor : Colors.white10,
                  width: 2,
                ),
                color: ChannelTheme.matteSurface,
              ),
              child: const Icon(Icons.person_rounded, color: Colors.white30),
            ),
            if (isMuted)
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.redAccent,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.mic_off_rounded,
                      color: Colors.white, size: 10),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          name,
          style: GoogleFonts.outfit(
            color: isLocal ? ChannelTheme.accentColor : Colors.white70,
            fontSize: 11,
            fontWeight: isLocal ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
    bool isLarge = false,
  }) {
    double size = isLarge ? 64 : 48;
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: isLarge ? 28 : 22,
        ),
      ),
    );
  }
}
