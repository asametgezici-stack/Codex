import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../common/codex_cached_image.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../providers/audio_player_provider.dart';
import '../../screens/narration_player_screen.dart';
import '../../theme/mobile_folio_theme.dart';

/// Floating Kinetic Folio mini audio player synchronized with [globalAudioPlayerProvider].
class MiniPlayerWidget extends ConsumerWidget {
  const MiniPlayerWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final audioState = ref.watch(globalAudioPlayerProvider);

    if (!audioState.isActive || audioState.currentNarration == null) {
      return const SizedBox.shrink();
    }

    final t = context.folio;
    final isDark = context.isDarkFolio;
    final double progress =
        (audioState.progress.isNaN || audioState.progress.isInfinite)
            ? 0.0
            : audioState.progress.clamp(0.0, 1.0);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GestureDetector(
        onTap: () {
          HapticFeedback.lightImpact();
          _openFullPlayer(context, audioState);
        },
        onVerticalDragEnd: (details) {
          if (details.primaryVelocity != null && details.primaryVelocity! < -200) {
            _openFullPlayer(context, audioState);
          }
        },
        child: Container(
          height: 62,
          decoration: BoxDecoration(
            color: t.surfaceCard,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: t.petrolTeal.withValues(alpha: 0.45),
              width: 1.1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.45 : 0.12),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Column(
              children: [
                SizedBox(
                  height: 2.5,
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: t.surfaceElevated,
                    valueColor: AlwaysStoppedAnimation<Color>(t.signalCoral),
                    minHeight: 2.5,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      children: [
                        Hero(
                          tag: 'mini_player_cover',
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
                            child: Container(
                              width: 40,
                              height: 40,
                              color: t.surfaceElevated,
                              child: audioState.coverUrl != null
                                  ? CodexCachedImage(
                                      imageUrl: audioState.coverUrl!,
                                      fit: BoxFit.cover,
                                      memCacheWidth: 120,
                                      memCacheHeight: 120,
                                      placeholder: Container(color: t.surfaceElevated),
                                      errorWidget: Icon(
                                        Icons.graphic_eq_rounded,
                                        size: 18,
                                        color: t.petrolTeal,
                                      ),
                                    )
                                  : Icon(
                                      Icons.graphic_eq_rounded,
                                      size: 18,
                                      color: t.petrolTeal,
                                    ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                audioState.chapterTitle ?? AppLocalizations.of(context)!.audioStory,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: FolioTypography.display(
                                  color: t.inkPrimary,
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: -0.2,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      audioState.authorName ?? 'Codex',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: FolioTypography.body(
                                        color: t.inkSecondary,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 5,
                                      vertical: 1,
                                    ),
                                    decoration: BoxDecoration(
                                      color: t.surfaceElevated,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      audioState.formattedPosition,
                                      style: FolioTypography.mono(
                                        color: t.petrolTeal,
                                        fontSize: 9.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (audioState.error != null)
                              Tooltip(
                                message: audioState.error!,
                                child: Padding(
                                  padding: const EdgeInsets.all(6.0),
                                  child: Icon(
                                    Icons.error_outline_rounded,
                                    color: t.statusDanger,
                                    size: 20,
                                  ),
                                ),
                              )
                            else if (audioState.isLoading)
                              Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: t.signalCoral,
                                  ),
                                ),
                              )
                            else
                              GestureDetector(
                                onTap: () {
                                  HapticFeedback.selectionClick();
                                  ref
                                      .read(globalAudioPlayerProvider.notifier)
                                      .togglePlay();
                                },
                                child: Container(
                                  width: 34,
                                  height: 34,
                                  decoration: BoxDecoration(
                                    color: t.signalCoral,
                                    borderRadius: BorderRadius.circular(
                                      FolioMetrics.innerRadius + 2,
                                    ),
                                  ),
                                  child: Icon(
                                    audioState.isPlaying
                                        ? Icons.pause_rounded
                                        : Icons.play_arrow_rounded,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                              ),
                            IconButton(
                              icon: Icon(
                                Icons.open_in_full_rounded,
                                size: 18,
                                color: t.inkSecondary,
                              ),
                              onPressed: () => _openFullPlayer(context, audioState),
                            ),
                            IconButton(
                              icon: Icon(
                                Icons.close_rounded,
                                size: 20,
                                color: t.inkMuted,
                              ),
                              onPressed: () {
                                HapticFeedback.lightImpact();
                                ref
                                    .read(globalAudioPlayerProvider.notifier)
                                    .stop();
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
        ),
      ),
    );
  }

  void _openFullPlayer(BuildContext context, AudioPlayerState state) {
    if (state.currentNarration == null) return;

    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierColor: Colors.transparent,
        pageBuilder: (context, animation, secondaryAnimation) =>
            NarrationPlayerScreen(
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
          const curve = Curves.easeOutCubic;
          final tween =
              Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    );
  }
}
