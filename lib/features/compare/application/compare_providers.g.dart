// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'compare_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Up to two country codes selected for comparison.

@ProviderFor(CompareController)
final compareControllerProvider = CompareControllerProvider._();

/// Up to two country codes selected for comparison.
final class CompareControllerProvider
    extends $NotifierProvider<CompareController, List<String>> {
  /// Up to two country codes selected for comparison.
  CompareControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'compareControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$compareControllerHash();

  @$internal
  @override
  CompareController create() => CompareController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<String>>(value),
    );
  }
}

String _$compareControllerHash() => r'535f4c95d15950d19b5452c9a02efa9fe30f507b';

/// Up to two country codes selected for comparison.

abstract class _$CompareController extends $Notifier<List<String>> {
  List<String> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<String>, List<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<String>, List<String>>,
              List<String>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(compareCountries)
final compareCountriesProvider = CompareCountriesProvider._();

final class CompareCountriesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Country>>,
          List<Country>,
          FutureOr<List<Country>>
        >
    with $FutureModifier<List<Country>>, $FutureProvider<List<Country>> {
  CompareCountriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'compareCountriesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$compareCountriesHash();

  @$internal
  @override
  $FutureProviderElement<List<Country>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Country>> create(Ref ref) {
    return compareCountries(ref);
  }
}

String _$compareCountriesHash() => r'6a18a4257054d48eadc69b3538d4e55520a65b37';
