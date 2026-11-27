import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../services/podcast_service.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

/// Widget for displaying a list of narrations for voting
class NarrationList extends StatelessWidget {
  final String storyId;
  final String chapterId;
  final bool showPending;

  const NarrationList({
    super.key,
    required this.storyId,
    required this.chapterId,
    this.showPending = false,
  });

  @override
  Widget build(BuildContext context) {
    final podcastService = PodcastService();

    return StreamBuilder<List<Narration>>(
      stream: showPending
          ? podcastService.streamPendingNarrations(
              storyId: storyId, chapterId: chapterId)
          : podcastService.streamNarrations(
              storyId: storyId, chapterId: chapterId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final narrations = snapshot.data ?? [];

        if (narrations.isEmpty) {
          return _buildEmptyState(context);
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: narrations.length,
          itemBuilder: (context, index) => NarrationCard(
            narration: narrations[index],
            storyId: storyId,
            chapterId: chapterId,
            showModeration: showPending,
          ),
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.mic_none, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            showPending
                ? AppLocalizations.of(context)!.noPendingNarrations
                : AppLocalizations.of(context)!.noNarrations,
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
          const SizedBox(height: 8),
          Text(
            AppLocalizations.of(context)!.firstNarrationPrompt,
            style: TextStyle(fontSize: 14, color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }
}

/// Card widget for displaying a single narration
class NarrationCard extends StatefulWidget {
  final Narration narration;
  final String storyId;
  final String chapterId;
  final bool showModeration;

  const NarrationCard({
    super.key,
    required this.narration,
    required this.storyId,
    required this.chapterId,
    this.showModeration = false,
  });

  @override
  State<NarrationCard> createState() => _NarrationCardState();
}

class _NarrationCardState extends State<NarrationCard> {
  final PodcastService _podcastService = PodcastService();
  bool _isPlaying = false;
  int _userVote = 0; // -1 downvote, 0 none, 1 upvote

  void _togglePlay() {
    setState(() => _isPlaying = !_isPlaying);
    if (_isPlaying) {
      _podcastService.playNarration(widget.narration);
    } else {
      _podcastService.stopPlayback();
    }
  }

  Future<void> _vote(bool isUpvote) async {
    final newVote = isUpvote ? 1 : -1;
    setState(() {
      if (_userVote == newVote) {
        _userVote = 0;
      } else {
        _userVote = newVote;
      }
    });

    await _podcastService.voteNarration(
      storyId: widget.storyId,
      chapterId: widget.chapterId,
      narrationId: widget.narration.id,
      isUpvote: isUpvote,
    );
  }

  Future<void> _moderate(bool approve) async {
    await _podcastService.moderateNarration(
      storyId: widget.storyId,
      chapterId: widget.chapterId,
      narrationId: widget.narration.id,
      approve: approve,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[850] : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: widget.narration.isOfficial
            ? Border.all(color: Colors.orange, width: 2)
            : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          // Main content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Play button
                GestureDetector(
                  onTap: _togglePlay,
                  child: Container(
                    width: 56,
                    height: 56,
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
                        ),
                      ],
                    ),
                    child: Icon(
                      _isPlaying ? Icons.pause : Icons.play_arrow,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ),
                const SizedBox(width: 16),

                // Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          // Avatar
                          CircleAvatar(
                            radius: 14,
                            backgroundImage:
                                widget.narration.narratorPhoto.isNotEmpty
                                    ? CachedNetworkImageProvider(
                                        widget.narration.narratorPhoto)
                                    : null,
                            child: widget.narration.narratorPhoto.isEmpty
                                ? const Icon(Icons.person, size: 14)
                                : null,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            widget.narration.narratorName == 'Anonim' ||
                                    widget.narration.narratorName ==
                                        'Anonymous' ||
                                    widget.narration.narratorName.isEmpty
                                ? AppLocalizations.of(context)!.anonymousLabel
                                : widget.narration.narratorName,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.white : Colors.black87,
                            ),
                          ),
                          if (widget.narration.isOfficial) ...[
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.orange,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                AppLocalizations.of(context)!.authorLabel,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.timer, size: 14, color: Colors.grey[500]),
                          const SizedBox(width: 4),
                          Text(
                            widget.narration.formattedDuration,
                            style: TextStyle(
                              color: Colors.grey[500],
                              fontSize: 12,
                            ),
                          ),
                          if (widget.narration.soundEffects.isNotEmpty) ...[
                            const SizedBox(width: 12),
                            Icon(Icons.music_note,
                                size: 14, color: Colors.grey[500]),
                            const SizedBox(width: 4),
                            Text(
                              AppLocalizations.of(context)!.effectsCount(
                                  widget.narration.soundEffects.length),
                              style: TextStyle(
                                color: Colors.grey[500],
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),

                // Voting
                if (!widget.showModeration)
                  Column(
                    children: [
                      GestureDetector(
                        onTap: () => _vote(true),
                        child: Icon(
                          Icons.arrow_upward,
                          color:
                              _userVote == 1 ? Colors.green : Colors.grey[400],
                          size: 24,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Text(
                          '${widget.narration.votes}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: widget.narration.votes > 0
                                ? Colors.green
                                : widget.narration.votes < 0
                                    ? Colors.red
                                    : Colors.grey,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _vote(false),
                        child: Icon(
                          Icons.arrow_downward,
                          color:
                              _userVote == -1 ? Colors.red : Colors.grey[400],
                          size: 24,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),

          // Moderation buttons
          if (widget.showModeration)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.1),
                borderRadius:
                    const BorderRadius.vertical(bottom: Radius.circular(16)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _moderate(false),
                      icon: const Icon(Icons.close, size: 18),
                      label: Text(AppLocalizations.of(context)!.reject),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _moderate(true),
                      icon: const Icon(Icons.check, size: 18),
                      label: Text(AppLocalizations.of(context)!.approve),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Bottom sheet for selecting a narration to listen to
class NarrationPickerSheet extends StatelessWidget {
  final String storyId;
  final String chapterId;
  final Function(Narration) onSelect;

  const NarrationPickerSheet({
    super.key,
    required this.storyId,
    required this.chapterId,
    required this.onSelect,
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
        children: [
          // Handle
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[400],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          // Header
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                const Icon(Icons.headphones, color: Colors.orange),
                const SizedBox(width: 12),
                Text(
                  AppLocalizations.of(context)!.selectNarration,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          // List
          Expanded(
            child: NarrationList(
              storyId: storyId,
              chapterId: chapterId,
            ),
          ),
        ],
      ),
    );
  }
}

/// Floating action button for quick narration access
class NarrationFAB extends StatelessWidget {
  final String storyId;
  final String chapterId;
  final bool hasNarrations;
  final VoidCallback? onTap;

  const NarrationFAB({
    super.key,
    required this.storyId,
    required this.chapterId,
    this.hasNarrations = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.small(
      onPressed: onTap,
      backgroundColor: Colors.orange,
      child: Stack(
        children: [
          const Icon(Icons.headphones, color: Colors.white),
          if (hasNarrations)
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
