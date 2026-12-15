// DTOs mirroring the REST Countries v5 record. Every field has a safe
// default so a missing or null key never crashes parsing.
import 'package:freezed_annotation/freezed_annotation.dart';

part 'country_dto.freezed.dart';
part 'country_dto.g.dart';

@freezed
abstract class CountryDto with _$CountryDto {
  const factory CountryDto({
    required NamesDto names,
    required CodesDto codes,
    @Default(<CapitalDto>[]) List<CapitalDto> capitals,
    @Default(FlagDto()) FlagDto flag,
    @Default('') String region,
    @Default('') String subregion,
    AreaDto? area,
    @Default(<String>[]) List<String> borders,
    @Default(<String>[]) List<String> callingCodes,
    CarsDto? cars,
    ClassificationDto? classification,
    @Default(<String>[]) List<String> continents,
    CoordinatesDto? coordinates,
    @Default(<CurrencyDto>[]) List<CurrencyDto> currencies,
    DateInfoDto? date,
    @Default(<String, DemonymDto>{}) Map<String, DemonymDto> demonyms,
    DescriptionsDto? descriptions,
    String? governmentType,
    @Default(false) bool landlocked,
    @Default(<LanguageDto>[]) List<LanguageDto> languages,
    LinksDto? links,
    @Default(<String, Object?>{}) Map<String, Object?> memberships,
    @Default(0) num population,
    @Default(<String>[]) List<String> timezones,
    @Default(<String>[]) List<String> tlds,
  }) = _CountryDto;

  factory CountryDto.fromJson(Map<String, dynamic> json) =>
      _$CountryDtoFromJson(json);
}

@freezed
abstract class NamesDto with _$NamesDto {
  const factory NamesDto({
    required String common,
    @Default('') String official,
    @Default(<String, NativeNameDto>{}) Map<String, NativeNameDto> native,
    @Default(<String>[]) List<String> alternates,
  }) = _NamesDto;

  factory NamesDto.fromJson(Map<String, dynamic> json) =>
      _$NamesDtoFromJson(json);
}

@freezed
abstract class NativeNameDto with _$NativeNameDto {
  const factory NativeNameDto({
    @Default('') String common,
    @Default('') String official,
  }) = _NativeNameDto;

  factory NativeNameDto.fromJson(Map<String, dynamic> json) =>
      _$NativeNameDtoFromJson(json);
}

@freezed
abstract class CodesDto with _$CodesDto {
  const factory CodesDto({
    @JsonKey(name: 'alpha_2') required String alpha2,
    @JsonKey(name: 'alpha_3') required String alpha3,
    @Default('') String ccn3,
    @Default('') String cioc,
    @Default('') String fifa,
  }) = _CodesDto;

  factory CodesDto.fromJson(Map<String, dynamic> json) =>
      _$CodesDtoFromJson(json);
}

@freezed
abstract class CapitalDto with _$CapitalDto {
  const factory CapitalDto({
    required String name,
    CoordinatesDto? coordinates,
  }) = _CapitalDto;

  factory CapitalDto.fromJson(Map<String, dynamic> json) =>
      _$CapitalDtoFromJson(json);
}

@freezed
abstract class CoordinatesDto with _$CoordinatesDto {
  const factory CoordinatesDto({required double lat, required double lng}) =
      _CoordinatesDto;

  factory CoordinatesDto.fromJson(Map<String, dynamic> json) =>
      _$CoordinatesDtoFromJson(json);
}

@freezed
abstract class FlagDto with _$FlagDto {
  const factory FlagDto({
    @Default('') String emoji,
    String? urlPng,
    String? urlSvg,
    @Default('') String description,
    FlagColorsDto? colors,
  }) = _FlagDto;

  factory FlagDto.fromJson(Map<String, dynamic> json) =>
      _$FlagDtoFromJson(json);
}

@freezed
abstract class FlagColorsDto with _$FlagColorsDto {
  const factory FlagColorsDto({
    String? dominant,
    String? prominent,
    @Default(<FlagSwatchDto>[]) List<FlagSwatchDto> palette,
  }) = _FlagColorsDto;

  factory FlagColorsDto.fromJson(Map<String, dynamic> json) =>
      _$FlagColorsDtoFromJson(json);
}

@freezed
abstract class FlagSwatchDto with _$FlagSwatchDto {
  const factory FlagSwatchDto({
    required String hex,
    @Default(0) num proportion,
  }) = _FlagSwatchDto;

  factory FlagSwatchDto.fromJson(Map<String, dynamic> json) =>
      _$FlagSwatchDtoFromJson(json);
}

@freezed
abstract class AreaDto with _$AreaDto {
  const factory AreaDto({@Default(0) num kilometers, @Default(0) num miles}) =
      _AreaDto;

  factory AreaDto.fromJson(Map<String, dynamic> json) =>
      _$AreaDtoFromJson(json);
}

@freezed
abstract class CarsDto with _$CarsDto {
  const factory CarsDto({
    @Default('') String drivingSide,
    @Default(<String>[]) List<String> signs,
  }) = _CarsDto;

  factory CarsDto.fromJson(Map<String, dynamic> json) =>
      _$CarsDtoFromJson(json);
}

@freezed
abstract class ClassificationDto with _$ClassificationDto {
  const factory ClassificationDto({
    @Default(false) bool sovereign,
    @Default(false) bool unMember,
    @Default('') String isoStatus,
  }) = _ClassificationDto;

  factory ClassificationDto.fromJson(Map<String, dynamic> json) =>
      _$ClassificationDtoFromJson(json);
}

@freezed
abstract class CurrencyDto with _$CurrencyDto {
  const factory CurrencyDto({
    required String code,
    @Default('') String name,
    @Default('') String symbol,
  }) = _CurrencyDto;

  factory CurrencyDto.fromJson(Map<String, dynamic> json) =>
      _$CurrencyDtoFromJson(json);
}

@freezed
abstract class DateInfoDto with _$DateInfoDto {
  const factory DateInfoDto({@Default('') String startOfWeek}) = _DateInfoDto;

  factory DateInfoDto.fromJson(Map<String, dynamic> json) =>
      _$DateInfoDtoFromJson(json);
}

@freezed
abstract class DemonymDto with _$DemonymDto {
  const factory DemonymDto({String? f, String? m}) = _DemonymDto;

  factory DemonymDto.fromJson(Map<String, dynamic> json) =>
      _$DemonymDtoFromJson(json);
}

@freezed
abstract class DescriptionsDto with _$DescriptionsDto {
  const factory DescriptionsDto({String? short, String? long}) =
      _DescriptionsDto;

  factory DescriptionsDto.fromJson(Map<String, dynamic> json) =>
      _$DescriptionsDtoFromJson(json);
}

@freezed
abstract class LanguageDto with _$LanguageDto {
  const factory LanguageDto({
    required String name,
    @JsonKey(name: 'iso639_3') String? iso6393,
    @JsonKey(name: 'iso639_1') String? iso6391,
  }) = _LanguageDto;

  factory LanguageDto.fromJson(Map<String, dynamic> json) =>
      _$LanguageDtoFromJson(json);
}

@freezed
abstract class LinksDto with _$LinksDto {
  const factory LinksDto({
    String? googleMaps,
    String? openStreetMaps,
    String? wikipedia,
    String? official,
  }) = _LinksDto;

  factory LinksDto.fromJson(Map<String, dynamic> json) =>
      _$LinksDtoFromJson(json);
}
