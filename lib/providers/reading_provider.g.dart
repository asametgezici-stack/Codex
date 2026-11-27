// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reading_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ReadingSettingsNotifier)
final readingSettingsProvider = ReadingSettingsNotifierProvider._();

final class ReadingSettingsNotifierProvider
    extends $NotifierProvider<ReadingSettingsNotifier, ReadingSettings> {
  ReadingSettingsNotifierProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'readingSettingsProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$readingSettingsNotifierHash();

  @$internal
  @override
  ReadingSettingsNotifier create() => ReadingSettingsNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReadingSettings value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReadingSettings>(value),
    );
  }
}

String _$readingSettingsNotifierHash() =>
    r'24faab756a02145a2472cfd66e6bd6c6707e4006';

abstract class _$ReadingSettingsNotifier extends $Notifier<ReadingSettings> {
  ReadingSettings build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<ReadingSettings, ReadingSettings>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<ReadingSettings, ReadingSettings>,
        ReadingSettings,
        Object?,
        Object?>;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(tts)
final ttsProvider = TtsProvider._();

final class TtsProvider
    extends $FunctionalProvider<FlutterTts, FlutterTts, FlutterTts>
    with $Provider<FlutterTts> {
  TtsProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'ttsProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$ttsHash();

  @$internal
  @override
  $ProviderElement<FlutterTts> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FlutterTts create(Ref ref) {
    return tts(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FlutterTts value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FlutterTts>(value),
    );
  }
}

String _$ttsHash() => r'c5961e258852b133af1cb0fcf8d17f3722f17931';

@ProviderFor(IsSpeaking)
final isSpeakingProvider = IsSpeakingProvider._();

final class IsSpeakingProvider extends $NotifierProvider<IsSpeaking, bool> {
  IsSpeakingProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'isSpeakingProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$isSpeakingHash();

  @$internal
  @override
  IsSpeaking create() => IsSpeaking();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isSpeakingHash() => r'b502e43ddcc81c93a77ddfcd7be3fd525e07229d';

abstract class _$IsSpeaking extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<bool, bool>, bool, Object?, Object?>;
    element.handleCreate(ref, build);
  }
}
