import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../services/voice_note_service.dart';
import 'package:flutter/material.dart';

/// Mini voice note player widget for displaying in a list
class VoiceNotePlayer extends StatefulWidget {
  final VoiceNote voiceNote;
  final String storyId;
  final String chapterId;
  final VoidCallback? onDelete;

  const VoiceNotePlayer({
    super.key,
    required this.voiceNote,
    required this.storyId,
    required this.chapterId,
    this.onDelete,
  });

  @override
  State<VoiceNotePlayer> createState() => _VoiceNotePlayerState();
}

class _VoiceNotePlayerState extends State<VoiceNotePlayer> {
  final VoiceNoteService _voiceNoteService = VoiceNoteService();
  bool _isPlaying = false;
  bool _isLiked = false;
  int _likes = 0;

  @override
  void initState() {
    super.initState();
    _likes = widget.voiceNote.likes;
    _checkIfLiked();
  }

  Future<void> _checkIfLiked() async {
    // This would check Firestore for the like status
    // For simplicity, we'll skip this for now
  }

  Future<void> _togglePlay() async {
    setState(() => _isPlaying = !_isPlaying);

    if (_isPlaying) {
      await _voiceNoteService.playVoiceNote(
        widget.voiceNote.id,
        widget.voiceNote.audioUrl,
      );
    } else {
      await _voiceNoteService.stopPlayback();
    }
  }

  Future<void> _toggleLike() async {
    setState(() {
      _isLiked = !_isLiked;
      _likes += _isLiked ? 1 : -1;
    });

    await _voiceNoteService.likeVoiceNote(
      storyId: widget.storyId,
      chapterId: widget.chapterId,
      noteId: widget.voiceNote.id,
    );
  }

  void _showOptions() {
    final isOwner =
        widget.voiceNote.userId == FirebaseAuth.instance.currentUser?.uid;

    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isOwner)
              ListTile(
                leading: const Icon(Icons.delete, color: Colors.red),
                title: Text(AppLocalizations.of(context)!.delete,
                    style: const TextStyle(color: Colors.red)),
                onTap: () {
                  Navigator.pop(context);
                  _deleteNote();
                },
              ),
            ListTile(
              leading: const Icon(Icons.flag_outlined),
              title: Text(AppLocalizations.of(context)!.report),
              onTap: () {
                Navigator.pop(context);
                // Report logic
              },
            ),
            ListTile(
              leading: const Icon(Icons.close),
              title: Text(AppLocalizations.of(context)!.cancel),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _deleteNote() async {
    await _voiceNoteService.deleteVoiceNote(
      storyId: widget.storyId,
      chapterId: widget.chapterId,
      noteId: widget.voiceNote.id,
      audioUrl: widget.voiceNote.audioUrl,
    );
    widget.onDelete?.call();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[850] : Colors.grey[100],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.grey[700]! : Colors.grey[300]!,
        ),
      ),
      child: Row(
        children: [
          // User avatar
          CircleAvatar(
            radius: 20,
            backgroundColor: Colors.grey[300],
            backgroundImage: widget.voiceNote.userPhoto.isNotEmpty
                ? CachedNetworkImageProvider(widget.voiceNote.userPhoto)
                : null,
            child: widget.voiceNote.userPhoto.isEmpty
                ? const Icon(Icons.person, size: 20, color: Colors.grey)
                : null,
          ),
          const SizedBox(width: 12),

          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.voiceNote.userName.isEmpty ||
                          widget.voiceNote.userName == 'Anonim' ||
                          widget.voiceNote.userName == 'Anonymous'
                      ? AppLocalizations.of(context)!.anonymousLabel
                      : widget.voiceNote.userName,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  widget.voiceNote.formattedDuration,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),

          // Like button
          Column(
            children: [
              GestureDetector(
                onTap: _toggleLike,
                child: Icon(
                  _isLiked ? Icons.favorite : Icons.favorite_border,
                  color: _isLiked ? Colors.red : Colors.grey,
                  size: 20,
                ),
              ),
              if (_likes > 0)
                Text(
                  '$_likes',
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey[600],
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),

          // Play button
          GestureDetector(
            onTap: _togglePlay,
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: _isPlaying
                      ? [Colors.red, Colors.red[700]!]
                      : [Colors.orange, Colors.deepOrange],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: (_isPlaying ? Colors.red : Colors.orange)
                        .withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(
                _isPlaying ? Icons.stop : Icons.play_arrow,
                color: Colors.white,
                size: 24,
              ),
            ),
          ),

          // More options
          IconButton(
            icon: Icon(Icons.more_vert, color: Colors.grey[600]),
            onPressed: _showOptions,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }
}

/// List of voice notes for a chapter
class VoiceNotesList extends StatelessWidget {
  final String storyId;
  final String chapterId;
  final int? paragraphIndex;

  const VoiceNotesList({
    super.key,
    required this.storyId,
    required this.chapterId,
    this.paragraphIndex,
  });

  @override
  Widget build(BuildContext context) {
    final voiceNoteService = VoiceNoteService();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return StreamBuilder<List<VoiceNote>>(
      stream: paragraphIndex != null
          ? voiceNoteService.streamParagraphVoiceNotes(
              storyId: storyId,
              chapterId: chapterId,
              paragraphIndex: paragraphIndex!,
            )
          : voiceNoteService.streamVoiceNotes(
              storyId: storyId,
              chapterId: chapterId,
            ),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: CircularProgressIndicator(),
            ),
          );
        }

        final voiceNotes = snapshot.data ?? [];

        if (voiceNotes.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(40),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.mic_none,
                    size: 48,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    AppLocalizations.of(context)!.noVoiceNotes,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    AppLocalizations.of(context)!.firstVoiceNotePrompt,
                    style: TextStyle(
                      color: Colors.grey[500],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: voiceNotes.length,
          itemBuilder: (context, index) => VoiceNotePlayer(
            voiceNote: voiceNotes[index],
            storyId: storyId,
            chapterId: chapterId,
          ),
        );
      },
    );
  }
}

/// Voice notes bottom sheet
class VoiceNotesSheet extends StatelessWidget {
  final String storyId;
  final String chapterId;
  final int? paragraphIndex;
  final VoidCallback? onAddNote;

  const VoiceNotesSheet({
    super.key,
    required this.storyId,
    required this.chapterId,
    this.paragraphIndex,
    this.onAddNote,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.7,
      ),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[900] : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Handle
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[400],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  paragraphIndex != null
                      ? '${AppLocalizations.of(context)!.paragraph} ${paragraphIndex! + 1} - ${AppLocalizations.of(context)!.voiceNotesLabel}'
                      : AppLocalizations.of(context)!.voiceNotesLabel,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: onAddNote,
                  icon: const Icon(Icons.mic, size: 18),
                  label: Text(AppLocalizations.of(context)!.recordLabel),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // List
          Expanded(
            child: SingleChildScrollView(
              child: VoiceNotesList(
                storyId: storyId,
                chapterId: chapterId,
                paragraphIndex: paragraphIndex,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
