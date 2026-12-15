import 'dart:io';

import 'package:country_details/core/error/app_failure.dart';
import 'package:country_details/features/countries/data/countries_repository_impl.dart';
import 'package:country_details/features/countries/data/sources/countries_payload.dart';
import 'package:country_details/features/countries/domain/countries_repository.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fakes.dart';

Future<CountriesPayload> _syncParse(String s) async => parseCountriesPayload(s);

void main() {
  final seed = File('assets/data/countries.v5.json').readAsStringSync();
  final now = DateTime.utc(2026, 12, 2);
  Map<String, dynamic> obj(String name, String a2, String a3) => {
        'names': {'common': name},
        'codes': {'alpha_2': a2, 'alpha_3': a3},
      };

  CountriesRepositoryImpl repo(
    FakeLocalSource local, {
    FakeRemoteSource? remote,
    bool key = true,
  }) =>
      CountriesRepositoryImpl(
        local: local,
        remote: remote ?? FakeRemoteSource(),
        hasApiKey: key,
        parser: _syncParse,
        clock: () => now,
      );

  group('load', () {
    test('falls back to the seed when there is no cache', () async {
      final snapshot = await repo(FakeLocalSource(seed: seed)).load();
      expect(snapshot.origin, DataOrigin.seed);
      expect(snapshot.countries.length, greaterThan(200));
    });

    test('prefers a valid cache', () async {
      final cache = encodeCountriesPayload(
        [obj('Cached', 'CC', 'CCC')],
        source: 'v5',
        generatedAt: now,
      );
      final snapshot =
          await repo(FakeLocalSource(seed: seed, cache: cache)).load();
      expect(snapshot.origin, DataOrigin.cache);
      expect(snapshot.countries.single.name, 'Cached');
      expect(snapshot.updatedAt, now);
    });

    test('ignores a corrupt, unreadable or outdated cache', () async {
      for (final local in [
        FakeLocalSource(seed: seed, cache: '{corrupt'),
        FakeLocalSource(seed: seed, failCacheRead: true),
        FakeLocalSource(
          seed: seed,
          cache: '{"meta":{"schema":0},"objects":[{"names":{"common":"Old"},'
              '"codes":{"alpha_2":"OO","alpha_3":"OLD"}}]}',
        ),
      ]) {
        final snapshot = await repo(local).load();
        expect(snapshot.origin, DataOrigin.seed);
      }
    });
  });

  group('refresh', () {
    test('without an API key throws and never calls the network', () async {
      final remote = FakeRemoteSource();
      final r = repo(FakeLocalSource(seed: seed), remote: remote, key: false);
      expect(r.canRefresh, isFalse);
      await expectLater(r.refresh(), throwsA(isA<MissingApiKeyFailure>()));
      expect(remote.calls, 0);
    });

    test('stores fresh data and reports remote origin', () async {
      final local = FakeLocalSource(seed: seed);
      final r = repo(
        local,
        remote: FakeRemoteSource(objects: [obj('Fresh', 'FR', 'FRS')]),
      );
      final snapshot = await r.refresh();
      expect(snapshot.origin, DataOrigin.remote);
      expect(snapshot.updatedAt, now);
      expect(local.writes, 1);
      // The next load comes from the saved copy.
      expect((await r.load()).countries.single.name, 'Fresh');
    });

    test('maps errors and leaves the cache untouched', () async {
      final local = FakeLocalSource(seed: seed);
      final r = repo(
        local,
        remote: FakeRemoteSource(error: const SocketException('offline')),
      );
      await expectLater(r.refresh(), throwsA(isA<NetworkFailure>()));
      expect(local.writes, 0);
    });
  });
}
