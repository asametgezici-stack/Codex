import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../providers/audio_player_provider.dart';
import '../../screens/narration_player_screen.dart';

/// Global Mini Player Widget
/// YouTube-style mini player (slim, persistent)
class MiniPlayerWidget extends ConsumerWidget {
  const MiniPlayerWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final audioState = ref.watch(globalAudioPlayerProvider);

    if (!audioState.isActive || audioState.currentNarration == null) {
      return const SizedBox.shrink();
    }

    return GestureDetector(
      onTap: () => _openFullPlayer(context, audioState),
      onVerticalDragEnd: (details) {
        if (details.primaryVelocity != null && details.primaryVelocity! < -200) {
          _openFullPlayer(context, audioState);
        }
      },
      child: Container(
        // Slim design: No margin, spans full width, smaller height
        margin: const EdgeInsets.only(top: 0), 
        height: 60, // Slim height
        decoration: BoxDecoration(
          color: const Color(0xFF202020),
          border: const Border(
            top: BorderSide(color: Colors.white10),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.5),
              blurRadius: 5,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Column(
          children: [
            // Progress Bar (Slim, top of the player)
            SizedBox(
              height: 2,
              child: LinearProgressIndicator(
                value: audioState.progress.isNaN ? 0.0 : audioState.progress,
                backgroundColor: Colors.transparent,
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.redAccent), // YouTube style red
                minHeight: 2,
              ),
            ),
            
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    // Cover Art (Small thumbnail)
                    // If video/audio, YouTube uses 16:9 usually, but square is clearer for audio
                    Hero(
                      tag: 'mini_player_cover',
                      child: Container(
                        width: 40, 
                        height: 40,
                        color: Colors.black,
                         child: audioState.coverUrl != null
                            ? CachedNetworkImage(
                                imageUrl: audioState.coverUrl!,
                                fit: BoxFit.cover,
                                placeholder: (_, __) => Container(color: Colors.grey[800]),
                                errorWidget: (_, __, ___) => const Icon(Icons.music_note, size: 16),
                              )
                            : const Icon(Icons.music_note, color: Colors.white54),
                      ),
                    ),
                    
                    const SizedBox(width: 10),
                    
                    // Metadata & Time
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            audioState.chapterTitle ?? 'Bilinmiyor',
                            style: GoogleFonts.roboto(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              Text(
                                audioState.authorName ?? 'Anonim',
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(width: 8),
                              // Timer
                              Text(
                                "•  ${audioState.formattedPosition}",
                                style: const TextStyle(
                                  color: Colors.white54,
                                  fontSize: 11,
                                  fontFamily: 'monospace', // Monospaced for numbers
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    
                    // Controls
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Play/Pause or Error
                        if (audioState.error != null)
                          Tooltip(
                            message: audioState.error!,
                            child: const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Icon(Icons.error_outline, color: Colors.redAccent, size: 20),
                            ),
                          )
                        else if (audioState.isLoading)
                          const Padding(
                            padding: EdgeInsets.all(12.0),
                            child: SizedBox(
                              width: 16, height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                            ),
                          )
                        else
                          IconButton(
                            icon: Icon(
                              audioState.isPlaying ? Icons.pause : Icons.play_arrow,
                              color: Colors.white,
                            ),
                            onPressed: () {
                               ref.read(globalAudioPlayerProvider.notifier).togglePlay();
                            },
                          ),

                        // Maximize (Optional explicit button)
                        IconButton(
                          icon: const Icon(Icons.open_in_full, size: 20, color: Colors.white70),
                          onPressed: () => _openFullPlayer(context, audioState),
                        ),
                        
                        // Close (X)
                        IconButton(
                          icon: const Icon(Icons.close, size: 22, color: Colors.white70),
                          onPressed: () {
                            ref.read(globalAudioPlayerProvider.notifier).stop();
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openFullPlayer(BuildContext context, AudioPlayerState state) {
    if (state.currentNarration == null) return;
    
    // Provide a smooth transition to full player
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false, // Make underlying page visible
        barrierColor: Colors.transparent,
        pageBuilder: (context, animation, secondaryAnimation) => NarrationPlayerScreen(
          narration: state.currentNarration!,
          storyId: state.storyId ?? '',
          chapterId: state.chapterId ?? '',
          chapterContent: state.chapterContent ?? '', 
          storyTitle: state.storyTitle ?? '',
          chapterTitle: state.chapterTitle ?? '',
          coverUrl: state.coverUrl ?? '',
          authorId: state.authorId ?? '',
          authorName: state.authorName ?? '',
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(0.0, 1.0);
          const end = Offset.zero;
          const curve = Curves.easeInOut;
          var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
          var offsetAnimation = animation.drive(tween);
          return SlideTransition(position: offsetAnimation, child: child);
        },
      ),
    );
  }
}
