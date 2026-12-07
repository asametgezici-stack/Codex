import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../services/voice_note_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../mobile/folio_buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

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
    _voiceNoteService.isPlayingNotifier.addListener(_onPlayingChanged);
    _checkIfLiked();
  }

  void _onPlayingChanged() {
    if (!mounted) return;
    final playing = _voiceNoteService.isPlayingNotifier.value;
    if (_isPlaying != playing) {
      setState(() => _isPlaying = playing);
    }
  }

  @override
  void dispose() {
    _voiceNoteService.isPlayingNotifier.removeListener(_onPlayingChanged);
    _voiceNoteService.dispose();
    super.dispose();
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
    final t = context.folio;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      child: FolioBentoCard(
        borderRadius: FolioMetrics.midRadius,
        padding: const EdgeInsets.all(12),
        backgroundColor: t.surfaceCard,
        borderColor: t.borderSubtle,
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: t.surfaceElevated,
              backgroundImage: widget.voiceNote.userPhoto.isNotEmpty
                  ? CachedNetworkImageProvider(widget.voiceNote.userPhoto)
                  : null,
              child: widget.voiceNote.userPhoto.isEmpty
                  ? Icon(Icons.person_rounded, size: 20, color: t.inkMuted)
                  : null,
            ),
            const SizedBox(width: 12),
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
                    style: FolioTypography.body(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: t.inkPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    widget.voiceNote.formattedDuration,
                    style: FolioTypography.mono(color: t.inkMuted),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                GestureDetector(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    _toggleLike();
                  },
                  child: Icon(
                    _isLiked
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    color: _isLiked ? t.signalCoral : t.inkMuted,
                    size: 20,
                  ),
                ),
                if (_likes > 0)
                  Text(
                    '$_likes',
                    style: FolioTypography.mono(
                      fontSize: 10,
                      color: t.inkSecondary,
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 12),
            GestureDetector(
              onTap: () {
                HapticFeedback.mediumImpact();
                _togglePlay();
              },
              child: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: _isPlaying ? t.statusDanger : t.signalCoral,
                  borderRadius:
                      BorderRadius.circular(FolioMetrics.midRadius),
                ),
                child: Icon(
                  _isPlaying ? Icons.stop_rounded : Icons.play_arrow_rounded,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ),
            const SizedBox(width: 4),
            IconButton(
              icon: Icon(Icons.more_vert_rounded, color: t.inkSecondary),
              onPressed: _showOptions,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ],
        ),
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
    final t = context.folio;

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.72,
      ),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: const BorderRadius.vertical(
            top: Radius.circular(FolioMetrics.outerRadius)),
        border: Border.all(
            color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: t.borderSubtle,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    paragraphIndex != null
                        ? '${AppLocalizations.of(context)!.paragraph} ${paragraphIndex! + 1} - ${AppLocalizations.of(context)!.voiceNotesLabel}'
                        : AppLocalizations.of(context)!.voiceNotesLabel,
                    style: FolioTypography.display(
                        fontSize: 18, color: t.inkPrimary),
                  ),
                ),
                const SizedBox(width: 8),
                FolioTactileButton(
                  label: AppLocalizations.of(context)!.recordLabel,
                  leadingIcon: Icons.mic_rounded,
                  variant: FolioButtonVariant.primaryCoral,
                  onPressed: onAddNote,
                ),
              ],
            ),
          ),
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
