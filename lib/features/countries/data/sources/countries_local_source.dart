import 'dart:io';

import 'package:country_details/core/error/app_failure.dart';
import 'package:country_details/core/storage/preferences.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Reads the bundled seed and reads/writes the saved copy of live data.
abstract interface class CountriesLocalSource {
  Future<String> readSeed();
  Future<String?> readCache();
  Future<void> writeCache(String payload);
}

class DefaultCountriesLocalSource implements CountriesLocalSource {
  DefaultCountriesLocalSource({
    required AssetBundle bundle,
    required SharedPreferences prefs,
    Future<Directory> Function()? directory,
  }) : _bundle = bundle,
       _prefs = prefs,
       _directory = directory ?? getApplicationSupportDirectory;

  static const seedAsset = 'assets/data/countries.v5.json';
  static const _fileName = 'countries.v5.json';

  final AssetBundle _bundle;
  final SharedPreferences _prefs;
  final Future<Directory> Function() _directory;

  @override
  Future<String> readSeed() async {
    try {
      return await _bundle.loadString(seedAsset, cache: false);
    } on Object catch (e) {
      throw CacheFailure(e);
    }
  }

  // The web has no file system: fall back to SharedPreferences (localStorage).

  @override
  Future<String?> readCache() async {
    try {
      if (kIsWeb) return _prefs.getString(PrefKeys.countriesCache);
      final file = File('${(await _directory()).path}/$_fileName');
      return await file.exists() ? await file.readAsString() : null;
    } on Object catch (e) {
      throw CacheFailure(e);
    }
  }

  @override
  Future<void> writeCache(String payload) async {
    try {
      if (kIsWeb) {
        await _prefs.setString(PrefKeys.countriesCache, payload);
        return;
      }
      final dir = await _directory();
      await dir.create(recursive: true);
      // Write to a temp file then rename, so a crash never leaves a
      // half-written cache behind.
      final tmp = File('${dir.path}/$_fileName.tmp');
      await tmp.writeAsString(payload, flush: true);
      await tmp.rename('${dir.path}/$_fileName');
    } on Object catch (e) {
      throw CacheFailure(e);
    }
  }
}
