// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audio_player_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(GlobalAudioPlayer)
final globalAudioPlayerProvider = GlobalAudioPlayerProvider._();

final class GlobalAudioPlayerProvider
    extends $NotifierProvider<GlobalAudioPlayer, AudioPlayerState> {
  GlobalAudioPlayerProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'globalAudioPlayerProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$globalAudioPlayerHash();

  @$internal
  @override
  GlobalAudioPlayer create() => GlobalAudioPlayer();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AudioPlayerState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AudioPlayerState>(value),
    );
  }
}

String _$globalAudioPlayerHash() => r'1369b6a4e0e2e368841cb316867ecef0a05513da';

abstract class _$GlobalAudioPlayer extends $Notifier<AudioPlayerState> {
  AudioPlayerState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AudioPlayerState, AudioPlayerState>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<AudioPlayerState, AudioPlayerState>,
        AudioPlayerState,
        Object?,
        Object?>;
    element.handleCreate(ref, build);
  }
}
