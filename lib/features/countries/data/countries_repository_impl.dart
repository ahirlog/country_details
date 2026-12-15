import 'package:country_details/core/error/app_failure.dart';
import 'package:country_details/core/utils/logger.dart';
import 'package:country_details/features/countries/data/sources/countries_local_source.dart';
import 'package:country_details/features/countries/data/sources/countries_payload.dart';
import 'package:country_details/features/countries/data/sources/countries_remote_source.dart';
import 'package:country_details/features/countries/domain/countries_repository.dart';
import 'package:flutter/foundation.dart';

typedef PayloadParser = Future<CountriesPayload> Function(String source);

/// Default parser: off the UI isolate.
Future<CountriesPayload> parseInBackground(String source) =>
    compute(parseCountriesPayload, source);

/// Offline-first repository: saved copy → bundled seed, with explicit live
/// refreshes from REST Countries v5.
class CountriesRepositoryImpl implements CountriesRepository {
  CountriesRepositoryImpl({
    required CountriesLocalSource local,
    required CountriesRemoteSource remote,
    required bool hasApiKey,
    PayloadParser parser = parseInBackground,
    DateTime Function() clock = DateTime.now,
  }) : _local = local,
       _remote = remote,
       _hasApiKey = hasApiKey,
       _parse = parser,
       _clock = clock;

  final CountriesLocalSource _local;
  final CountriesRemoteSource _remote;
  final bool _hasApiKey;
  final PayloadParser _parse;
  final DateTime Function() _clock;

  @override
  bool get canRefresh => _hasApiKey;

  @override
  Future<CountriesSnapshot> load() async {
    final cached = await _tryLoadCache();
    if (cached != null) return cached;

    final payload = await _parse(await _local.readSeed());
    AppLogger.i('Loaded ${payload.countries.length} countries from seed');
    return CountriesSnapshot(
      countries: payload.countries,
      origin: DataOrigin.seed,
      updatedAt: payload.generatedAt,
    );
  }

  Future<CountriesSnapshot?> _tryLoadCache() async {
    try {
      final raw = await _local.readCache();
      if (raw == null) return null;
      final payload = await _parse(raw);
      if (payload.schema != countriesSchemaVersion) {
        AppLogger.w('Ignoring cache with schema ${payload.schema}');
        return null;
      }
      return CountriesSnapshot(
        countries: payload.countries,
        origin: DataOrigin.cache,
        updatedAt: payload.generatedAt,
      );
    } on Object catch (e) {
      // A broken cache should never block the app: fall back to the seed.
      AppLogger.w('Ignoring unreadable cache', e);
      return null;
    }
  }

  @override
  Future<CountriesSnapshot> refresh() async {
    if (!_hasApiKey) throw const MissingApiKeyFailure();
    try {
      final objects = await _remote.fetchAll();
      final now = _clock();
      final raw = encodeCountriesPayload(
        objects,
        source: 'v5',
        generatedAt: now,
      );
      final payload = await _parse(raw);
      if (payload.skipped > 0) {
        AppLogger.w('Skipped ${payload.skipped} malformed records');
      }
      await _local.writeCache(raw);
      return CountriesSnapshot(
        countries: payload.countries,
        origin: DataOrigin.remote,
        updatedAt: now,
      );
    } on Object catch (e) {
      throw mapError(e);
    }
  }
}
