// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'country_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CountryDto _$CountryDtoFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_CountryDto',
  json,
  ($checkedConvert) {
    final val = _CountryDto(
      names: $checkedConvert(
        'names',
        (v) => NamesDto.fromJson(v as Map<String, dynamic>),
      ),
      codes: $checkedConvert(
        'codes',
        (v) => CodesDto.fromJson(v as Map<String, dynamic>),
      ),
      capitals: $checkedConvert(
        'capitals',
        (v) =>
            (v as List<dynamic>?)
                ?.map((e) => CapitalDto.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const <CapitalDto>[],
      ),
      flag: $checkedConvert(
        'flag',
        (v) => v == null
            ? const FlagDto()
            : FlagDto.fromJson(v as Map<String, dynamic>),
      ),
      region: $checkedConvert('region', (v) => v as String? ?? ''),
      subregion: $checkedConvert('subregion', (v) => v as String? ?? ''),
      area: $checkedConvert(
        'area',
        (v) => v == null ? null : AreaDto.fromJson(v as Map<String, dynamic>),
      ),
      borders: $checkedConvert(
        'borders',
        (v) =>
            (v as List<dynamic>?)?.map((e) => e as String).toList() ??
            const <String>[],
      ),
      callingCodes: $checkedConvert(
        'calling_codes',
        (v) =>
            (v as List<dynamic>?)?.map((e) => e as String).toList() ??
            const <String>[],
      ),
      cars: $checkedConvert(
        'cars',
        (v) => v == null ? null : CarsDto.fromJson(v as Map<String, dynamic>),
      ),
      classification: $checkedConvert(
        'classification',
        (v) => v == null
            ? null
            : ClassificationDto.fromJson(v as Map<String, dynamic>),
      ),
      continents: $checkedConvert(
        'continents',
        (v) =>
            (v as List<dynamic>?)?.map((e) => e as String).toList() ??
            const <String>[],
      ),
      coordinates: $checkedConvert(
        'coordinates',
        (v) => v == null
            ? null
            : CoordinatesDto.fromJson(v as Map<String, dynamic>),
      ),
      currencies: $checkedConvert(
        'currencies',
        (v) =>
            (v as List<dynamic>?)
                ?.map((e) => CurrencyDto.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const <CurrencyDto>[],
      ),
      date: $checkedConvert(
        'date',
        (v) =>
            v == null ? null : DateInfoDto.fromJson(v as Map<String, dynamic>),
      ),
      demonyms: $checkedConvert(
        'demonyms',
        (v) =>
            (v as Map<String, dynamic>?)?.map(
              (k, e) =>
                  MapEntry(k, DemonymDto.fromJson(e as Map<String, dynamic>)),
            ) ??
            const <String, DemonymDto>{},
      ),
      descriptions: $checkedConvert(
        'descriptions',
        (v) => v == null
            ? null
            : DescriptionsDto.fromJson(v as Map<String, dynamic>),
      ),
      governmentType: $checkedConvert('government_type', (v) => v as String?),
      landlocked: $checkedConvert('landlocked', (v) => v as bool? ?? false),
      languages: $checkedConvert(
        'languages',
        (v) =>
            (v as List<dynamic>?)
                ?.map((e) => LanguageDto.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const <LanguageDto>[],
      ),
      links: $checkedConvert(
        'links',
        (v) => v == null ? null : LinksDto.fromJson(v as Map<String, dynamic>),
      ),
      memberships: $checkedConvert(
        'memberships',
        (v) => v as Map<String, dynamic>? ?? const <String, Object?>{},
      ),
      population: $checkedConvert('population', (v) => v as num? ?? 0),
      timezones: $checkedConvert(
        'timezones',
        (v) =>
            (v as List<dynamic>?)?.map((e) => e as String).toList() ??
            const <String>[],
      ),
      tlds: $checkedConvert(
        'tlds',
        (v) =>
            (v as List<dynamic>?)?.map((e) => e as String).toList() ??
            const <String>[],
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'callingCodes': 'calling_codes',
    'governmentType': 'government_type',
  },
);

Map<String, dynamic> _$CountryDtoToJson(_CountryDto instance) =>
    <String, dynamic>{
      'names': instance.names.toJson(),
      'codes': instance.codes.toJson(),
      'capitals': instance.capitals.map((e) => e.toJson()).toList(),
      'flag': instance.flag.toJson(),
      'region': instance.region,
      'subregion': instance.subregion,
      'area': ?instance.area?.toJson(),
      'borders': instance.borders,
      'calling_codes': instance.callingCodes,
      'cars': ?instance.cars?.toJson(),
      'classification': ?instance.classification?.toJson(),
      'continents': instance.continents,
      'coordinates': ?instance.coordinates?.toJson(),
      'currencies': instance.currencies.map((e) => e.toJson()).toList(),
      'date': ?instance.date?.toJson(),
      'demonyms': instance.demonyms.map((k, e) => MapEntry(k, e.toJson())),
      'descriptions': ?instance.descriptions?.toJson(),
      'government_type': ?instance.governmentType,
      'landlocked': instance.landlocked,
      'languages': instance.languages.map((e) => e.toJson()).toList(),
      'links': ?instance.links?.toJson(),
      'memberships': instance.memberships,
      'population': instance.population,
      'timezones': instance.timezones,
      'tlds': instance.tlds,
    };

_NamesDto _$NamesDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_NamesDto', json, ($checkedConvert) {
      final val = _NamesDto(
        common: $checkedConvert('common', (v) => v as String),
        official: $checkedConvert('official', (v) => v as String? ?? ''),
        native: $checkedConvert(
          'native',
          (v) =>
              (v as Map<String, dynamic>?)?.map(
                (k, e) => MapEntry(
                  k,
                  NativeNameDto.fromJson(e as Map<String, dynamic>),
                ),
              ) ??
              const <String, NativeNameDto>{},
        ),
        alternates: $checkedConvert(
          'alternates',
          (v) =>
              (v as List<dynamic>?)?.map((e) => e as String).toList() ??
              const <String>[],
        ),
      );
      return val;
    });

Map<String, dynamic> _$NamesDtoToJson(_NamesDto instance) => <String, dynamic>{
  'common': instance.common,
  'official': instance.official,
  'native': instance.native.map((k, e) => MapEntry(k, e.toJson())),
  'alternates': instance.alternates,
};

_NativeNameDto _$NativeNameDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_NativeNameDto', json, ($checkedConvert) {
      final val = _NativeNameDto(
        common: $checkedConvert('common', (v) => v as String? ?? ''),
        official: $checkedConvert('official', (v) => v as String? ?? ''),
      );
      return val;
    });

Map<String, dynamic> _$NativeNameDtoToJson(_NativeNameDto instance) =>
    <String, dynamic>{'common': instance.common, 'official': instance.official};

_CodesDto _$CodesDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_CodesDto', json, ($checkedConvert) {
      final val = _CodesDto(
        alpha2: $checkedConvert('alpha_2', (v) => v as String),
        alpha3: $checkedConvert('alpha_3', (v) => v as String),
        ccn3: $checkedConvert('ccn3', (v) => v as String? ?? ''),
        cioc: $checkedConvert('cioc', (v) => v as String? ?? ''),
        fifa: $checkedConvert('fifa', (v) => v as String? ?? ''),
      );
      return val;
    }, fieldKeyMap: const {'alpha2': 'alpha_2', 'alpha3': 'alpha_3'});

Map<String, dynamic> _$CodesDtoToJson(_CodesDto instance) => <String, dynamic>{
  'alpha_2': instance.alpha2,
  'alpha_3': instance.alpha3,
  'ccn3': instance.ccn3,
  'cioc': instance.cioc,
  'fifa': instance.fifa,
};

_CapitalDto _$CapitalDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_CapitalDto', json, ($checkedConvert) {
      final val = _CapitalDto(
        name: $checkedConvert('name', (v) => v as String),
        coordinates: $checkedConvert(
          'coordinates',
          (v) => v == null
              ? null
              : CoordinatesDto.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$CapitalDtoToJson(_CapitalDto instance) =>
    <String, dynamic>{
      'name': instance.name,
      'coordinates': ?instance.coordinates?.toJson(),
    };

_CoordinatesDto _$CoordinatesDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_CoordinatesDto', json, ($checkedConvert) {
      final val = _CoordinatesDto(
        lat: $checkedConvert('lat', (v) => (v as num).toDouble()),
        lng: $checkedConvert('lng', (v) => (v as num).toDouble()),
      );
      return val;
    });

Map<String, dynamic> _$CoordinatesDtoToJson(_CoordinatesDto instance) =>
    <String, dynamic>{'lat': instance.lat, 'lng': instance.lng};

_FlagDto _$FlagDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_FlagDto', json, ($checkedConvert) {
      final val = _FlagDto(
        emoji: $checkedConvert('emoji', (v) => v as String? ?? ''),
        urlPng: $checkedConvert('url_png', (v) => v as String?),
        urlSvg: $checkedConvert('url_svg', (v) => v as String?),
        description: $checkedConvert('description', (v) => v as String? ?? ''),
        colors: $checkedConvert(
          'colors',
          (v) => v == null
              ? null
              : FlagColorsDto.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    }, fieldKeyMap: const {'urlPng': 'url_png', 'urlSvg': 'url_svg'});

Map<String, dynamic> _$FlagDtoToJson(_FlagDto instance) => <String, dynamic>{
  'emoji': instance.emoji,
  'url_png': ?instance.urlPng,
  'url_svg': ?instance.urlSvg,
  'description': instance.description,
  'colors': ?instance.colors?.toJson(),
};

_FlagColorsDto _$FlagColorsDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_FlagColorsDto', json, ($checkedConvert) {
      final val = _FlagColorsDto(
        dominant: $checkedConvert('dominant', (v) => v as String?),
        prominent: $checkedConvert('prominent', (v) => v as String?),
        palette: $checkedConvert(
          'palette',
          (v) =>
              (v as List<dynamic>?)
                  ?.map(
                    (e) => FlagSwatchDto.fromJson(e as Map<String, dynamic>),
                  )
                  .toList() ??
              const <FlagSwatchDto>[],
        ),
      );
      return val;
    });

Map<String, dynamic> _$FlagColorsDtoToJson(_FlagColorsDto instance) =>
    <String, dynamic>{
      'dominant': ?instance.dominant,
      'prominent': ?instance.prominent,
      'palette': instance.palette.map((e) => e.toJson()).toList(),
    };

_FlagSwatchDto _$FlagSwatchDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_FlagSwatchDto', json, ($checkedConvert) {
      final val = _FlagSwatchDto(
        hex: $checkedConvert('hex', (v) => v as String),
        proportion: $checkedConvert('proportion', (v) => v as num? ?? 0),
      );
      return val;
    });

Map<String, dynamic> _$FlagSwatchDtoToJson(_FlagSwatchDto instance) =>
    <String, dynamic>{'hex': instance.hex, 'proportion': instance.proportion};

_AreaDto _$AreaDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_AreaDto', json, ($checkedConvert) {
      final val = _AreaDto(
        kilometers: $checkedConvert('kilometers', (v) => v as num? ?? 0),
        miles: $checkedConvert('miles', (v) => v as num? ?? 0),
      );
      return val;
    });

Map<String, dynamic> _$AreaDtoToJson(_AreaDto instance) => <String, dynamic>{
  'kilometers': instance.kilometers,
  'miles': instance.miles,
};

_CarsDto _$CarsDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_CarsDto', json, ($checkedConvert) {
      final val = _CarsDto(
        drivingSide: $checkedConvert('driving_side', (v) => v as String? ?? ''),
        signs: $checkedConvert(
          'signs',
          (v) =>
              (v as List<dynamic>?)?.map((e) => e as String).toList() ??
              const <String>[],
        ),
      );
      return val;
    }, fieldKeyMap: const {'drivingSide': 'driving_side'});

Map<String, dynamic> _$CarsDtoToJson(_CarsDto instance) => <String, dynamic>{
  'driving_side': instance.drivingSide,
  'signs': instance.signs,
};

_ClassificationDto _$ClassificationDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_ClassificationDto', json, ($checkedConvert) {
      final val = _ClassificationDto(
        sovereign: $checkedConvert('sovereign', (v) => v as bool? ?? false),
        unMember: $checkedConvert('un_member', (v) => v as bool? ?? false),
        isoStatus: $checkedConvert('iso_status', (v) => v as String? ?? ''),
      );
      return val;
    }, fieldKeyMap: const {'unMember': 'un_member', 'isoStatus': 'iso_status'});

Map<String, dynamic> _$ClassificationDtoToJson(_ClassificationDto instance) =>
    <String, dynamic>{
      'sovereign': instance.sovereign,
      'un_member': instance.unMember,
      'iso_status': instance.isoStatus,
    };

_CurrencyDto _$CurrencyDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_CurrencyDto', json, ($checkedConvert) {
      final val = _CurrencyDto(
        code: $checkedConvert('code', (v) => v as String),
        name: $checkedConvert('name', (v) => v as String? ?? ''),
        symbol: $checkedConvert('symbol', (v) => v as String? ?? ''),
      );
      return val;
    });

Map<String, dynamic> _$CurrencyDtoToJson(_CurrencyDto instance) =>
    <String, dynamic>{
      'code': instance.code,
      'name': instance.name,
      'symbol': instance.symbol,
    };

_DateInfoDto _$DateInfoDtoFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_DateInfoDto',
  json,
  ($checkedConvert) {
    final val = _DateInfoDto(
      startOfWeek: $checkedConvert('start_of_week', (v) => v as String? ?? ''),
    );
    return val;
  },
  fieldKeyMap: const {'startOfWeek': 'start_of_week'},
);

Map<String, dynamic> _$DateInfoDtoToJson(_DateInfoDto instance) =>
    <String, dynamic>{'start_of_week': instance.startOfWeek};

_DemonymDto _$DemonymDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_DemonymDto', json, ($checkedConvert) {
      final val = _DemonymDto(
        f: $checkedConvert('f', (v) => v as String?),
        m: $checkedConvert('m', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$DemonymDtoToJson(_DemonymDto instance) =>
    <String, dynamic>{'f': ?instance.f, 'm': ?instance.m};

_DescriptionsDto _$DescriptionsDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_DescriptionsDto', json, ($checkedConvert) {
      final val = _DescriptionsDto(
        short: $checkedConvert('short', (v) => v as String?),
        long: $checkedConvert('long', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$DescriptionsDtoToJson(_DescriptionsDto instance) =>
    <String, dynamic>{'short': ?instance.short, 'long': ?instance.long};

_LanguageDto _$LanguageDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_LanguageDto', json, ($checkedConvert) {
      final val = _LanguageDto(
        name: $checkedConvert('name', (v) => v as String),
        iso6393: $checkedConvert('iso639_3', (v) => v as String?),
        iso6391: $checkedConvert('iso639_1', (v) => v as String?),
      );
      return val;
    }, fieldKeyMap: const {'iso6393': 'iso639_3', 'iso6391': 'iso639_1'});

Map<String, dynamic> _$LanguageDtoToJson(_LanguageDto instance) =>
    <String, dynamic>{
      'name': instance.name,
      'iso639_3': ?instance.iso6393,
      'iso639_1': ?instance.iso6391,
    };

_LinksDto _$LinksDtoFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_LinksDto',
  json,
  ($checkedConvert) {
    final val = _LinksDto(
      googleMaps: $checkedConvert('google_maps', (v) => v as String?),
      openStreetMaps: $checkedConvert('open_street_maps', (v) => v as String?),
      wikipedia: $checkedConvert('wikipedia', (v) => v as String?),
      official: $checkedConvert('official', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'googleMaps': 'google_maps',
    'openStreetMaps': 'open_street_maps',
  },
);

Map<String, dynamic> _$LinksDtoToJson(_LinksDto instance) => <String, dynamic>{
  'google_maps': ?instance.googleMaps,
  'open_street_maps': ?instance.openStreetMaps,
  'wikipedia': ?instance.wikipedia,
  'official': ?instance.official,
};
