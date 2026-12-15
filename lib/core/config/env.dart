/// Compile-time configuration.
///
/// Values come from `--dart-define-from-file=config/env.json`
/// (see `config/env.example.json`). Nothing here is read at runtime from disk.
abstract final class Env {
  /// REST Countries v5 API key. Empty means "offline mode": the app runs from
  /// the bundled dataset and never calls the API.
  static const restCountriesApiKey = String.fromEnvironment(
    'REST_COUNTRIES_API_KEY',
  );

  static bool get hasApiKey => restCountriesApiKey.isNotEmpty;

  static const restCountriesBaseUrl =
      'https://api.restcountries.com/countries/v5';

  /// Free, key-less flag CDN. Valid widths include 160, 320, 640 and 1280.
  static const flagCdnBaseUrl = 'https://flags.restcountries.com/v5';

  /// Used by the OpenStreetMap tile layer, as its usage policy requires.
  static const appPackageName = 'com.example.country_details';
}
