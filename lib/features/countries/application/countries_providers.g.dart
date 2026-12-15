// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'countries_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(dio)
final dioProvider = DioProvider._();

final class DioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  DioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return dio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$dioHash() => r'cbe28495ff7f4b7706172855983d722dda3b6b71';

@ProviderFor(countriesRepository)
final countriesRepositoryProvider = CountriesRepositoryProvider._();

final class CountriesRepositoryProvider
    extends
        $FunctionalProvider<
          CountriesRepository,
          CountriesRepository,
          CountriesRepository
        >
    with $Provider<CountriesRepository> {
  CountriesRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'countriesRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$countriesRepositoryHash();

  @$internal
  @override
  $ProviderElement<CountriesRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CountriesRepository create(Ref ref) {
    return countriesRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CountriesRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CountriesRepository>(value),
    );
  }
}

String _$countriesRepositoryHash() =>
    r'db821bb3b0ae29b9572af44008eedc0085f4c382';

/// The single source of truth for country data. Loads instantly from the
/// saved copy or the bundled seed; `SyncController` swaps in live data.

@ProviderFor(CountriesController)
final countriesControllerProvider = CountriesControllerProvider._();

/// The single source of truth for country data. Loads instantly from the
/// saved copy or the bundled seed; `SyncController` swaps in live data.
final class CountriesControllerProvider
    extends $AsyncNotifierProvider<CountriesController, CountriesSnapshot> {
  /// The single source of truth for country data. Loads instantly from the
  /// saved copy or the bundled seed; `SyncController` swaps in live data.
  CountriesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'countriesControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$countriesControllerHash();

  @$internal
  @override
  CountriesController create() => CountriesController();
}

String _$countriesControllerHash() =>
    r'ad85c2a0021be5ca9e5f17531335664d5a7bb00b';

/// The single source of truth for country data. Loads instantly from the
/// saved copy or the bundled seed; `SyncController` swaps in live data.

abstract class _$CountriesController extends $AsyncNotifier<CountriesSnapshot> {
  FutureOr<CountriesSnapshot> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<CountriesSnapshot>, CountriesSnapshot>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<CountriesSnapshot>, CountriesSnapshot>,
              AsyncValue<CountriesSnapshot>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(countries)
final countriesProvider = CountriesProvider._();

final class CountriesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Country>>,
          List<Country>,
          FutureOr<List<Country>>
        >
    with $FutureModifier<List<Country>>, $FutureProvider<List<Country>> {
  CountriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'countriesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$countriesHash();

  @$internal
  @override
  $FutureProviderElement<List<Country>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Country>> create(Ref ref) {
    return countries(ref);
  }
}

String _$countriesHash() => r'd881edb406f33f1acf7eda34bc42316ebad7cb0b';

/// Lookup table by alpha-3 code.

@ProviderFor(countryIndex)
final countryIndexProvider = CountryIndexProvider._();

/// Lookup table by alpha-3 code.

final class CountryIndexProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, Country>>,
          Map<String, Country>,
          FutureOr<Map<String, Country>>
        >
    with
        $FutureModifier<Map<String, Country>>,
        $FutureProvider<Map<String, Country>> {
  /// Lookup table by alpha-3 code.
  CountryIndexProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'countryIndexProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$countryIndexHash();

  @$internal
  @override
  $FutureProviderElement<Map<String, Country>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Map<String, Country>> create(Ref ref) {
    return countryIndex(ref);
  }
}

String _$countryIndexHash() => r'bff2f57d57048bdc156e3a9db8309b490144cf39';

@ProviderFor(countryByCode)
final countryByCodeProvider = CountryByCodeFamily._();

final class CountryByCodeProvider
    extends
        $FunctionalProvider<AsyncValue<Country?>, Country?, FutureOr<Country?>>
    with $FutureModifier<Country?>, $FutureProvider<Country?> {
  CountryByCodeProvider._({
    required CountryByCodeFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'countryByCodeProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$countryByCodeHash();

  @override
  String toString() {
    return r'countryByCodeProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Country?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Country?> create(Ref ref) {
    final argument = this.argument as String;
    return countryByCode(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CountryByCodeProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$countryByCodeHash() => r'9166d55e817a1a274aee6315474e9e89b91d2135';

final class CountryByCodeFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Country?>, String> {
  CountryByCodeFamily._()
    : super(
        retry: null,
        name: r'countryByCodeProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CountryByCodeProvider call(String code) =>
      CountryByCodeProvider._(argument: code, from: this);

  @override
  String toString() => r'countryByCodeProvider';
}

@ProviderFor(continentCountries)
final continentCountriesProvider = ContinentCountriesFamily._();

final class ContinentCountriesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Country>>,
          List<Country>,
          FutureOr<List<Country>>
        >
    with $FutureModifier<List<Country>>, $FutureProvider<List<Country>> {
  ContinentCountriesProvider._({
    required ContinentCountriesFamily super.from,
    required Continent super.argument,
  }) : super(
         retry: null,
         name: r'continentCountriesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$continentCountriesHash();

  @override
  String toString() {
    return r'continentCountriesProvider'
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
    final argument = this.argument as Continent;
    return continentCountries(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ContinentCountriesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$continentCountriesHash() =>
    r'1eaa633efb9a489b57dc44f16641ce7d123d042a';

final class ContinentCountriesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Country>>, Continent> {
  ContinentCountriesFamily._()
    : super(
        retry: null,
        name: r'continentCountriesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ContinentCountriesProvider call(Continent continent) =>
      ContinentCountriesProvider._(argument: continent, from: this);

  @override
  String toString() => r'continentCountriesProvider';
}

/// Neighbouring countries, sorted by name.

@ProviderFor(borderCountries)
final borderCountriesProvider = BorderCountriesFamily._();

/// Neighbouring countries, sorted by name.

final class BorderCountriesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Country>>,
          List<Country>,
          FutureOr<List<Country>>
        >
    with $FutureModifier<List<Country>>, $FutureProvider<List<Country>> {
  /// Neighbouring countries, sorted by name.
  BorderCountriesProvider._({
    required BorderCountriesFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'borderCountriesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$borderCountriesHash();

  @override
  String toString() {
    return r'borderCountriesProvider'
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
    return borderCountries(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is BorderCountriesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$borderCountriesHash() => r'c01b58723893b8d80ea60e4bdb909456667b9245';

/// Neighbouring countries, sorted by name.

final class BorderCountriesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Country>>, String> {
  BorderCountriesFamily._()
    : super(
        retry: null,
        name: r'borderCountriesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Neighbouring countries, sorted by name.

  BorderCountriesProvider call(String code) =>
      BorderCountriesProvider._(argument: code, from: this);

  @override
  String toString() => r'borderCountriesProvider';
}

@ProviderFor(continentSummaries)
final continentSummariesProvider = ContinentSummariesProvider._();

final class ContinentSummariesProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<Continent, ContinentSummary>>,
          Map<Continent, ContinentSummary>,
          FutureOr<Map<Continent, ContinentSummary>>
        >
    with
        $FutureModifier<Map<Continent, ContinentSummary>>,
        $FutureProvider<Map<Continent, ContinentSummary>> {
  ContinentSummariesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'continentSummariesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$continentSummariesHash();

  @$internal
  @override
  $FutureProviderElement<Map<Continent, ContinentSummary>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Map<Continent, ContinentSummary>> create(Ref ref) {
    return continentSummaries(ref);
  }
}

String _$continentSummariesHash() =>
    r'e8bee8f52b254f45af82e333a98f12313d69fca4';

@ProviderFor(worldSummary)
final worldSummaryProvider = WorldSummaryProvider._();

final class WorldSummaryProvider
    extends
        $FunctionalProvider<
          AsyncValue<WorldSummary>,
          WorldSummary,
          FutureOr<WorldSummary>
        >
    with $FutureModifier<WorldSummary>, $FutureProvider<WorldSummary> {
  WorldSummaryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'worldSummaryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$worldSummaryHash();

  @$internal
  @override
  $FutureProviderElement<WorldSummary> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<WorldSummary> create(Ref ref) {
    return worldSummary(ref);
  }
}

String _$worldSummaryHash() => r'4f3c44ca754e8ce6718a4a4819b12038b0dace78';
