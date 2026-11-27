// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Store)
final storeProvider = StoreProvider._();

final class StoreProvider extends $NotifierProvider<Store, StoreState> {
  StoreProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'storeProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$storeHash();

  @$internal
  @override
  Store create() => Store();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StoreState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StoreState>(value),
    );
  }
}

String _$storeHash() => r'ec4d43b729aad7f30fe38220cb45fc6dd16d4736';

abstract class _$Store extends $Notifier<StoreState> {
  StoreState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<StoreState, StoreState>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<StoreState, StoreState>, StoreState, Object?, Object?>;
    element.handleCreate(ref, build);
  }
}
