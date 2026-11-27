// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'premium_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Premium)
final premiumProvider = PremiumProvider._();

final class PremiumProvider extends $NotifierProvider<Premium, PremiumState> {
  PremiumProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'premiumProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$premiumHash();

  @$internal
  @override
  Premium create() => Premium();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PremiumState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PremiumState>(value),
    );
  }
}

String _$premiumHash() => r'8e6ed09c32f6c7211d661bc513e281008b7efef6';

abstract class _$Premium extends $Notifier<PremiumState> {
  PremiumState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<PremiumState, PremiumState>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<PremiumState, PremiumState>,
        PremiumState,
        Object?,
        Object?>;
    element.handleCreate(ref, build);
  }
}
