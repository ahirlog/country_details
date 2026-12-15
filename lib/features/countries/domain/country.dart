import 'package:country_details/core/config/env.dart';
import 'package:country_details/features/countries/domain/membership.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'country.freezed.dart';

/// UI-facing country entity. Built from the v5 DTO by `CountryMapper`.
@freezed
abstract class Country with _$Country {
  const factory Country({
    /// ISO 3166-1 alpha-3, the app-wide identifier (routes, favorites…).
    required String code,
    required String alpha2,
    required String name,
    required String officialName,
    @Default(<String>[]) List<String> nativeNames,
    @Default(<String>[]) List<String> alternateNames,
    @Default('') String flagEmoji,
    @Default('') String flagDescription,
    FlagPalette? flagPalette,
    @Default('') String region,
    @Default('') String subregion,
    @Default(<String>[]) List<String> continents,
    @Default(<Capital>[]) List<Capital> capitals,
    @Default(0) int population,
    @Default(0) double areaKm2,
    GeoPoint? center,
    @Default(<String>[]) List<String> borders,
    @Default(<Language>[]) List<Language> languages,
    @Default(<Currency>[]) List<Currency> currencies,
    @Default(<String>[]) List<String> callingCodes,
    @Default(<String>[]) List<String> tlds,
    @Default(<String>[]) List<String> timezones,
    String? demonym,
    @Default('') String drivingSide,
    @Default('') String startOfWeek,
    @Default(false) bool landlocked,
    @Default(false) bool sovereign,
    @Default(false) bool unMember,
    @Default(<Membership>{}) Set<Membership> memberships,
    @Default(CountryLinks()) CountryLinks links,
    String? shortDescription,
    String? longDescription,
    String? governmentType,
  }) = _Country;

  const Country._();

  /// People per km².
  double get density => areaKm2 > 0 ? population / areaKm2 : 0;

  String? get primaryCapital => capitals.isEmpty ? null : capitals.first.name;

  /// No land borders and not landlocked.
  bool get isIsland => !landlocked && borders.isEmpty;

  /// Flag PNG from the REST Countries CDN at the given width.
  String flagUrl({FlagSize size = FlagSize.medium}) =>
      '${Env.flagCdnBaseUrl}/w${size.width}/${alpha2.toLowerCase()}.png';
}

enum FlagSize {
  small(160),
  medium(320),
  large(640),
  xLarge(1280);

  const FlagSize(this.width);
  final int width;
}

@freezed
abstract class GeoPoint with _$GeoPoint {
  const factory GeoPoint({required double lat, required double lng}) =
      _GeoPoint;
}

@freezed
abstract class Capital with _$Capital {
  const factory Capital({required String name, GeoPoint? location}) = _Capital;
}

@freezed
abstract class Language with _$Language {
  const factory Language({required String name, @Default('') String code}) =
      _Language;
}

@freezed
abstract class Currency with _$Currency {
  const factory Currency({
    required String code,
    required String name,
    @Default('') String symbol,
  }) = _Currency;
}

@freezed
abstract class CountryLinks with _$CountryLinks {
  const factory CountryLinks({
    String? googleMaps,
    String? openStreetMaps,
    String? wikipedia,
    String? official,
  }) = _CountryLinks;
}

/// Flag colours as ARGB ints (only present in live v5 data).
@freezed
abstract class FlagPalette with _$FlagPalette {
  const factory FlagPalette({
    int? dominant,
    int? prominent,
    @Default(<int>[]) List<int> colors,
  }) = _FlagPalette;
}
