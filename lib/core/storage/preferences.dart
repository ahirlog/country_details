import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'preferences.g.dart';

/// Loaded once in `bootstrap()` and injected with `overrideWithValue`, so
/// every reader gets synchronous access.
@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(Ref ref) => throw UnimplementedError(
  'sharedPreferencesProvider must be overridden in bootstrap()',
);

abstract final class PrefKeys {
  static const favorites = 'favorites.v1';
  static const recents = 'recents.v1';
  static const themeMode = 'settings.theme_mode';
  static const countriesCache = 'countries.cache.v1';
}
