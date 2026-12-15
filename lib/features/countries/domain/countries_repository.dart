import 'package:country_details/features/countries/domain/country.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'countries_repository.freezed.dart';

enum DataOrigin { seed, cache, remote }

@freezed
abstract class CountriesSnapshot with _$CountriesSnapshot {
  const factory CountriesSnapshot({
    required List<Country> countries,
    required DataOrigin origin,
    DateTime? updatedAt,
  }) = _CountriesSnapshot;
}

abstract interface class CountriesRepository {
  /// True when live refreshes are possible (an API key is configured).
  bool get canRefresh;

  /// Fast local load: the saved copy if valid, otherwise the bundled seed.
  /// Never touches the network.
  Future<CountriesSnapshot> load();

  /// Fetches fresh data from REST Countries v5 and saves it locally.
  /// Throws an `AppFailure`; existing local data is left untouched.
  Future<CountriesSnapshot> refresh();
}
