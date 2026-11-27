// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'story_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(StoryDetails)
final storyDetailsProvider = StoryDetailsFamily._();

final class StoryDetailsProvider
    extends $NotifierProvider<StoryDetails, StoryDetailsState> {
  StoryDetailsProvider._(
      {required StoryDetailsFamily super.from, required String super.argument})
      : super(
          retry: null,
          name: r'storyDetailsProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$storyDetailsHash();

  @override
  String toString() {
    return r'storyDetailsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  StoryDetails create() => StoryDetails();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StoryDetailsState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StoryDetailsState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is StoryDetailsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$storyDetailsHash() => r'927f01294e911b8bba0f6a018824c3ce55c61ffd';

final class StoryDetailsFamily extends $Family
    with
        $ClassFamilyOverride<StoryDetails, StoryDetailsState, StoryDetailsState,
            StoryDetailsState, String> {
  StoryDetailsFamily._()
      : super(
          retry: null,
          name: r'storyDetailsProvider',
          dependencies: null,
          $allTransitiveDependencies: null,
          isAutoDispose: true,
        );

  StoryDetailsProvider call(
    String storyId,
  ) =>
      StoryDetailsProvider._(argument: storyId, from: this);

  @override
  String toString() => r'storyDetailsProvider';
}

abstract class _$StoryDetails extends $Notifier<StoryDetailsState> {
  late final _$args = ref.$arg as String;
  String get storyId => _$args;

  StoryDetailsState build(
    String storyId,
  );
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<StoryDetailsState, StoryDetailsState>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<StoryDetailsState, StoryDetailsState>,
        StoryDetailsState,
        Object?,
        Object?>;
    element.handleCreate(
        ref,
        () => build(
              _$args,
            ));
  }
}
