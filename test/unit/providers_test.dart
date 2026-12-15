import 'package:country_details/core/error/app_failure.dart';
import 'package:country_details/core/storage/preferences.dart';
import 'package:country_details/features/compare/application/compare_providers.dart';
import 'package:country_details/features/countries/application/countries_providers.dart';
import 'package:country_details/features/countries/application/country_query_providers.dart';
import 'package:country_details/features/countries/domain/continent.dart';
import 'package:country_details/features/countries/domain/countries_repository.dart';
import 'package:country_details/features/countries/domain/country_query.dart';
import 'package:country_details/features/favorites/application/favorites_providers.dart';
import 'package:country_details/features/settings/application/settings_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/fakes.dart';
import '../helpers/fixtures.dart';

Future<ProviderContainer> makeContainer({
  FakeCountriesRepository? repository,
  Map<String, Object> prefs = const {},
}) async {
  SharedPreferences.setMockInitialValues(prefs);
  final sp = await SharedPreferences.getInstance();
  return ProviderContainer.test(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(sp),
      countriesRepositoryProvider.overrideWithValue(
        repository ?? FakeCountriesRepository(),
      ),
    ],
  );
}

void main() {
  group('countries', () {
    test('index, lookup, continents and borders', () async {
      final c = await makeContainer();
      expect(
        (await c.read(countryByCodeProvider('deu').future))?.name,
        'Germany',
      );
      expect(await c.read(countryByCodeProvider('XXX').future), isNull);
      final asia = await c.read(
        continentCountriesProvider(Continent.asia).future,
      );
      expect(asia.map((e) => e.code), ['JPN']);
      final borders = await c.read(borderCountriesProvider('DEU').future);
      expect(borders.map((e) => e.code), ['AUT', 'FRA']);
      final summaries = await c.read(continentSummariesProvider.future);
      expect(summaries[Continent.europe]?.countries, 3);
      expect(summaries[Continent.antarctica]?.countries, 0);
    });
  });

  group('CountryQueryController', () {
    test('scopes are independent and auto-dispose resets state', () async {
      final c = await makeContainer();
      final europe = countryQueryControllerProvider(Continent.europe.slug);
      final sub = c.listen(europe, (_, _) {});
      c.read(europe.notifier).setText('ger');
      expect(c.read(countryQueryControllerProvider(allScope)).text, '');
      expect(
        (await c.read(
          visibleCountriesProvider(Continent.europe.slug).future,
        )).map((e) => e.name),
        ['Germany'],
      );
      sub.close();
      await c.pump();
      expect(c.read(europe).text, '', reason: 'disposed and rebuilt fresh');
    });

    test(
      're-selecting a sort flips direction; numeric sorts start descending',
      () async {
        final c = await makeContainer();
        final p = countryQueryControllerProvider(allScope);
        c.listen(p, (_, _) {});
        c.read(p.notifier).setSort(CountrySort.population);
        expect(c.read(p).ascending, isFalse);
        c.read(p.notifier).setSort(CountrySort.population);
        expect(c.read(p).ascending, isTrue);
        c.read(p.notifier)
          ..toggleFilter(CountryFilter.eu)
          ..toggleFilter(CountryFilter.eu);
        expect(c.read(p).filters, isEmpty);
      },
    );
  });

  group('favorites & recents', () {
    test('toggle persists and restore re-inserts at index', () async {
      final c = await makeContainer(
        prefs: {
          PrefKeys.favorites: ['FRA'],
        },
      );
      final fav = c.read(favoritesControllerProvider.notifier);
      expect(c.read(favoritesControllerProvider), ['FRA']);
      expect(fav.toggle('DEU'), isTrue);
      expect(c.read(favoritesControllerProvider), ['DEU', 'FRA']);
      expect(fav.toggle('DEU'), isFalse);
      fav.restore('DEU', 1);
      expect(c.read(favoritesControllerProvider), ['FRA', 'DEU']);
      final prefs = c.read(sharedPreferencesProvider);
      expect(prefs.getStringList(PrefKeys.favorites), ['FRA', 'DEU']);
      expect(
        (await c.read(favoriteCountriesProvider.future)).map((e) => e.name),
        ['France', 'Germany'],
      );
    });

    test('recents are de-duplicated and capped', () async {
      final c = await makeContainer();
      final recents = c.read(recentsControllerProvider.notifier);
      for (var i = 0; i < 20; i++) {
        recents.add('C$i');
      }
      recents.add('C5');
      final state = c.read(recentsControllerProvider);
      expect(state.length, RecentsController.maxItems);
      expect(state.first, 'C5');
      expect(state.where((e) => e == 'C5').length, 1);
    });
  });

  group('CompareController', () {
    test('holds two, replaces oldest, swaps', () async {
      final c = await makeContainer();
      final compare = c.read(compareControllerProvider.notifier);
      expect(compare.toggle('DEU'), CompareToggleResult.added);
      expect(compare.toggle('FRA'), CompareToggleResult.added);
      expect(compare.toggle('JPN'), CompareToggleResult.replacedOldest);
      expect(c.read(compareControllerProvider), ['FRA', 'JPN']);
      compare.swap();
      expect(c.read(compareControllerProvider), ['JPN', 'FRA']);
      expect(compare.toggle('JPN'), CompareToggleResult.removed);
      compare.setSlot(0, 'AUT');
      expect(c.read(compareControllerProvider), ['AUT']);
      compare.setAll(['DEU', 'DEU', 'FRA', 'JPN']);
      expect(c.read(compareControllerProvider), ['DEU', 'FRA']);
    });
  });

  group('SyncController', () {
    test('unavailable without an API key', () async {
      final repo = FakeCountriesRepository();
      final c = await makeContainer(repository: repo);
      await c.read(countriesControllerProvider.future);
      final outcome = await c.read(syncControllerProvider.notifier).refresh();
      expect(outcome, RefreshOutcome.unavailable);
      expect(repo.refreshCalls, 0);
    });

    test('updates data on success', () async {
      final fresh = testSnapshot(
        countries: [japan],
        origin: DataOrigin.remote,
        updatedAt: DateTime.now(),
      );
      final repo = FakeCountriesRepository(
        canRefresh: true,
        refreshResult: fresh,
      );
      final c = await makeContainer(repository: repo);
      await c.read(countriesControllerProvider.future);
      final outcome = await c.read(syncControllerProvider.notifier).refresh();
      expect(outcome, RefreshOutcome.updated);
      expect((await c.read(countriesProvider.future)).single.code, 'JPN');
    });

    test('throttles manual refreshes of recent live data', () async {
      final repo = FakeCountriesRepository(
        canRefresh: true,
        initial: testSnapshot(
          origin: DataOrigin.remote,
          updatedAt: DateTime.now(),
        ),
      );
      final c = await makeContainer(repository: repo);
      await c.read(countriesControllerProvider.future);
      final outcome = await c
          .read(syncControllerProvider.notifier)
          .refresh(userInitiated: true);
      expect(outcome, RefreshOutcome.throttled);
      expect(repo.refreshCalls, 0);
    });

    test('keeps data and records the failure', () async {
      final repo = FakeCountriesRepository(
        canRefresh: true,
        refreshError: const UnauthorizedFailure(),
      );
      final c = await makeContainer(repository: repo);
      await c.read(countriesControllerProvider.future);
      final outcome = await c.read(syncControllerProvider.notifier).refresh();
      expect(outcome, RefreshOutcome.failed);
      expect(
        c.read(syncControllerProvider).lastFailure,
        isA<UnauthorizedFailure>(),
      );
      expect(
        (await c.read(countriesProvider.future)).length,
        testCountries.length,
      );
    });

    test(
      'revalidateIfStale skips fresh live data and refreshes the seed',
      () async {
        final fresh = FakeCountriesRepository(
          canRefresh: true,
          initial: testSnapshot(
            origin: DataOrigin.cache,
            updatedAt: DateTime.now(),
          ),
        );
        final c1 = await makeContainer(repository: fresh);
        await c1.read(syncControllerProvider.notifier).revalidateIfStale();
        expect(fresh.refreshCalls, 0);

        final seeded = FakeCountriesRepository(canRefresh: true);
        final c2 = await makeContainer(repository: seeded);
        await c2.read(syncControllerProvider.notifier).revalidateIfStale();
        expect(seeded.refreshCalls, 1);
      },
    );
  });

  test('theme mode persists', () async {
    final c = await makeContainer(prefs: {PrefKeys.themeMode: 'dark'});
    expect(c.read(themeModeControllerProvider), ThemeMode.dark);
    c.read(themeModeControllerProvider.notifier).set(ThemeMode.light);
    expect(
      c.read(sharedPreferencesProvider).getString(PrefKeys.themeMode),
      'light',
    );
  });
}
