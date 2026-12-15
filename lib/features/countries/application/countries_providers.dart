import 'package:collection/collection.dart';
import 'package:country_details/core/config/env.dart';
import 'package:country_details/core/network/dio_client.dart';
import 'package:country_details/core/storage/preferences.dart';
import 'package:country_details/features/countries/data/countries_repository_impl.dart';
import 'package:country_details/features/countries/data/sources/countries_local_source.dart';
import 'package:country_details/features/countries/data/sources/countries_remote_source.dart';
import 'package:country_details/features/countries/domain/continent.dart';
import 'package:country_details/features/countries/domain/countries_repository.dart';
import 'package:country_details/features/countries/domain/country.dart';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'countries_providers.g.dart';

// ---------------------------------------------------------------------------
// Infrastructure
// ---------------------------------------------------------------------------

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final dio = buildDio();
  ref.onDispose(dio.close);
  return dio;
}

@Riverpod(keepAlive: true)
CountriesRepository countriesRepository(Ref ref) => CountriesRepositoryImpl(
  local: DefaultCountriesLocalSource(
    bundle: rootBundle,
    prefs: ref.watch(sharedPreferencesProvider),
  ),
  remote: DioCountriesRemoteSource(ref.watch(dioProvider)),
  hasApiKey: Env.hasApiKey,
);

// ---------------------------------------------------------------------------
// Data
// ---------------------------------------------------------------------------

/// The single source of truth for country data. Loads instantly from the
/// saved copy or the bundled seed; `SyncController` swaps in live data.
@Riverpod(keepAlive: true)
class CountriesController extends _$CountriesController {
  @override
  Future<CountriesSnapshot> build() =>
      ref.watch(countriesRepositoryProvider).load();

  /// Replaces the data after a successful live refresh.
  void replace(CountriesSnapshot snapshot) => state = AsyncData(snapshot);
}

@Riverpod(keepAlive: true)
Future<List<Country>> countries(Ref ref) async =>
    (await ref.watch(countriesControllerProvider.future)).countries;

/// Lookup table by alpha-3 code.
@Riverpod(keepAlive: true)
Future<Map<String, Country>> countryIndex(Ref ref) async => {
  for (final c in await ref.watch(countriesProvider.future)) c.code: c,
};

@riverpod
Future<Country?> countryByCode(Ref ref, String code) async =>
    (await ref.watch(countryIndexProvider.future))[code.toUpperCase()];

@riverpod
Future<List<Country>> continentCountries(Ref ref, Continent continent) async =>
    (await ref.watch(
      countriesProvider.future,
    )).where((c) => c.continents.contains(continent.label)).toList();

/// Neighbouring countries, sorted by name.
@riverpod
Future<List<Country>> borderCountries(Ref ref, String code) async {
  final index = await ref.watch(countryIndexProvider.future);
  final country = index[code.toUpperCase()];
  if (country == null) return const [];
  return country.borders.map((b) => index[b]).nonNulls.toList()
    ..sort((a, b) => a.name.compareTo(b.name));
}

typedef ContinentSummary = ({int countries, int population});

@riverpod
Future<Map<Continent, ContinentSummary>> continentSummaries(Ref ref) async {
  final all = await ref.watch(countriesProvider.future);
  return {
    for (final continent in Continent.values)
      continent: () {
        final members = all.where(
          (c) => c.continents.contains(continent.label),
        );
        return (
          countries: members.length,
          population: members.map((c) => c.population).sum,
        );
      }(),
  };
}

typedef WorldSummary = ({int countries, int population});

@riverpod
Future<WorldSummary> worldSummary(Ref ref) async {
  final all = await ref.watch(countriesProvider.future);
  return (countries: all.length, population: all.map((c) => c.population).sum);
}
