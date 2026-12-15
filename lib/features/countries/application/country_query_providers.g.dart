// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'country_query_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Search/sort/filter state for one list. Auto-disposed and keyed by scope,
/// so each screen starts clean and screens never leak state into each other.

@ProviderFor(CountryQueryController)
final countryQueryControllerProvider = CountryQueryControllerFamily._();

/// Search/sort/filter state for one list. Auto-disposed and keyed by scope,
/// so each screen starts clean and screens never leak state into each other.
final class CountryQueryControllerProvider
    extends $NotifierProvider<CountryQueryController, CountryQuery> {
  /// Search/sort/filter state for one list. Auto-disposed and keyed by scope,
  /// so each screen starts clean and screens never leak state into each other.
  CountryQueryControllerProvider._({
    required CountryQueryControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'countryQueryControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$countryQueryControllerHash();

  @override
  String toString() {
    return r'countryQueryControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CountryQueryController create() => CountryQueryController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CountryQuery value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CountryQuery>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is CountryQueryControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$countryQueryControllerHash() =>
    r'9c9347ea103d6f7a4f5c13a7569815e8f1e28420';

/// Search/sort/filter state for one list. Auto-disposed and keyed by scope,
/// so each screen starts clean and screens never leak state into each other.

final class CountryQueryControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          CountryQueryController,
          CountryQuery,
          CountryQuery,
          CountryQuery,
          String
        > {
  CountryQueryControllerFamily._()
    : super(
        retry: null,
        name: r'countryQueryControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Search/sort/filter state for one list. Auto-disposed and keyed by scope,
  /// so each screen starts clean and screens never leak state into each other.

  CountryQueryControllerProvider call(String scope) =>
      CountryQueryControllerProvider._(argument: scope, from: this);

  @override
  String toString() => r'countryQueryControllerProvider';
}

/// Search/sort/filter state for one list. Auto-disposed and keyed by scope,
/// so each screen starts clean and screens never leak state into each other.

abstract class _$CountryQueryController extends $Notifier<CountryQuery> {
  late final _$args = ref.$arg as String;
  String get scope => _$args;

  CountryQuery build(String scope);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CountryQuery, CountryQuery>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CountryQuery, CountryQuery>,
              CountryQuery,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(visibleCountries)
final visibleCountriesProvider = VisibleCountriesFamily._();

final class VisibleCountriesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Country>>,
          List<Country>,
          FutureOr<List<Country>>
        >
    with $FutureModifier<List<Country>>, $FutureProvider<List<Country>> {
  VisibleCountriesProvider._({
    required VisibleCountriesFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'visibleCountriesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$visibleCountriesHash();

  @override
  String toString() {
    return r'visibleCountriesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Country>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Country>> create(Ref ref) {
    final argument = this.argument as String;
    return visibleCountries(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is VisibleCountriesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$visibleCountriesHash() => r'29e5d434b44a5ad0956d6c18c16f0fd98714b608';

final class VisibleCountriesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Country>>, String> {
  VisibleCountriesFamily._()
    : super(
        retry: null,
        name: r'visibleCountriesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  VisibleCountriesProvider call(String scope) =>
      VisibleCountriesProvider._(argument: scope, from: this);

  @override
  String toString() => r'visibleCountriesProvider';
}
