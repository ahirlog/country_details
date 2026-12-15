import 'dart:async';

import 'package:country_details/core/error/app_failure.dart';
import 'package:country_details/features/countries/data/sources/countries_local_source.dart';
import 'package:country_details/features/countries/data/sources/countries_remote_source.dart';
import 'package:country_details/features/countries/domain/countries_repository.dart';

import 'fixtures.dart';

class FakeCountriesRepository implements CountriesRepository {
  FakeCountriesRepository({
    this.canRefresh = false,
    CountriesSnapshot? initial,
    this.refreshResult,
    this.refreshError,
  }) : initial = initial ?? testSnapshot();

  @override
  final bool canRefresh;
  final CountriesSnapshot initial;
  CountriesSnapshot? refreshResult;
  AppFailure? refreshError;
  int loadCalls = 0;
  int refreshCalls = 0;

  @override
  Future<CountriesSnapshot> load() async {
    loadCalls++;
    return initial;
  }

  @override
  Future<CountriesSnapshot> refresh() async {
    refreshCalls++;
    if (refreshError != null) throw refreshError!;
    return refreshResult ?? initial;
  }
}

class FakeLocalSource implements CountriesLocalSource {
  FakeLocalSource({required this.seed, this.cache, this.failCacheRead = false});

  final String seed;
  String? cache;
  bool failCacheRead;
  int writes = 0;

  @override
  Future<String> readSeed() async => seed;

  @override
  Future<String?> readCache() async {
    if (failCacheRead) throw const CacheFailure('boom');
    return cache;
  }

  @override
  Future<void> writeCache(String payload) async {
    writes++;
    cache = payload;
  }
}

class FakeRemoteSource implements CountriesRemoteSource {
  FakeRemoteSource({this.objects = const [], this.error});

  final List<Map<String, dynamic>> objects;
  final Object? error;
  int calls = 0;

  @override
  Future<List<Map<String, dynamic>>> fetchAll() async {
    calls++;
    if (error != null) throw error!;
    return objects;
  }
}
