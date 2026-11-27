// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(contentLanguage)
final contentLanguageProvider = ContentLanguageProvider._();

final class ContentLanguageProvider
    extends $FunctionalProvider<AsyncValue<String>, String, FutureOr<String>>
    with $FutureModifier<String>, $FutureProvider<String> {
  ContentLanguageProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'contentLanguageProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$contentLanguageHash();

  @$internal
  @override
  $FutureProviderElement<String> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<String> create(Ref ref) {
    return contentLanguage(ref);
  }
}

String _$contentLanguageHash() => r'0b13c125c47952ed208094b06e5704fe0847f1f4';

@ProviderFor(editorsChoice)
final editorsChoiceProvider = EditorsChoiceProvider._();

final class EditorsChoiceProvider extends $FunctionalProvider<
        AsyncValue<List<Map<String, dynamic>>>,
        List<Map<String, dynamic>>,
        FutureOr<List<Map<String, dynamic>>>>
    with
        $FutureModifier<List<Map<String, dynamic>>>,
        $FutureProvider<List<Map<String, dynamic>>> {
  EditorsChoiceProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'editorsChoiceProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$editorsChoiceHash();

  @$internal
  @override
  $FutureProviderElement<List<Map<String, dynamic>>> $createElement(
          $ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Map<String, dynamic>>> create(Ref ref) {
    return editorsChoice(ref);
  }
}

String _$editorsChoiceHash() => r'751229b7390e15df461531589968fc8ded43f9b6';

@ProviderFor(popularStories)
final popularStoriesProvider = PopularStoriesProvider._();

final class PopularStoriesProvider extends $FunctionalProvider<
        AsyncValue<List<Map<String, dynamic>>>,
        List<Map<String, dynamic>>,
        FutureOr<List<Map<String, dynamic>>>>
    with
        $FutureModifier<List<Map<String, dynamic>>>,
        $FutureProvider<List<Map<String, dynamic>>> {
  PopularStoriesProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'popularStoriesProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$popularStoriesHash();

  @$internal
  @override
  $FutureProviderElement<List<Map<String, dynamic>>> $createElement(
          $ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Map<String, dynamic>>> create(Ref ref) {
    return popularStories(ref);
  }
}

String _$popularStoriesHash() => r'50fec386f226d684bee33a2778e48d50dcf5984d';

@ProviderFor(originalStories)
final originalStoriesProvider = OriginalStoriesProvider._();

final class OriginalStoriesProvider extends $FunctionalProvider<
        AsyncValue<List<Map<String, dynamic>>>,
        List<Map<String, dynamic>>,
        FutureOr<List<Map<String, dynamic>>>>
    with
        $FutureModifier<List<Map<String, dynamic>>>,
        $FutureProvider<List<Map<String, dynamic>>> {
  OriginalStoriesProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'originalStoriesProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$originalStoriesHash();

  @$internal
  @override
  $FutureProviderElement<List<Map<String, dynamic>>> $createElement(
          $ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Map<String, dynamic>>> create(Ref ref) {
    return originalStories(ref);
  }
}

String _$originalStoriesHash() => r'3a799eb62269215af35816c28a5b8091e67d3a73';

@ProviderFor(writersOfTheDay)
final writersOfTheDayProvider = WritersOfTheDayProvider._();

final class WritersOfTheDayProvider extends $FunctionalProvider<
        AsyncValue<QuerySnapshot<Object?>>,
        QuerySnapshot<Object?>,
        FutureOr<QuerySnapshot<Object?>>>
    with
        $FutureModifier<QuerySnapshot<Object?>>,
        $FutureProvider<QuerySnapshot<Object?>> {
  WritersOfTheDayProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'writersOfTheDayProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$writersOfTheDayHash();

  @$internal
  @override
  $FutureProviderElement<QuerySnapshot<Object?>> $createElement(
          $ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<QuerySnapshot<Object?>> create(Ref ref) {
    return writersOfTheDay(ref);
  }
}

String _$writersOfTheDayHash() => r'ad0ecbf496fb767b86ac5889b8b57c6252e1bcd9';

@ProviderFor(storiesOfTheDay)
final storiesOfTheDayProvider = StoriesOfTheDayProvider._();

final class StoriesOfTheDayProvider extends $FunctionalProvider<
        AsyncValue<List<Map<String, dynamic>>>,
        List<Map<String, dynamic>>,
        FutureOr<List<Map<String, dynamic>>>>
    with
        $FutureModifier<List<Map<String, dynamic>>>,
        $FutureProvider<List<Map<String, dynamic>>> {
  StoriesOfTheDayProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'storiesOfTheDayProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$storiesOfTheDayHash();

  @$internal
  @override
  $FutureProviderElement<List<Map<String, dynamic>>> $createElement(
          $ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Map<String, dynamic>>> create(Ref ref) {
    return storiesOfTheDay(ref);
  }
}

String _$storiesOfTheDayHash() => r'3685253326974f297e9a51793488f9da0a75fc54';

@ProviderFor(narratedStories)
final narratedStoriesProvider = NarratedStoriesProvider._();

final class NarratedStoriesProvider extends $FunctionalProvider<
        AsyncValue<List<Map<String, dynamic>>>,
        List<Map<String, dynamic>>,
        FutureOr<List<Map<String, dynamic>>>>
    with
        $FutureModifier<List<Map<String, dynamic>>>,
        $FutureProvider<List<Map<String, dynamic>>> {
  NarratedStoriesProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'narratedStoriesProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$narratedStoriesHash();

  @$internal
  @override
  $FutureProviderElement<List<Map<String, dynamic>>> $createElement(
          $ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Map<String, dynamic>>> create(Ref ref) {
    return narratedStories(ref);
  }
}

String _$narratedStoriesHash() => r'016750696afb79b9138ee1508bd46e3f38080c76';

@ProviderFor(completedStories)
final completedStoriesProvider = CompletedStoriesProvider._();

final class CompletedStoriesProvider extends $FunctionalProvider<
        AsyncValue<List<Map<String, dynamic>>>,
        List<Map<String, dynamic>>,
        FutureOr<List<Map<String, dynamic>>>>
    with
        $FutureModifier<List<Map<String, dynamic>>>,
        $FutureProvider<List<Map<String, dynamic>>> {
  CompletedStoriesProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'completedStoriesProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$completedStoriesHash();

  @$internal
  @override
  $FutureProviderElement<List<Map<String, dynamic>>> $createElement(
          $ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Map<String, dynamic>>> create(Ref ref) {
    return completedStories(ref);
  }
}

String _$completedStoriesHash() => r'680925e220b77d09cd2fcd14827c732ba4a1ff51';

@ProviderFor(randomStories)
final randomStoriesProvider = RandomStoriesProvider._();

final class RandomStoriesProvider extends $FunctionalProvider<
        AsyncValue<List<Map<String, dynamic>>>,
        List<Map<String, dynamic>>,
        FutureOr<List<Map<String, dynamic>>>>
    with
        $FutureModifier<List<Map<String, dynamic>>>,
        $FutureProvider<List<Map<String, dynamic>>> {
  RandomStoriesProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'randomStoriesProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$randomStoriesHash();

  @$internal
  @override
  $FutureProviderElement<List<Map<String, dynamic>>> $createElement(
          $ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Map<String, dynamic>>> create(Ref ref) {
    return randomStories(ref);
  }
}

String _$randomStoriesHash() => r'6fa60d09d312d98c9c2465a8bb82b09d0176bb92';

@ProviderFor(smartRecommendations)
final smartRecommendationsProvider = SmartRecommendationsProvider._();

final class SmartRecommendationsProvider extends $FunctionalProvider<
        AsyncValue<List<Map<String, dynamic>>>,
        List<Map<String, dynamic>>,
        FutureOr<List<Map<String, dynamic>>>>
    with
        $FutureModifier<List<Map<String, dynamic>>>,
        $FutureProvider<List<Map<String, dynamic>>> {
  SmartRecommendationsProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'smartRecommendationsProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$smartRecommendationsHash();

  @$internal
  @override
  $FutureProviderElement<List<Map<String, dynamic>>> $createElement(
          $ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Map<String, dynamic>>> create(Ref ref) {
    return smartRecommendations(ref);
  }
}

String _$smartRecommendationsHash() =>
    r'437b71b3827bfac1f8343224567a6ed1fcd006a3';

@ProviderFor(youngAdultStories)
final youngAdultStoriesProvider = YoungAdultStoriesProvider._();

final class YoungAdultStoriesProvider extends $FunctionalProvider<
        AsyncValue<List<Map<String, dynamic>>>,
        List<Map<String, dynamic>>,
        FutureOr<List<Map<String, dynamic>>>>
    with
        $FutureModifier<List<Map<String, dynamic>>>,
        $FutureProvider<List<Map<String, dynamic>>> {
  YoungAdultStoriesProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'youngAdultStoriesProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$youngAdultStoriesHash();

  @$internal
  @override
  $FutureProviderElement<List<Map<String, dynamic>>> $createElement(
          $ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Map<String, dynamic>>> create(Ref ref) {
    return youngAdultStories(ref);
  }
}

String _$youngAdultStoriesHash() => r'fd0292ce94d1423bb8b5db835663c3e7ebb6cf35';

@ProviderFor(newAdultStories)
final newAdultStoriesProvider = NewAdultStoriesProvider._();

final class NewAdultStoriesProvider extends $FunctionalProvider<
        AsyncValue<List<Map<String, dynamic>>>,
        List<Map<String, dynamic>>,
        FutureOr<List<Map<String, dynamic>>>>
    with
        $FutureModifier<List<Map<String, dynamic>>>,
        $FutureProvider<List<Map<String, dynamic>>> {
  NewAdultStoriesProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'newAdultStoriesProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$newAdultStoriesHash();

  @$internal
  @override
  $FutureProviderElement<List<Map<String, dynamic>>> $createElement(
          $ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Map<String, dynamic>>> create(Ref ref) {
    return newAdultStories(ref);
  }
}

String _$newAdultStoriesHash() => r'59016c61009eae4de262f38c257e3863df5a2fea';

@ProviderFor(freshAuthorsStories)
final freshAuthorsStoriesProvider = FreshAuthorsStoriesProvider._();

final class FreshAuthorsStoriesProvider extends $FunctionalProvider<
        AsyncValue<List<Map<String, dynamic>>>,
        List<Map<String, dynamic>>,
        FutureOr<List<Map<String, dynamic>>>>
    with
        $FutureModifier<List<Map<String, dynamic>>>,
        $FutureProvider<List<Map<String, dynamic>>> {
  FreshAuthorsStoriesProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'freshAuthorsStoriesProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$freshAuthorsStoriesHash();

  @$internal
  @override
  $FutureProviderElement<List<Map<String, dynamic>>> $createElement(
          $ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Map<String, dynamic>>> create(Ref ref) {
    return freshAuthorsStories(ref);
  }
}

String _$freshAuthorsStoriesHash() =>
    r'541ac37c3cac7a7f46052ae273e421b92ebec386';

@ProviderFor(waitingToBeDiscovered)
final waitingToBeDiscoveredProvider = WaitingToBeDiscoveredProvider._();

final class WaitingToBeDiscoveredProvider extends $FunctionalProvider<
        AsyncValue<List<Map<String, dynamic>>>,
        List<Map<String, dynamic>>,
        FutureOr<List<Map<String, dynamic>>>>
    with
        $FutureModifier<List<Map<String, dynamic>>>,
        $FutureProvider<List<Map<String, dynamic>>> {
  WaitingToBeDiscoveredProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'waitingToBeDiscoveredProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$waitingToBeDiscoveredHash();

  @$internal
  @override
  $FutureProviderElement<List<Map<String, dynamic>>> $createElement(
          $ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Map<String, dynamic>>> create(Ref ref) {
    return waitingToBeDiscovered(ref);
  }
}

String _$waitingToBeDiscoveredHash() =>
    r'f07eee455b51643e4075198553019b207421f05a';

@ProviderFor(adultStories)
final adultStoriesProvider = AdultStoriesProvider._();

final class AdultStoriesProvider extends $FunctionalProvider<
        AsyncValue<List<Map<String, dynamic>>?>,
        List<Map<String, dynamic>>?,
        FutureOr<List<Map<String, dynamic>>?>>
    with
        $FutureModifier<List<Map<String, dynamic>>?>,
        $FutureProvider<List<Map<String, dynamic>>?> {
  AdultStoriesProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'adultStoriesProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$adultStoriesHash();

  @$internal
  @override
  $FutureProviderElement<List<Map<String, dynamic>>?> $createElement(
          $ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Map<String, dynamic>>?> create(Ref ref) {
    return adultStories(ref);
  }
}

String _$adultStoriesHash() => r'24f4dbb693e5b262329c78d2ca703caac005feab';
