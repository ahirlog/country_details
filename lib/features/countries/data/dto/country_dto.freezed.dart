// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'country_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CountryDto {

 NamesDto get names; CodesDto get codes; List<CapitalDto> get capitals; FlagDto get flag; String get region; String get subregion; AreaDto? get area; List<String> get borders; List<String> get callingCodes; CarsDto? get cars; ClassificationDto? get classification; List<String> get continents; CoordinatesDto? get coordinates; List<CurrencyDto> get currencies; DateInfoDto? get date; Map<String, DemonymDto> get demonyms; DescriptionsDto? get descriptions; String? get governmentType; bool get landlocked; List<LanguageDto> get languages; LinksDto? get links; Map<String, Object?> get memberships; num get population; List<String> get timezones; List<String> get tlds;
/// Create a copy of CountryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CountryDtoCopyWith<CountryDto> get copyWith => _$CountryDtoCopyWithImpl<CountryDto>(this as CountryDto, _$identity);

  /// Serializes this CountryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CountryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CountryDto&&(identical(other.names, _this.names) || other.names == _this.names)&&(identical(other.codes, _this.codes) || other.codes == _this.codes)&&const DeepCollectionEquality().equals(other.capitals, _this.capitals)&&(identical(other.flag, _this.flag) || other.flag == _this.flag)&&(identical(other.region, _this.region) || other.region == _this.region)&&(identical(other.subregion, _this.subregion) || other.subregion == _this.subregion)&&(identical(other.area, _this.area) || other.area == _this.area)&&const DeepCollectionEquality().equals(other.borders, _this.borders)&&const DeepCollectionEquality().equals(other.callingCodes, _this.callingCodes)&&(identical(other.cars, _this.cars) || other.cars == _this.cars)&&(identical(other.classification, _this.classification) || other.classification == _this.classification)&&const DeepCollectionEquality().equals(other.continents, _this.continents)&&(identical(other.coordinates, _this.coordinates) || other.coordinates == _this.coordinates)&&const DeepCollectionEquality().equals(other.currencies, _this.currencies)&&(identical(other.date, _this.date) || other.date == _this.date)&&const DeepCollectionEquality().equals(other.demonyms, _this.demonyms)&&(identical(other.descriptions, _this.descriptions) || other.descriptions == _this.descriptions)&&(identical(other.governmentType, _this.governmentType) || other.governmentType == _this.governmentType)&&(identical(other.landlocked, _this.landlocked) || other.landlocked == _this.landlocked)&&const DeepCollectionEquality().equals(other.languages, _this.languages)&&(identical(other.links, _this.links) || other.links == _this.links)&&const DeepCollectionEquality().equals(other.memberships, _this.memberships)&&(identical(other.population, _this.population) || other.population == _this.population)&&const DeepCollectionEquality().equals(other.timezones, _this.timezones)&&const DeepCollectionEquality().equals(other.tlds, _this.tlds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CountryDto;
  return Object.hashAll([runtimeType,_this.names,_this.codes,const DeepCollectionEquality().hash(_this.capitals),_this.flag,_this.region,_this.subregion,_this.area,const DeepCollectionEquality().hash(_this.borders),const DeepCollectionEquality().hash(_this.callingCodes),_this.cars,_this.classification,const DeepCollectionEquality().hash(_this.continents),_this.coordinates,const DeepCollectionEquality().hash(_this.currencies),_this.date,const DeepCollectionEquality().hash(_this.demonyms),_this.descriptions,_this.governmentType,_this.landlocked,const DeepCollectionEquality().hash(_this.languages),_this.links,const DeepCollectionEquality().hash(_this.memberships),_this.population,const DeepCollectionEquality().hash(_this.timezones),const DeepCollectionEquality().hash(_this.tlds)]);
}

@override
String toString() {
  final _this = this as CountryDto;
  return 'CountryDto(names: ${_this.names}, codes: ${_this.codes}, capitals: ${_this.capitals}, flag: ${_this.flag}, region: ${_this.region}, subregion: ${_this.subregion}, area: ${_this.area}, borders: ${_this.borders}, callingCodes: ${_this.callingCodes}, cars: ${_this.cars}, classification: ${_this.classification}, continents: ${_this.continents}, coordinates: ${_this.coordinates}, currencies: ${_this.currencies}, date: ${_this.date}, demonyms: ${_this.demonyms}, descriptions: ${_this.descriptions}, governmentType: ${_this.governmentType}, landlocked: ${_this.landlocked}, languages: ${_this.languages}, links: ${_this.links}, memberships: ${_this.memberships}, population: ${_this.population}, timezones: ${_this.timezones}, tlds: ${_this.tlds})';
}


}

/// @nodoc
abstract mixin class $CountryDtoCopyWith<$Res>  {
  factory $CountryDtoCopyWith(CountryDto value, $Res Function(CountryDto) _then) = _$CountryDtoCopyWithImpl;
@useResult
$Res call({
 NamesDto names, CodesDto codes, List<CapitalDto> capitals, FlagDto flag, String region, String subregion, AreaDto? area, List<String> borders, List<String> callingCodes, CarsDto? cars, ClassificationDto? classification, List<String> continents, CoordinatesDto? coordinates, List<CurrencyDto> currencies, DateInfoDto? date, Map<String, DemonymDto> demonyms, DescriptionsDto? descriptions, String? governmentType, bool landlocked, List<LanguageDto> languages, LinksDto? links, Map<String, Object?> memberships, num population, List<String> timezones, List<String> tlds
});


$NamesDtoCopyWith<$Res> get names;$CodesDtoCopyWith<$Res> get codes;$FlagDtoCopyWith<$Res> get flag;$AreaDtoCopyWith<$Res>? get area;$CarsDtoCopyWith<$Res>? get cars;$ClassificationDtoCopyWith<$Res>? get classification;$CoordinatesDtoCopyWith<$Res>? get coordinates;$DateInfoDtoCopyWith<$Res>? get date;$DescriptionsDtoCopyWith<$Res>? get descriptions;$LinksDtoCopyWith<$Res>? get links;

}
/// @nodoc
class _$CountryDtoCopyWithImpl<$Res>
    implements $CountryDtoCopyWith<$Res> {
  _$CountryDtoCopyWithImpl(this._self, this._then);

  final CountryDto _self;
  final $Res Function(CountryDto) _then;

/// Create a copy of CountryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? names = null,Object? codes = null,Object? capitals = null,Object? flag = null,Object? region = null,Object? subregion = null,Object? area = freezed,Object? borders = null,Object? callingCodes = null,Object? cars = freezed,Object? classification = freezed,Object? continents = null,Object? coordinates = freezed,Object? currencies = null,Object? date = freezed,Object? demonyms = null,Object? descriptions = freezed,Object? governmentType = freezed,Object? landlocked = null,Object? languages = null,Object? links = freezed,Object? memberships = null,Object? population = null,Object? timezones = null,Object? tlds = null,}) {
  return _then(CountryDto(
names: null == names ? _self.names : names // ignore: cast_nullable_to_non_nullable
as NamesDto,codes: null == codes ? _self.codes : codes // ignore: cast_nullable_to_non_nullable
as CodesDto,capitals: null == capitals ? _self.capitals : capitals // ignore: cast_nullable_to_non_nullable
as List<CapitalDto>,flag: null == flag ? _self.flag : flag // ignore: cast_nullable_to_non_nullable
as FlagDto,region: null == region ? _self.region : region // ignore: cast_nullable_to_non_nullable
as String,subregion: null == subregion ? _self.subregion : subregion // ignore: cast_nullable_to_non_nullable
as String,area: freezed == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as AreaDto?,borders: null == borders ? _self.borders : borders // ignore: cast_nullable_to_non_nullable
as List<String>,callingCodes: null == callingCodes ? _self.callingCodes : callingCodes // ignore: cast_nullable_to_non_nullable
as List<String>,cars: freezed == cars ? _self.cars : cars // ignore: cast_nullable_to_non_nullable
as CarsDto?,classification: freezed == classification ? _self.classification : classification // ignore: cast_nullable_to_non_nullable
as ClassificationDto?,continents: null == continents ? _self.continents : continents // ignore: cast_nullable_to_non_nullable
as List<String>,coordinates: freezed == coordinates ? _self.coordinates : coordinates // ignore: cast_nullable_to_non_nullable
as CoordinatesDto?,currencies: null == currencies ? _self.currencies : currencies // ignore: cast_nullable_to_non_nullable
as List<CurrencyDto>,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateInfoDto?,demonyms: null == demonyms ? _self.demonyms : demonyms // ignore: cast_nullable_to_non_nullable
as Map<String, DemonymDto>,descriptions: freezed == descriptions ? _self.descriptions : descriptions // ignore: cast_nullable_to_non_nullable
as DescriptionsDto?,governmentType: freezed == governmentType ? _self.governmentType : governmentType // ignore: cast_nullable_to_non_nullable
as String?,landlocked: null == landlocked ? _self.landlocked : landlocked // ignore: cast_nullable_to_non_nullable
as bool,languages: null == languages ? _self.languages : languages // ignore: cast_nullable_to_non_nullable
as List<LanguageDto>,links: freezed == links ? _self.links : links // ignore: cast_nullable_to_non_nullable
as LinksDto?,memberships: null == memberships ? _self.memberships : memberships // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,population: null == population ? _self.population : population // ignore: cast_nullable_to_non_nullable
as num,timezones: null == timezones ? _self.timezones : timezones // ignore: cast_nullable_to_non_nullable
as List<String>,tlds: null == tlds ? _self.tlds : tlds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of CountryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NamesDtoCopyWith<$Res> get names {
  
  return $NamesDtoCopyWith<$Res>(_self.names, (value) {
    return _then(_self.copyWith(names: value));
  });
}/// Create a copy of CountryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CodesDtoCopyWith<$Res> get codes {
  
  return $CodesDtoCopyWith<$Res>(_self.codes, (value) {
    return _then(_self.copyWith(codes: value));
  });
}/// Create a copy of CountryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FlagDtoCopyWith<$Res> get flag {
  
  return $FlagDtoCopyWith<$Res>(_self.flag, (value) {
    return _then(_self.copyWith(flag: value));
  });
}/// Create a copy of CountryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AreaDtoCopyWith<$Res>? get area {
    if (_self.area == null) {
    return null;
  }

  return $AreaDtoCopyWith<$Res>(_self.area!, (value) {
    return _then(_self.copyWith(area: value));
  });
}/// Create a copy of CountryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CarsDtoCopyWith<$Res>? get cars {
    if (_self.cars == null) {
    return null;
  }

  return $CarsDtoCopyWith<$Res>(_self.cars!, (value) {
    return _then(_self.copyWith(cars: value));
  });
}/// Create a copy of CountryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClassificationDtoCopyWith<$Res>? get classification {
    if (_self.classification == null) {
    return null;
  }

  return $ClassificationDtoCopyWith<$Res>(_self.classification!, (value) {
    return _then(_self.copyWith(classification: value));
  });
}/// Create a copy of CountryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoordinatesDtoCopyWith<$Res>? get coordinates {
    if (_self.coordinates == null) {
    return null;
  }

  return $CoordinatesDtoCopyWith<$Res>(_self.coordinates!, (value) {
    return _then(_self.copyWith(coordinates: value));
  });
}/// Create a copy of CountryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DateInfoDtoCopyWith<$Res>? get date {
    if (_self.date == null) {
    return null;
  }

  return $DateInfoDtoCopyWith<$Res>(_self.date!, (value) {
    return _then(_self.copyWith(date: value));
  });
}/// Create a copy of CountryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DescriptionsDtoCopyWith<$Res>? get descriptions {
    if (_self.descriptions == null) {
    return null;
  }

  return $DescriptionsDtoCopyWith<$Res>(_self.descriptions!, (value) {
    return _then(_self.copyWith(descriptions: value));
  });
}/// Create a copy of CountryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LinksDtoCopyWith<$Res>? get links {
    if (_self.links == null) {
    return null;
  }

  return $LinksDtoCopyWith<$Res>(_self.links!, (value) {
    return _then(_self.copyWith(links: value));
  });
}
}


/// Adds pattern-matching-related methods to [CountryDto].
extension CountryDtoPatterns on CountryDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CountryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CountryDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CountryDto value)  $default,){
final _that = this;
switch (_that) {
case _CountryDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CountryDto value)?  $default,){
final _that = this;
switch (_that) {
case _CountryDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NamesDto names,  CodesDto codes,  List<CapitalDto> capitals,  FlagDto flag,  String region,  String subregion,  AreaDto? area,  List<String> borders,  List<String> callingCodes,  CarsDto? cars,  ClassificationDto? classification,  List<String> continents,  CoordinatesDto? coordinates,  List<CurrencyDto> currencies,  DateInfoDto? date,  Map<String, DemonymDto> demonyms,  DescriptionsDto? descriptions,  String? governmentType,  bool landlocked,  List<LanguageDto> languages,  LinksDto? links,  Map<String, Object?> memberships,  num population,  List<String> timezones,  List<String> tlds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CountryDto() when $default != null:
return $default(_that.names,_that.codes,_that.capitals,_that.flag,_that.region,_that.subregion,_that.area,_that.borders,_that.callingCodes,_that.cars,_that.classification,_that.continents,_that.coordinates,_that.currencies,_that.date,_that.demonyms,_that.descriptions,_that.governmentType,_that.landlocked,_that.languages,_that.links,_that.memberships,_that.population,_that.timezones,_that.tlds);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NamesDto names,  CodesDto codes,  List<CapitalDto> capitals,  FlagDto flag,  String region,  String subregion,  AreaDto? area,  List<String> borders,  List<String> callingCodes,  CarsDto? cars,  ClassificationDto? classification,  List<String> continents,  CoordinatesDto? coordinates,  List<CurrencyDto> currencies,  DateInfoDto? date,  Map<String, DemonymDto> demonyms,  DescriptionsDto? descriptions,  String? governmentType,  bool landlocked,  List<LanguageDto> languages,  LinksDto? links,  Map<String, Object?> memberships,  num population,  List<String> timezones,  List<String> tlds)  $default,) {final _that = this;
switch (_that) {
case _CountryDto():
return $default(_that.names,_that.codes,_that.capitals,_that.flag,_that.region,_that.subregion,_that.area,_that.borders,_that.callingCodes,_that.cars,_that.classification,_that.continents,_that.coordinates,_that.currencies,_that.date,_that.demonyms,_that.descriptions,_that.governmentType,_that.landlocked,_that.languages,_that.links,_that.memberships,_that.population,_that.timezones,_that.tlds);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NamesDto names,  CodesDto codes,  List<CapitalDto> capitals,  FlagDto flag,  String region,  String subregion,  AreaDto? area,  List<String> borders,  List<String> callingCodes,  CarsDto? cars,  ClassificationDto? classification,  List<String> continents,  CoordinatesDto? coordinates,  List<CurrencyDto> currencies,  DateInfoDto? date,  Map<String, DemonymDto> demonyms,  DescriptionsDto? descriptions,  String? governmentType,  bool landlocked,  List<LanguageDto> languages,  LinksDto? links,  Map<String, Object?> memberships,  num population,  List<String> timezones,  List<String> tlds)?  $default,) {final _that = this;
switch (_that) {
case _CountryDto() when $default != null:
return $default(_that.names,_that.codes,_that.capitals,_that.flag,_that.region,_that.subregion,_that.area,_that.borders,_that.callingCodes,_that.cars,_that.classification,_that.continents,_that.coordinates,_that.currencies,_that.date,_that.demonyms,_that.descriptions,_that.governmentType,_that.landlocked,_that.languages,_that.links,_that.memberships,_that.population,_that.timezones,_that.tlds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CountryDto implements CountryDto {
  const _CountryDto({required this.names, required this.codes,  List<CapitalDto> capitals = const <CapitalDto>[], this.flag = const FlagDto(), this.region = '', this.subregion = '', this.area,  List<String> borders = const <String>[],  List<String> callingCodes = const <String>[], this.cars, this.classification,  List<String> continents = const <String>[], this.coordinates,  List<CurrencyDto> currencies = const <CurrencyDto>[], this.date,  Map<String, DemonymDto> demonyms = const <String, DemonymDto>{}, this.descriptions, this.governmentType, this.landlocked = false,  List<LanguageDto> languages = const <LanguageDto>[], this.links,  Map<String, Object?> memberships = const <String, Object?>{}, this.population = 0,  List<String> timezones = const <String>[],  List<String> tlds = const <String>[]}): _capitals = capitals,_borders = borders,_callingCodes = callingCodes,_continents = continents,_currencies = currencies,_demonyms = demonyms,_languages = languages,_memberships = memberships,_timezones = timezones,_tlds = tlds;
  factory _CountryDto.fromJson(Map<String, dynamic> json) => _$CountryDtoFromJson(json);

@override final  NamesDto names;
@override final  CodesDto codes;
 final  List<CapitalDto> _capitals;
@override@JsonKey() List<CapitalDto> get capitals {
  if (_capitals is EqualUnmodifiableListView) return _capitals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_capitals);
}

@override@JsonKey() final  FlagDto flag;
@override@JsonKey() final  String region;
@override@JsonKey() final  String subregion;
@override final  AreaDto? area;
 final  List<String> _borders;
@override@JsonKey() List<String> get borders {
  if (_borders is EqualUnmodifiableListView) return _borders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_borders);
}

 final  List<String> _callingCodes;
@override@JsonKey() List<String> get callingCodes {
  if (_callingCodes is EqualUnmodifiableListView) return _callingCodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_callingCodes);
}

@override final  CarsDto? cars;
@override final  ClassificationDto? classification;
 final  List<String> _continents;
@override@JsonKey() List<String> get continents {
  if (_continents is EqualUnmodifiableListView) return _continents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_continents);
}

@override final  CoordinatesDto? coordinates;
 final  List<CurrencyDto> _currencies;
@override@JsonKey() List<CurrencyDto> get currencies {
  if (_currencies is EqualUnmodifiableListView) return _currencies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_currencies);
}

@override final  DateInfoDto? date;
 final  Map<String, DemonymDto> _demonyms;
@override@JsonKey() Map<String, DemonymDto> get demonyms {
  if (_demonyms is EqualUnmodifiableMapView) return _demonyms;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_demonyms);
}

@override final  DescriptionsDto? descriptions;
@override final  String? governmentType;
@override@JsonKey() final  bool landlocked;
 final  List<LanguageDto> _languages;
@override@JsonKey() List<LanguageDto> get languages {
  if (_languages is EqualUnmodifiableListView) return _languages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_languages);
}

@override final  LinksDto? links;
 final  Map<String, Object?> _memberships;
@override@JsonKey() Map<String, Object?> get memberships {
  if (_memberships is EqualUnmodifiableMapView) return _memberships;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_memberships);
}

@override@JsonKey() final  num population;
 final  List<String> _timezones;
@override@JsonKey() List<String> get timezones {
  if (_timezones is EqualUnmodifiableListView) return _timezones;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_timezones);
}

 final  List<String> _tlds;
@override@JsonKey() List<String> get tlds {
  if (_tlds is EqualUnmodifiableListView) return _tlds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tlds);
}


/// Create a copy of CountryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CountryDtoCopyWith<_CountryDto> get copyWith => __$CountryDtoCopyWithImpl<_CountryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CountryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CountryDto&&(identical(other.names, names) || other.names == names)&&(identical(other.codes, codes) || other.codes == codes)&&const DeepCollectionEquality().equals(other.capitals, _capitals)&&(identical(other.flag, flag) || other.flag == flag)&&(identical(other.region, region) || other.region == region)&&(identical(other.subregion, subregion) || other.subregion == subregion)&&(identical(other.area, area) || other.area == area)&&const DeepCollectionEquality().equals(other.borders, _borders)&&const DeepCollectionEquality().equals(other.callingCodes, _callingCodes)&&(identical(other.cars, cars) || other.cars == cars)&&(identical(other.classification, classification) || other.classification == classification)&&const DeepCollectionEquality().equals(other.continents, _continents)&&(identical(other.coordinates, coordinates) || other.coordinates == coordinates)&&const DeepCollectionEquality().equals(other.currencies, _currencies)&&(identical(other.date, date) || other.date == date)&&const DeepCollectionEquality().equals(other.demonyms, _demonyms)&&(identical(other.descriptions, descriptions) || other.descriptions == descriptions)&&(identical(other.governmentType, governmentType) || other.governmentType == governmentType)&&(identical(other.landlocked, landlocked) || other.landlocked == landlocked)&&const DeepCollectionEquality().equals(other.languages, _languages)&&(identical(other.links, links) || other.links == links)&&const DeepCollectionEquality().equals(other.memberships, _memberships)&&(identical(other.population, population) || other.population == population)&&const DeepCollectionEquality().equals(other.timezones, _timezones)&&const DeepCollectionEquality().equals(other.tlds, _tlds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,names,codes,const DeepCollectionEquality().hash(_capitals),flag,region,subregion,area,const DeepCollectionEquality().hash(_borders),const DeepCollectionEquality().hash(_callingCodes),cars,classification,const DeepCollectionEquality().hash(_continents),coordinates,const DeepCollectionEquality().hash(_currencies),date,const DeepCollectionEquality().hash(_demonyms),descriptions,governmentType,landlocked,const DeepCollectionEquality().hash(_languages),links,const DeepCollectionEquality().hash(_memberships),population,const DeepCollectionEquality().hash(_timezones),const DeepCollectionEquality().hash(_tlds)]);
}

@override
String toString() {
    return 'CountryDto(names: $names, codes: $codes, capitals: $capitals, flag: $flag, region: $region, subregion: $subregion, area: $area, borders: $borders, callingCodes: $callingCodes, cars: $cars, classification: $classification, continents: $continents, coordinates: $coordinates, currencies: $currencies, date: $date, demonyms: $demonyms, descriptions: $descriptions, governmentType: $governmentType, landlocked: $landlocked, languages: $languages, links: $links, memberships: $memberships, population: $population, timezones: $timezones, tlds: $tlds)';
}


}

/// @nodoc
abstract mixin class _$CountryDtoCopyWith<$Res> implements $CountryDtoCopyWith<$Res> {
  factory _$CountryDtoCopyWith(_CountryDto value, $Res Function(_CountryDto) _then) = __$CountryDtoCopyWithImpl;
@override @useResult
$Res call({
 NamesDto names, CodesDto codes, List<CapitalDto> capitals, FlagDto flag, String region, String subregion, AreaDto? area, List<String> borders, List<String> callingCodes, CarsDto? cars, ClassificationDto? classification, List<String> continents, CoordinatesDto? coordinates, List<CurrencyDto> currencies, DateInfoDto? date, Map<String, DemonymDto> demonyms, DescriptionsDto? descriptions, String? governmentType, bool landlocked, List<LanguageDto> languages, LinksDto? links, Map<String, Object?> memberships, num population, List<String> timezones, List<String> tlds
});


@override $NamesDtoCopyWith<$Res> get names;@override $CodesDtoCopyWith<$Res> get codes;@override $FlagDtoCopyWith<$Res> get flag;@override $AreaDtoCopyWith<$Res>? get area;@override $CarsDtoCopyWith<$Res>? get cars;@override $ClassificationDtoCopyWith<$Res>? get classification;@override $CoordinatesDtoCopyWith<$Res>? get coordinates;@override $DateInfoDtoCopyWith<$Res>? get date;@override $DescriptionsDtoCopyWith<$Res>? get descriptions;@override $LinksDtoCopyWith<$Res>? get links;

}
/// @nodoc
class __$CountryDtoCopyWithImpl<$Res>
    implements _$CountryDtoCopyWith<$Res> {
  __$CountryDtoCopyWithImpl(this._self, this._then);

  final _CountryDto _self;
  final $Res Function(_CountryDto) _then;

/// Create a copy of CountryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? names = null,Object? codes = null,Object? capitals = null,Object? flag = null,Object? region = null,Object? subregion = null,Object? area = freezed,Object? borders = null,Object? callingCodes = null,Object? cars = freezed,Object? classification = freezed,Object? continents = null,Object? coordinates = freezed,Object? currencies = null,Object? date = freezed,Object? demonyms = null,Object? descriptions = freezed,Object? governmentType = freezed,Object? landlocked = null,Object? languages = null,Object? links = freezed,Object? memberships = null,Object? population = null,Object? timezones = null,Object? tlds = null,}) {
  return _then(_CountryDto(
names: null == names ? _self.names : names // ignore: cast_nullable_to_non_nullable
as NamesDto,codes: null == codes ? _self.codes : codes // ignore: cast_nullable_to_non_nullable
as CodesDto,capitals: null == capitals ? _self._capitals : capitals // ignore: cast_nullable_to_non_nullable
as List<CapitalDto>,flag: null == flag ? _self.flag : flag // ignore: cast_nullable_to_non_nullable
as FlagDto,region: null == region ? _self.region : region // ignore: cast_nullable_to_non_nullable
as String,subregion: null == subregion ? _self.subregion : subregion // ignore: cast_nullable_to_non_nullable
as String,area: freezed == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as AreaDto?,borders: null == borders ? _self._borders : borders // ignore: cast_nullable_to_non_nullable
as List<String>,callingCodes: null == callingCodes ? _self._callingCodes : callingCodes // ignore: cast_nullable_to_non_nullable
as List<String>,cars: freezed == cars ? _self.cars : cars // ignore: cast_nullable_to_non_nullable
as CarsDto?,classification: freezed == classification ? _self.classification : classification // ignore: cast_nullable_to_non_nullable
as ClassificationDto?,continents: null == continents ? _self._continents : continents // ignore: cast_nullable_to_non_nullable
as List<String>,coordinates: freezed == coordinates ? _self.coordinates : coordinates // ignore: cast_nullable_to_non_nullable
as CoordinatesDto?,currencies: null == currencies ? _self._currencies : currencies // ignore: cast_nullable_to_non_nullable
as List<CurrencyDto>,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateInfoDto?,demonyms: null == demonyms ? _self._demonyms : demonyms // ignore: cast_nullable_to_non_nullable
as Map<String, DemonymDto>,descriptions: freezed == descriptions ? _self.descriptions : descriptions // ignore: cast_nullable_to_non_nullable
as DescriptionsDto?,governmentType: freezed == governmentType ? _self.governmentType : governmentType // ignore: cast_nullable_to_non_nullable
as String?,landlocked: null == landlocked ? _self.landlocked : landlocked // ignore: cast_nullable_to_non_nullable
as bool,languages: null == languages ? _self._languages : languages // ignore: cast_nullable_to_non_nullable
as List<LanguageDto>,links: freezed == links ? _self.links : links // ignore: cast_nullable_to_non_nullable
as LinksDto?,memberships: null == memberships ? _self._memberships : memberships // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,population: null == population ? _self.population : population // ignore: cast_nullable_to_non_nullable
as num,timezones: null == timezones ? _self._timezones : timezones // ignore: cast_nullable_to_non_nullable
as List<String>,tlds: null == tlds ? _self._tlds : tlds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of CountryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NamesDtoCopyWith<$Res> get names {
  
  return $NamesDtoCopyWith<$Res>(_self.names, (value) {
    return _then(_self.copyWith(names: value));
  });
}/// Create a copy of CountryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CodesDtoCopyWith<$Res> get codes {
  
  return $CodesDtoCopyWith<$Res>(_self.codes, (value) {
    return _then(_self.copyWith(codes: value));
  });
}/// Create a copy of CountryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FlagDtoCopyWith<$Res> get flag {
  
  return $FlagDtoCopyWith<$Res>(_self.flag, (value) {
    return _then(_self.copyWith(flag: value));
  });
}/// Create a copy of CountryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AreaDtoCopyWith<$Res>? get area {
    if (_self.area == null) {
    return null;
  }

  return $AreaDtoCopyWith<$Res>(_self.area!, (value) {
    return _then(_self.copyWith(area: value));
  });
}/// Create a copy of CountryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CarsDtoCopyWith<$Res>? get cars {
    if (_self.cars == null) {
    return null;
  }

  return $CarsDtoCopyWith<$Res>(_self.cars!, (value) {
    return _then(_self.copyWith(cars: value));
  });
}/// Create a copy of CountryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClassificationDtoCopyWith<$Res>? get classification {
    if (_self.classification == null) {
    return null;
  }

  return $ClassificationDtoCopyWith<$Res>(_self.classification!, (value) {
    return _then(_self.copyWith(classification: value));
  });
}/// Create a copy of CountryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoordinatesDtoCopyWith<$Res>? get coordinates {
    if (_self.coordinates == null) {
    return null;
  }

  return $CoordinatesDtoCopyWith<$Res>(_self.coordinates!, (value) {
    return _then(_self.copyWith(coordinates: value));
  });
}/// Create a copy of CountryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DateInfoDtoCopyWith<$Res>? get date {
    if (_self.date == null) {
    return null;
  }

  return $DateInfoDtoCopyWith<$Res>(_self.date!, (value) {
    return _then(_self.copyWith(date: value));
  });
}/// Create a copy of CountryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DescriptionsDtoCopyWith<$Res>? get descriptions {
    if (_self.descriptions == null) {
    return null;
  }

  return $DescriptionsDtoCopyWith<$Res>(_self.descriptions!, (value) {
    return _then(_self.copyWith(descriptions: value));
  });
}/// Create a copy of CountryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LinksDtoCopyWith<$Res>? get links {
    if (_self.links == null) {
    return null;
  }

  return $LinksDtoCopyWith<$Res>(_self.links!, (value) {
    return _then(_self.copyWith(links: value));
  });
}
}


/// @nodoc
mixin _$NamesDto {

 String get common; String get official; Map<String, NativeNameDto> get native; List<String> get alternates;
/// Create a copy of NamesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NamesDtoCopyWith<NamesDto> get copyWith => _$NamesDtoCopyWithImpl<NamesDto>(this as NamesDto, _$identity);

  /// Serializes this NamesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NamesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NamesDto&&(identical(other.common, _this.common) || other.common == _this.common)&&(identical(other.official, _this.official) || other.official == _this.official)&&const DeepCollectionEquality().equals(other.native, _this.native)&&const DeepCollectionEquality().equals(other.alternates, _this.alternates));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NamesDto;
  return Object.hash(runtimeType,_this.common,_this.official,const DeepCollectionEquality().hash(_this.native),const DeepCollectionEquality().hash(_this.alternates));
}

@override
String toString() {
  final _this = this as NamesDto;
  return 'NamesDto(common: ${_this.common}, official: ${_this.official}, native: ${_this.native}, alternates: ${_this.alternates})';
}


}

/// @nodoc
abstract mixin class $NamesDtoCopyWith<$Res>  {
  factory $NamesDtoCopyWith(NamesDto value, $Res Function(NamesDto) _then) = _$NamesDtoCopyWithImpl;
@useResult
$Res call({
 String common, String official, Map<String, NativeNameDto> native, List<String> alternates
});




}
/// @nodoc
class _$NamesDtoCopyWithImpl<$Res>
    implements $NamesDtoCopyWith<$Res> {
  _$NamesDtoCopyWithImpl(this._self, this._then);

  final NamesDto _self;
  final $Res Function(NamesDto) _then;

/// Create a copy of NamesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? common = null,Object? official = null,Object? native = null,Object? alternates = null,}) {
  return _then(NamesDto(
common: null == common ? _self.common : common // ignore: cast_nullable_to_non_nullable
as String,official: null == official ? _self.official : official // ignore: cast_nullable_to_non_nullable
as String,native: null == native ? _self.native : native // ignore: cast_nullable_to_non_nullable
as Map<String, NativeNameDto>,alternates: null == alternates ? _self.alternates : alternates // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [NamesDto].
extension NamesDtoPatterns on NamesDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NamesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NamesDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NamesDto value)  $default,){
final _that = this;
switch (_that) {
case _NamesDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NamesDto value)?  $default,){
final _that = this;
switch (_that) {
case _NamesDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String common,  String official,  Map<String, NativeNameDto> native,  List<String> alternates)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NamesDto() when $default != null:
return $default(_that.common,_that.official,_that.native,_that.alternates);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String common,  String official,  Map<String, NativeNameDto> native,  List<String> alternates)  $default,) {final _that = this;
switch (_that) {
case _NamesDto():
return $default(_that.common,_that.official,_that.native,_that.alternates);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String common,  String official,  Map<String, NativeNameDto> native,  List<String> alternates)?  $default,) {final _that = this;
switch (_that) {
case _NamesDto() when $default != null:
return $default(_that.common,_that.official,_that.native,_that.alternates);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NamesDto implements NamesDto {
  const _NamesDto({required this.common, this.official = '',  Map<String, NativeNameDto> native = const <String, NativeNameDto>{},  List<String> alternates = const <String>[]}): _native = native,_alternates = alternates;
  factory _NamesDto.fromJson(Map<String, dynamic> json) => _$NamesDtoFromJson(json);

@override final  String common;
@override@JsonKey() final  String official;
 final  Map<String, NativeNameDto> _native;
@override@JsonKey() Map<String, NativeNameDto> get native {
  if (_native is EqualUnmodifiableMapView) return _native;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_native);
}

 final  List<String> _alternates;
@override@JsonKey() List<String> get alternates {
  if (_alternates is EqualUnmodifiableListView) return _alternates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_alternates);
}


/// Create a copy of NamesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NamesDtoCopyWith<_NamesDto> get copyWith => __$NamesDtoCopyWithImpl<_NamesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NamesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NamesDto&&(identical(other.common, common) || other.common == common)&&(identical(other.official, official) || other.official == official)&&const DeepCollectionEquality().equals(other.native, _native)&&const DeepCollectionEquality().equals(other.alternates, _alternates));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,common,official,const DeepCollectionEquality().hash(_native),const DeepCollectionEquality().hash(_alternates));
}

@override
String toString() {
    return 'NamesDto(common: $common, official: $official, native: $native, alternates: $alternates)';
}


}

/// @nodoc
abstract mixin class _$NamesDtoCopyWith<$Res> implements $NamesDtoCopyWith<$Res> {
  factory _$NamesDtoCopyWith(_NamesDto value, $Res Function(_NamesDto) _then) = __$NamesDtoCopyWithImpl;
@override @useResult
$Res call({
 String common, String official, Map<String, NativeNameDto> native, List<String> alternates
});




}
/// @nodoc
class __$NamesDtoCopyWithImpl<$Res>
    implements _$NamesDtoCopyWith<$Res> {
  __$NamesDtoCopyWithImpl(this._self, this._then);

  final _NamesDto _self;
  final $Res Function(_NamesDto) _then;

/// Create a copy of NamesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? common = null,Object? official = null,Object? native = null,Object? alternates = null,}) {
  return _then(_NamesDto(
common: null == common ? _self.common : common // ignore: cast_nullable_to_non_nullable
as String,official: null == official ? _self.official : official // ignore: cast_nullable_to_non_nullable
as String,native: null == native ? _self._native : native // ignore: cast_nullable_to_non_nullable
as Map<String, NativeNameDto>,alternates: null == alternates ? _self._alternates : alternates // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$NativeNameDto {

 String get common; String get official;
/// Create a copy of NativeNameDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NativeNameDtoCopyWith<NativeNameDto> get copyWith => _$NativeNameDtoCopyWithImpl<NativeNameDto>(this as NativeNameDto, _$identity);

  /// Serializes this NativeNameDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NativeNameDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NativeNameDto&&(identical(other.common, _this.common) || other.common == _this.common)&&(identical(other.official, _this.official) || other.official == _this.official));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NativeNameDto;
  return Object.hash(runtimeType,_this.common,_this.official);
}

@override
String toString() {
  final _this = this as NativeNameDto;
  return 'NativeNameDto(common: ${_this.common}, official: ${_this.official})';
}


}

/// @nodoc
abstract mixin class $NativeNameDtoCopyWith<$Res>  {
  factory $NativeNameDtoCopyWith(NativeNameDto value, $Res Function(NativeNameDto) _then) = _$NativeNameDtoCopyWithImpl;
@useResult
$Res call({
 String common, String official
});




}
/// @nodoc
class _$NativeNameDtoCopyWithImpl<$Res>
    implements $NativeNameDtoCopyWith<$Res> {
  _$NativeNameDtoCopyWithImpl(this._self, this._then);

  final NativeNameDto _self;
  final $Res Function(NativeNameDto) _then;

/// Create a copy of NativeNameDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? common = null,Object? official = null,}) {
  return _then(NativeNameDto(
common: null == common ? _self.common : common // ignore: cast_nullable_to_non_nullable
as String,official: null == official ? _self.official : official // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NativeNameDto].
extension NativeNameDtoPatterns on NativeNameDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NativeNameDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NativeNameDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NativeNameDto value)  $default,){
final _that = this;
switch (_that) {
case _NativeNameDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NativeNameDto value)?  $default,){
final _that = this;
switch (_that) {
case _NativeNameDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String common,  String official)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NativeNameDto() when $default != null:
return $default(_that.common,_that.official);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String common,  String official)  $default,) {final _that = this;
switch (_that) {
case _NativeNameDto():
return $default(_that.common,_that.official);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String common,  String official)?  $default,) {final _that = this;
switch (_that) {
case _NativeNameDto() when $default != null:
return $default(_that.common,_that.official);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NativeNameDto implements NativeNameDto {
  const _NativeNameDto({this.common = '', this.official = ''});
  factory _NativeNameDto.fromJson(Map<String, dynamic> json) => _$NativeNameDtoFromJson(json);

@override@JsonKey() final  String common;
@override@JsonKey() final  String official;

/// Create a copy of NativeNameDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NativeNameDtoCopyWith<_NativeNameDto> get copyWith => __$NativeNameDtoCopyWithImpl<_NativeNameDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NativeNameDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NativeNameDto&&(identical(other.common, common) || other.common == common)&&(identical(other.official, official) || other.official == official));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,common,official);
}

@override
String toString() {
    return 'NativeNameDto(common: $common, official: $official)';
}


}

/// @nodoc
abstract mixin class _$NativeNameDtoCopyWith<$Res> implements $NativeNameDtoCopyWith<$Res> {
  factory _$NativeNameDtoCopyWith(_NativeNameDto value, $Res Function(_NativeNameDto) _then) = __$NativeNameDtoCopyWithImpl;
@override @useResult
$Res call({
 String common, String official
});




}
/// @nodoc
class __$NativeNameDtoCopyWithImpl<$Res>
    implements _$NativeNameDtoCopyWith<$Res> {
  __$NativeNameDtoCopyWithImpl(this._self, this._then);

  final _NativeNameDto _self;
  final $Res Function(_NativeNameDto) _then;

/// Create a copy of NativeNameDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? common = null,Object? official = null,}) {
  return _then(_NativeNameDto(
common: null == common ? _self.common : common // ignore: cast_nullable_to_non_nullable
as String,official: null == official ? _self.official : official // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CodesDto {

@JsonKey(name: 'alpha_2') String get alpha2;@JsonKey(name: 'alpha_3') String get alpha3; String get ccn3; String get cioc; String get fifa;
/// Create a copy of CodesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CodesDtoCopyWith<CodesDto> get copyWith => _$CodesDtoCopyWithImpl<CodesDto>(this as CodesDto, _$identity);

  /// Serializes this CodesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CodesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CodesDto&&(identical(other.alpha2, _this.alpha2) || other.alpha2 == _this.alpha2)&&(identical(other.alpha3, _this.alpha3) || other.alpha3 == _this.alpha3)&&(identical(other.ccn3, _this.ccn3) || other.ccn3 == _this.ccn3)&&(identical(other.cioc, _this.cioc) || other.cioc == _this.cioc)&&(identical(other.fifa, _this.fifa) || other.fifa == _this.fifa));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CodesDto;
  return Object.hash(runtimeType,_this.alpha2,_this.alpha3,_this.ccn3,_this.cioc,_this.fifa);
}

@override
String toString() {
  final _this = this as CodesDto;
  return 'CodesDto(alpha2: ${_this.alpha2}, alpha3: ${_this.alpha3}, ccn3: ${_this.ccn3}, cioc: ${_this.cioc}, fifa: ${_this.fifa})';
}


}

/// @nodoc
abstract mixin class $CodesDtoCopyWith<$Res>  {
  factory $CodesDtoCopyWith(CodesDto value, $Res Function(CodesDto) _then) = _$CodesDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'alpha_2') String alpha2,@JsonKey(name: 'alpha_3') String alpha3, String ccn3, String cioc, String fifa
});




}
/// @nodoc
class _$CodesDtoCopyWithImpl<$Res>
    implements $CodesDtoCopyWith<$Res> {
  _$CodesDtoCopyWithImpl(this._self, this._then);

  final CodesDto _self;
  final $Res Function(CodesDto) _then;

/// Create a copy of CodesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? alpha2 = null,Object? alpha3 = null,Object? ccn3 = null,Object? cioc = null,Object? fifa = null,}) {
  return _then(CodesDto(
alpha2: null == alpha2 ? _self.alpha2 : alpha2 // ignore: cast_nullable_to_non_nullable
as String,alpha3: null == alpha3 ? _self.alpha3 : alpha3 // ignore: cast_nullable_to_non_nullable
as String,ccn3: null == ccn3 ? _self.ccn3 : ccn3 // ignore: cast_nullable_to_non_nullable
as String,cioc: null == cioc ? _self.cioc : cioc // ignore: cast_nullable_to_non_nullable
as String,fifa: null == fifa ? _self.fifa : fifa // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CodesDto].
extension CodesDtoPatterns on CodesDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CodesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CodesDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CodesDto value)  $default,){
final _that = this;
switch (_that) {
case _CodesDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CodesDto value)?  $default,){
final _that = this;
switch (_that) {
case _CodesDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'alpha_2')  String alpha2, @JsonKey(name: 'alpha_3')  String alpha3,  String ccn3,  String cioc,  String fifa)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CodesDto() when $default != null:
return $default(_that.alpha2,_that.alpha3,_that.ccn3,_that.cioc,_that.fifa);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'alpha_2')  String alpha2, @JsonKey(name: 'alpha_3')  String alpha3,  String ccn3,  String cioc,  String fifa)  $default,) {final _that = this;
switch (_that) {
case _CodesDto():
return $default(_that.alpha2,_that.alpha3,_that.ccn3,_that.cioc,_that.fifa);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'alpha_2')  String alpha2, @JsonKey(name: 'alpha_3')  String alpha3,  String ccn3,  String cioc,  String fifa)?  $default,) {final _that = this;
switch (_that) {
case _CodesDto() when $default != null:
return $default(_that.alpha2,_that.alpha3,_that.ccn3,_that.cioc,_that.fifa);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CodesDto implements CodesDto {
  const _CodesDto({@JsonKey(name: 'alpha_2') required this.alpha2, @JsonKey(name: 'alpha_3') required this.alpha3, this.ccn3 = '', this.cioc = '', this.fifa = ''});
  factory _CodesDto.fromJson(Map<String, dynamic> json) => _$CodesDtoFromJson(json);

@override@JsonKey(name: 'alpha_2') final  String alpha2;
@override@JsonKey(name: 'alpha_3') final  String alpha3;
@override@JsonKey() final  String ccn3;
@override@JsonKey() final  String cioc;
@override@JsonKey() final  String fifa;

/// Create a copy of CodesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CodesDtoCopyWith<_CodesDto> get copyWith => __$CodesDtoCopyWithImpl<_CodesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CodesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CodesDto&&(identical(other.alpha2, alpha2) || other.alpha2 == alpha2)&&(identical(other.alpha3, alpha3) || other.alpha3 == alpha3)&&(identical(other.ccn3, ccn3) || other.ccn3 == ccn3)&&(identical(other.cioc, cioc) || other.cioc == cioc)&&(identical(other.fifa, fifa) || other.fifa == fifa));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,alpha2,alpha3,ccn3,cioc,fifa);
}

@override
String toString() {
    return 'CodesDto(alpha2: $alpha2, alpha3: $alpha3, ccn3: $ccn3, cioc: $cioc, fifa: $fifa)';
}


}

/// @nodoc
abstract mixin class _$CodesDtoCopyWith<$Res> implements $CodesDtoCopyWith<$Res> {
  factory _$CodesDtoCopyWith(_CodesDto value, $Res Function(_CodesDto) _then) = __$CodesDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'alpha_2') String alpha2,@JsonKey(name: 'alpha_3') String alpha3, String ccn3, String cioc, String fifa
});




}
/// @nodoc
class __$CodesDtoCopyWithImpl<$Res>
    implements _$CodesDtoCopyWith<$Res> {
  __$CodesDtoCopyWithImpl(this._self, this._then);

  final _CodesDto _self;
  final $Res Function(_CodesDto) _then;

/// Create a copy of CodesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? alpha2 = null,Object? alpha3 = null,Object? ccn3 = null,Object? cioc = null,Object? fifa = null,}) {
  return _then(_CodesDto(
alpha2: null == alpha2 ? _self.alpha2 : alpha2 // ignore: cast_nullable_to_non_nullable
as String,alpha3: null == alpha3 ? _self.alpha3 : alpha3 // ignore: cast_nullable_to_non_nullable
as String,ccn3: null == ccn3 ? _self.ccn3 : ccn3 // ignore: cast_nullable_to_non_nullable
as String,cioc: null == cioc ? _self.cioc : cioc // ignore: cast_nullable_to_non_nullable
as String,fifa: null == fifa ? _self.fifa : fifa // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CapitalDto {

 String get name; CoordinatesDto? get coordinates;
/// Create a copy of CapitalDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CapitalDtoCopyWith<CapitalDto> get copyWith => _$CapitalDtoCopyWithImpl<CapitalDto>(this as CapitalDto, _$identity);

  /// Serializes this CapitalDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CapitalDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CapitalDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.coordinates, _this.coordinates) || other.coordinates == _this.coordinates));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CapitalDto;
  return Object.hash(runtimeType,_this.name,_this.coordinates);
}

@override
String toString() {
  final _this = this as CapitalDto;
  return 'CapitalDto(name: ${_this.name}, coordinates: ${_this.coordinates})';
}


}

/// @nodoc
abstract mixin class $CapitalDtoCopyWith<$Res>  {
  factory $CapitalDtoCopyWith(CapitalDto value, $Res Function(CapitalDto) _then) = _$CapitalDtoCopyWithImpl;
@useResult
$Res call({
 String name, CoordinatesDto? coordinates
});


$CoordinatesDtoCopyWith<$Res>? get coordinates;

}
/// @nodoc
class _$CapitalDtoCopyWithImpl<$Res>
    implements $CapitalDtoCopyWith<$Res> {
  _$CapitalDtoCopyWithImpl(this._self, this._then);

  final CapitalDto _self;
  final $Res Function(CapitalDto) _then;

/// Create a copy of CapitalDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? coordinates = freezed,}) {
  return _then(CapitalDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,coordinates: freezed == coordinates ? _self.coordinates : coordinates // ignore: cast_nullable_to_non_nullable
as CoordinatesDto?,
  ));
}
/// Create a copy of CapitalDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoordinatesDtoCopyWith<$Res>? get coordinates {
    if (_self.coordinates == null) {
    return null;
  }

  return $CoordinatesDtoCopyWith<$Res>(_self.coordinates!, (value) {
    return _then(_self.copyWith(coordinates: value));
  });
}
}


/// Adds pattern-matching-related methods to [CapitalDto].
extension CapitalDtoPatterns on CapitalDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CapitalDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CapitalDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CapitalDto value)  $default,){
final _that = this;
switch (_that) {
case _CapitalDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CapitalDto value)?  $default,){
final _that = this;
switch (_that) {
case _CapitalDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  CoordinatesDto? coordinates)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CapitalDto() when $default != null:
return $default(_that.name,_that.coordinates);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  CoordinatesDto? coordinates)  $default,) {final _that = this;
switch (_that) {
case _CapitalDto():
return $default(_that.name,_that.coordinates);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  CoordinatesDto? coordinates)?  $default,) {final _that = this;
switch (_that) {
case _CapitalDto() when $default != null:
return $default(_that.name,_that.coordinates);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CapitalDto implements CapitalDto {
  const _CapitalDto({required this.name, this.coordinates});
  factory _CapitalDto.fromJson(Map<String, dynamic> json) => _$CapitalDtoFromJson(json);

@override final  String name;
@override final  CoordinatesDto? coordinates;

/// Create a copy of CapitalDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CapitalDtoCopyWith<_CapitalDto> get copyWith => __$CapitalDtoCopyWithImpl<_CapitalDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CapitalDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CapitalDto&&(identical(other.name, name) || other.name == name)&&(identical(other.coordinates, coordinates) || other.coordinates == coordinates));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,coordinates);
}

@override
String toString() {
    return 'CapitalDto(name: $name, coordinates: $coordinates)';
}


}

/// @nodoc
abstract mixin class _$CapitalDtoCopyWith<$Res> implements $CapitalDtoCopyWith<$Res> {
  factory _$CapitalDtoCopyWith(_CapitalDto value, $Res Function(_CapitalDto) _then) = __$CapitalDtoCopyWithImpl;
@override @useResult
$Res call({
 String name, CoordinatesDto? coordinates
});


@override $CoordinatesDtoCopyWith<$Res>? get coordinates;

}
/// @nodoc
class __$CapitalDtoCopyWithImpl<$Res>
    implements _$CapitalDtoCopyWith<$Res> {
  __$CapitalDtoCopyWithImpl(this._self, this._then);

  final _CapitalDto _self;
  final $Res Function(_CapitalDto) _then;

/// Create a copy of CapitalDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? coordinates = freezed,}) {
  return _then(_CapitalDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,coordinates: freezed == coordinates ? _self.coordinates : coordinates // ignore: cast_nullable_to_non_nullable
as CoordinatesDto?,
  ));
}

/// Create a copy of CapitalDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoordinatesDtoCopyWith<$Res>? get coordinates {
    if (_self.coordinates == null) {
    return null;
  }

  return $CoordinatesDtoCopyWith<$Res>(_self.coordinates!, (value) {
    return _then(_self.copyWith(coordinates: value));
  });
}
}


/// @nodoc
mixin _$CoordinatesDto {

 double get lat; double get lng;
/// Create a copy of CoordinatesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoordinatesDtoCopyWith<CoordinatesDto> get copyWith => _$CoordinatesDtoCopyWithImpl<CoordinatesDto>(this as CoordinatesDto, _$identity);

  /// Serializes this CoordinatesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CoordinatesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoordinatesDto&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lng, _this.lng) || other.lng == _this.lng));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CoordinatesDto;
  return Object.hash(runtimeType,_this.lat,_this.lng);
}

@override
String toString() {
  final _this = this as CoordinatesDto;
  return 'CoordinatesDto(lat: ${_this.lat}, lng: ${_this.lng})';
}


}

/// @nodoc
abstract mixin class $CoordinatesDtoCopyWith<$Res>  {
  factory $CoordinatesDtoCopyWith(CoordinatesDto value, $Res Function(CoordinatesDto) _then) = _$CoordinatesDtoCopyWithImpl;
@useResult
$Res call({
 double lat, double lng
});




}
/// @nodoc
class _$CoordinatesDtoCopyWithImpl<$Res>
    implements $CoordinatesDtoCopyWith<$Res> {
  _$CoordinatesDtoCopyWithImpl(this._self, this._then);

  final CoordinatesDto _self;
  final $Res Function(CoordinatesDto) _then;

/// Create a copy of CoordinatesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lat = null,Object? lng = null,}) {
  return _then(CoordinatesDto(
lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [CoordinatesDto].
extension CoordinatesDtoPatterns on CoordinatesDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoordinatesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoordinatesDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoordinatesDto value)  $default,){
final _that = this;
switch (_that) {
case _CoordinatesDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoordinatesDto value)?  $default,){
final _that = this;
switch (_that) {
case _CoordinatesDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double lat,  double lng)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoordinatesDto() when $default != null:
return $default(_that.lat,_that.lng);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double lat,  double lng)  $default,) {final _that = this;
switch (_that) {
case _CoordinatesDto():
return $default(_that.lat,_that.lng);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double lat,  double lng)?  $default,) {final _that = this;
switch (_that) {
case _CoordinatesDto() when $default != null:
return $default(_that.lat,_that.lng);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CoordinatesDto implements CoordinatesDto {
  const _CoordinatesDto({required this.lat, required this.lng});
  factory _CoordinatesDto.fromJson(Map<String, dynamic> json) => _$CoordinatesDtoFromJson(json);

@override final  double lat;
@override final  double lng;

/// Create a copy of CoordinatesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoordinatesDtoCopyWith<_CoordinatesDto> get copyWith => __$CoordinatesDtoCopyWithImpl<_CoordinatesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CoordinatesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoordinatesDto&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lat,lng);
}

@override
String toString() {
    return 'CoordinatesDto(lat: $lat, lng: $lng)';
}


}

/// @nodoc
abstract mixin class _$CoordinatesDtoCopyWith<$Res> implements $CoordinatesDtoCopyWith<$Res> {
  factory _$CoordinatesDtoCopyWith(_CoordinatesDto value, $Res Function(_CoordinatesDto) _then) = __$CoordinatesDtoCopyWithImpl;
@override @useResult
$Res call({
 double lat, double lng
});




}
/// @nodoc
class __$CoordinatesDtoCopyWithImpl<$Res>
    implements _$CoordinatesDtoCopyWith<$Res> {
  __$CoordinatesDtoCopyWithImpl(this._self, this._then);

  final _CoordinatesDto _self;
  final $Res Function(_CoordinatesDto) _then;

/// Create a copy of CoordinatesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lat = null,Object? lng = null,}) {
  return _then(_CoordinatesDto(
lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$FlagDto {

 String get emoji; String? get urlPng; String? get urlSvg; String get description; FlagColorsDto? get colors;
/// Create a copy of FlagDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlagDtoCopyWith<FlagDto> get copyWith => _$FlagDtoCopyWithImpl<FlagDto>(this as FlagDto, _$identity);

  /// Serializes this FlagDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FlagDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlagDto&&(identical(other.emoji, _this.emoji) || other.emoji == _this.emoji)&&(identical(other.urlPng, _this.urlPng) || other.urlPng == _this.urlPng)&&(identical(other.urlSvg, _this.urlSvg) || other.urlSvg == _this.urlSvg)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.colors, _this.colors) || other.colors == _this.colors));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FlagDto;
  return Object.hash(runtimeType,_this.emoji,_this.urlPng,_this.urlSvg,_this.description,_this.colors);
}

@override
String toString() {
  final _this = this as FlagDto;
  return 'FlagDto(emoji: ${_this.emoji}, urlPng: ${_this.urlPng}, urlSvg: ${_this.urlSvg}, description: ${_this.description}, colors: ${_this.colors})';
}


}

/// @nodoc
abstract mixin class $FlagDtoCopyWith<$Res>  {
  factory $FlagDtoCopyWith(FlagDto value, $Res Function(FlagDto) _then) = _$FlagDtoCopyWithImpl;
@useResult
$Res call({
 String emoji, String? urlPng, String? urlSvg, String description, FlagColorsDto? colors
});


$FlagColorsDtoCopyWith<$Res>? get colors;

}
/// @nodoc
class _$FlagDtoCopyWithImpl<$Res>
    implements $FlagDtoCopyWith<$Res> {
  _$FlagDtoCopyWithImpl(this._self, this._then);

  final FlagDto _self;
  final $Res Function(FlagDto) _then;

/// Create a copy of FlagDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? emoji = null,Object? urlPng = freezed,Object? urlSvg = freezed,Object? description = null,Object? colors = freezed,}) {
  return _then(FlagDto(
emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,urlPng: freezed == urlPng ? _self.urlPng : urlPng // ignore: cast_nullable_to_non_nullable
as String?,urlSvg: freezed == urlSvg ? _self.urlSvg : urlSvg // ignore: cast_nullable_to_non_nullable
as String?,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,colors: freezed == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as FlagColorsDto?,
  ));
}
/// Create a copy of FlagDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FlagColorsDtoCopyWith<$Res>? get colors {
    if (_self.colors == null) {
    return null;
  }

  return $FlagColorsDtoCopyWith<$Res>(_self.colors!, (value) {
    return _then(_self.copyWith(colors: value));
  });
}
}


/// Adds pattern-matching-related methods to [FlagDto].
extension FlagDtoPatterns on FlagDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlagDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlagDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlagDto value)  $default,){
final _that = this;
switch (_that) {
case _FlagDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlagDto value)?  $default,){
final _that = this;
switch (_that) {
case _FlagDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String emoji,  String? urlPng,  String? urlSvg,  String description,  FlagColorsDto? colors)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlagDto() when $default != null:
return $default(_that.emoji,_that.urlPng,_that.urlSvg,_that.description,_that.colors);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String emoji,  String? urlPng,  String? urlSvg,  String description,  FlagColorsDto? colors)  $default,) {final _that = this;
switch (_that) {
case _FlagDto():
return $default(_that.emoji,_that.urlPng,_that.urlSvg,_that.description,_that.colors);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String emoji,  String? urlPng,  String? urlSvg,  String description,  FlagColorsDto? colors)?  $default,) {final _that = this;
switch (_that) {
case _FlagDto() when $default != null:
return $default(_that.emoji,_that.urlPng,_that.urlSvg,_that.description,_that.colors);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FlagDto implements FlagDto {
  const _FlagDto({this.emoji = '', this.urlPng, this.urlSvg, this.description = '', this.colors});
  factory _FlagDto.fromJson(Map<String, dynamic> json) => _$FlagDtoFromJson(json);

@override@JsonKey() final  String emoji;
@override final  String? urlPng;
@override final  String? urlSvg;
@override@JsonKey() final  String description;
@override final  FlagColorsDto? colors;

/// Create a copy of FlagDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlagDtoCopyWith<_FlagDto> get copyWith => __$FlagDtoCopyWithImpl<_FlagDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FlagDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlagDto&&(identical(other.emoji, emoji) || other.emoji == emoji)&&(identical(other.urlPng, urlPng) || other.urlPng == urlPng)&&(identical(other.urlSvg, urlSvg) || other.urlSvg == urlSvg)&&(identical(other.description, description) || other.description == description)&&(identical(other.colors, colors) || other.colors == colors));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,emoji,urlPng,urlSvg,description,colors);
}

@override
String toString() {
    return 'FlagDto(emoji: $emoji, urlPng: $urlPng, urlSvg: $urlSvg, description: $description, colors: $colors)';
}


}

/// @nodoc
abstract mixin class _$FlagDtoCopyWith<$Res> implements $FlagDtoCopyWith<$Res> {
  factory _$FlagDtoCopyWith(_FlagDto value, $Res Function(_FlagDto) _then) = __$FlagDtoCopyWithImpl;
@override @useResult
$Res call({
 String emoji, String? urlPng, String? urlSvg, String description, FlagColorsDto? colors
});


@override $FlagColorsDtoCopyWith<$Res>? get colors;

}
/// @nodoc
class __$FlagDtoCopyWithImpl<$Res>
    implements _$FlagDtoCopyWith<$Res> {
  __$FlagDtoCopyWithImpl(this._self, this._then);

  final _FlagDto _self;
  final $Res Function(_FlagDto) _then;

/// Create a copy of FlagDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? emoji = null,Object? urlPng = freezed,Object? urlSvg = freezed,Object? description = null,Object? colors = freezed,}) {
  return _then(_FlagDto(
emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,urlPng: freezed == urlPng ? _self.urlPng : urlPng // ignore: cast_nullable_to_non_nullable
as String?,urlSvg: freezed == urlSvg ? _self.urlSvg : urlSvg // ignore: cast_nullable_to_non_nullable
as String?,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,colors: freezed == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as FlagColorsDto?,
  ));
}

/// Create a copy of FlagDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FlagColorsDtoCopyWith<$Res>? get colors {
    if (_self.colors == null) {
    return null;
  }

  return $FlagColorsDtoCopyWith<$Res>(_self.colors!, (value) {
    return _then(_self.copyWith(colors: value));
  });
}
}


/// @nodoc
mixin _$FlagColorsDto {

 String? get dominant; String? get prominent; List<FlagSwatchDto> get palette;
/// Create a copy of FlagColorsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlagColorsDtoCopyWith<FlagColorsDto> get copyWith => _$FlagColorsDtoCopyWithImpl<FlagColorsDto>(this as FlagColorsDto, _$identity);

  /// Serializes this FlagColorsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FlagColorsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlagColorsDto&&(identical(other.dominant, _this.dominant) || other.dominant == _this.dominant)&&(identical(other.prominent, _this.prominent) || other.prominent == _this.prominent)&&const DeepCollectionEquality().equals(other.palette, _this.palette));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FlagColorsDto;
  return Object.hash(runtimeType,_this.dominant,_this.prominent,const DeepCollectionEquality().hash(_this.palette));
}

@override
String toString() {
  final _this = this as FlagColorsDto;
  return 'FlagColorsDto(dominant: ${_this.dominant}, prominent: ${_this.prominent}, palette: ${_this.palette})';
}


}

/// @nodoc
abstract mixin class $FlagColorsDtoCopyWith<$Res>  {
  factory $FlagColorsDtoCopyWith(FlagColorsDto value, $Res Function(FlagColorsDto) _then) = _$FlagColorsDtoCopyWithImpl;
@useResult
$Res call({
 String? dominant, String? prominent, List<FlagSwatchDto> palette
});




}
/// @nodoc
class _$FlagColorsDtoCopyWithImpl<$Res>
    implements $FlagColorsDtoCopyWith<$Res> {
  _$FlagColorsDtoCopyWithImpl(this._self, this._then);

  final FlagColorsDto _self;
  final $Res Function(FlagColorsDto) _then;

/// Create a copy of FlagColorsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dominant = freezed,Object? prominent = freezed,Object? palette = null,}) {
  return _then(FlagColorsDto(
dominant: freezed == dominant ? _self.dominant : dominant // ignore: cast_nullable_to_non_nullable
as String?,prominent: freezed == prominent ? _self.prominent : prominent // ignore: cast_nullable_to_non_nullable
as String?,palette: null == palette ? _self.palette : palette // ignore: cast_nullable_to_non_nullable
as List<FlagSwatchDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [FlagColorsDto].
extension FlagColorsDtoPatterns on FlagColorsDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlagColorsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlagColorsDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlagColorsDto value)  $default,){
final _that = this;
switch (_that) {
case _FlagColorsDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlagColorsDto value)?  $default,){
final _that = this;
switch (_that) {
case _FlagColorsDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? dominant,  String? prominent,  List<FlagSwatchDto> palette)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlagColorsDto() when $default != null:
return $default(_that.dominant,_that.prominent,_that.palette);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? dominant,  String? prominent,  List<FlagSwatchDto> palette)  $default,) {final _that = this;
switch (_that) {
case _FlagColorsDto():
return $default(_that.dominant,_that.prominent,_that.palette);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? dominant,  String? prominent,  List<FlagSwatchDto> palette)?  $default,) {final _that = this;
switch (_that) {
case _FlagColorsDto() when $default != null:
return $default(_that.dominant,_that.prominent,_that.palette);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FlagColorsDto implements FlagColorsDto {
  const _FlagColorsDto({this.dominant, this.prominent,  List<FlagSwatchDto> palette = const <FlagSwatchDto>[]}): _palette = palette;
  factory _FlagColorsDto.fromJson(Map<String, dynamic> json) => _$FlagColorsDtoFromJson(json);

@override final  String? dominant;
@override final  String? prominent;
 final  List<FlagSwatchDto> _palette;
@override@JsonKey() List<FlagSwatchDto> get palette {
  if (_palette is EqualUnmodifiableListView) return _palette;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_palette);
}


/// Create a copy of FlagColorsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlagColorsDtoCopyWith<_FlagColorsDto> get copyWith => __$FlagColorsDtoCopyWithImpl<_FlagColorsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FlagColorsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlagColorsDto&&(identical(other.dominant, dominant) || other.dominant == dominant)&&(identical(other.prominent, prominent) || other.prominent == prominent)&&const DeepCollectionEquality().equals(other.palette, _palette));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dominant,prominent,const DeepCollectionEquality().hash(_palette));
}

@override
String toString() {
    return 'FlagColorsDto(dominant: $dominant, prominent: $prominent, palette: $palette)';
}


}

/// @nodoc
abstract mixin class _$FlagColorsDtoCopyWith<$Res> implements $FlagColorsDtoCopyWith<$Res> {
  factory _$FlagColorsDtoCopyWith(_FlagColorsDto value, $Res Function(_FlagColorsDto) _then) = __$FlagColorsDtoCopyWithImpl;
@override @useResult
$Res call({
 String? dominant, String? prominent, List<FlagSwatchDto> palette
});




}
/// @nodoc
class __$FlagColorsDtoCopyWithImpl<$Res>
    implements _$FlagColorsDtoCopyWith<$Res> {
  __$FlagColorsDtoCopyWithImpl(this._self, this._then);

  final _FlagColorsDto _self;
  final $Res Function(_FlagColorsDto) _then;

/// Create a copy of FlagColorsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dominant = freezed,Object? prominent = freezed,Object? palette = null,}) {
  return _then(_FlagColorsDto(
dominant: freezed == dominant ? _self.dominant : dominant // ignore: cast_nullable_to_non_nullable
as String?,prominent: freezed == prominent ? _self.prominent : prominent // ignore: cast_nullable_to_non_nullable
as String?,palette: null == palette ? _self._palette : palette // ignore: cast_nullable_to_non_nullable
as List<FlagSwatchDto>,
  ));
}


}


/// @nodoc
mixin _$FlagSwatchDto {

 String get hex; num get proportion;
/// Create a copy of FlagSwatchDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlagSwatchDtoCopyWith<FlagSwatchDto> get copyWith => _$FlagSwatchDtoCopyWithImpl<FlagSwatchDto>(this as FlagSwatchDto, _$identity);

  /// Serializes this FlagSwatchDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FlagSwatchDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlagSwatchDto&&(identical(other.hex, _this.hex) || other.hex == _this.hex)&&(identical(other.proportion, _this.proportion) || other.proportion == _this.proportion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FlagSwatchDto;
  return Object.hash(runtimeType,_this.hex,_this.proportion);
}

@override
String toString() {
  final _this = this as FlagSwatchDto;
  return 'FlagSwatchDto(hex: ${_this.hex}, proportion: ${_this.proportion})';
}


}

/// @nodoc
abstract mixin class $FlagSwatchDtoCopyWith<$Res>  {
  factory $FlagSwatchDtoCopyWith(FlagSwatchDto value, $Res Function(FlagSwatchDto) _then) = _$FlagSwatchDtoCopyWithImpl;
@useResult
$Res call({
 String hex, num proportion
});




}
/// @nodoc
class _$FlagSwatchDtoCopyWithImpl<$Res>
    implements $FlagSwatchDtoCopyWith<$Res> {
  _$FlagSwatchDtoCopyWithImpl(this._self, this._then);

  final FlagSwatchDto _self;
  final $Res Function(FlagSwatchDto) _then;

/// Create a copy of FlagSwatchDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hex = null,Object? proportion = null,}) {
  return _then(FlagSwatchDto(
hex: null == hex ? _self.hex : hex // ignore: cast_nullable_to_non_nullable
as String,proportion: null == proportion ? _self.proportion : proportion // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [FlagSwatchDto].
extension FlagSwatchDtoPatterns on FlagSwatchDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlagSwatchDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlagSwatchDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlagSwatchDto value)  $default,){
final _that = this;
switch (_that) {
case _FlagSwatchDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlagSwatchDto value)?  $default,){
final _that = this;
switch (_that) {
case _FlagSwatchDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String hex,  num proportion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlagSwatchDto() when $default != null:
return $default(_that.hex,_that.proportion);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String hex,  num proportion)  $default,) {final _that = this;
switch (_that) {
case _FlagSwatchDto():
return $default(_that.hex,_that.proportion);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String hex,  num proportion)?  $default,) {final _that = this;
switch (_that) {
case _FlagSwatchDto() when $default != null:
return $default(_that.hex,_that.proportion);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FlagSwatchDto implements FlagSwatchDto {
  const _FlagSwatchDto({required this.hex, this.proportion = 0});
  factory _FlagSwatchDto.fromJson(Map<String, dynamic> json) => _$FlagSwatchDtoFromJson(json);

@override final  String hex;
@override@JsonKey() final  num proportion;

/// Create a copy of FlagSwatchDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlagSwatchDtoCopyWith<_FlagSwatchDto> get copyWith => __$FlagSwatchDtoCopyWithImpl<_FlagSwatchDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FlagSwatchDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlagSwatchDto&&(identical(other.hex, hex) || other.hex == hex)&&(identical(other.proportion, proportion) || other.proportion == proportion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,hex,proportion);
}

@override
String toString() {
    return 'FlagSwatchDto(hex: $hex, proportion: $proportion)';
}


}

/// @nodoc
abstract mixin class _$FlagSwatchDtoCopyWith<$Res> implements $FlagSwatchDtoCopyWith<$Res> {
  factory _$FlagSwatchDtoCopyWith(_FlagSwatchDto value, $Res Function(_FlagSwatchDto) _then) = __$FlagSwatchDtoCopyWithImpl;
@override @useResult
$Res call({
 String hex, num proportion
});




}
/// @nodoc
class __$FlagSwatchDtoCopyWithImpl<$Res>
    implements _$FlagSwatchDtoCopyWith<$Res> {
  __$FlagSwatchDtoCopyWithImpl(this._self, this._then);

  final _FlagSwatchDto _self;
  final $Res Function(_FlagSwatchDto) _then;

/// Create a copy of FlagSwatchDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hex = null,Object? proportion = null,}) {
  return _then(_FlagSwatchDto(
hex: null == hex ? _self.hex : hex // ignore: cast_nullable_to_non_nullable
as String,proportion: null == proportion ? _self.proportion : proportion // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}


/// @nodoc
mixin _$AreaDto {

 num get kilometers; num get miles;
/// Create a copy of AreaDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AreaDtoCopyWith<AreaDto> get copyWith => _$AreaDtoCopyWithImpl<AreaDto>(this as AreaDto, _$identity);

  /// Serializes this AreaDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AreaDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AreaDto&&(identical(other.kilometers, _this.kilometers) || other.kilometers == _this.kilometers)&&(identical(other.miles, _this.miles) || other.miles == _this.miles));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AreaDto;
  return Object.hash(runtimeType,_this.kilometers,_this.miles);
}

@override
String toString() {
  final _this = this as AreaDto;
  return 'AreaDto(kilometers: ${_this.kilometers}, miles: ${_this.miles})';
}


}

/// @nodoc
abstract mixin class $AreaDtoCopyWith<$Res>  {
  factory $AreaDtoCopyWith(AreaDto value, $Res Function(AreaDto) _then) = _$AreaDtoCopyWithImpl;
@useResult
$Res call({
 num kilometers, num miles
});




}
/// @nodoc
class _$AreaDtoCopyWithImpl<$Res>
    implements $AreaDtoCopyWith<$Res> {
  _$AreaDtoCopyWithImpl(this._self, this._then);

  final AreaDto _self;
  final $Res Function(AreaDto) _then;

/// Create a copy of AreaDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kilometers = null,Object? miles = null,}) {
  return _then(AreaDto(
kilometers: null == kilometers ? _self.kilometers : kilometers // ignore: cast_nullable_to_non_nullable
as num,miles: null == miles ? _self.miles : miles // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [AreaDto].
extension AreaDtoPatterns on AreaDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AreaDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AreaDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AreaDto value)  $default,){
final _that = this;
switch (_that) {
case _AreaDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AreaDto value)?  $default,){
final _that = this;
switch (_that) {
case _AreaDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( num kilometers,  num miles)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AreaDto() when $default != null:
return $default(_that.kilometers,_that.miles);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( num kilometers,  num miles)  $default,) {final _that = this;
switch (_that) {
case _AreaDto():
return $default(_that.kilometers,_that.miles);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( num kilometers,  num miles)?  $default,) {final _that = this;
switch (_that) {
case _AreaDto() when $default != null:
return $default(_that.kilometers,_that.miles);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AreaDto implements AreaDto {
  const _AreaDto({this.kilometers = 0, this.miles = 0});
  factory _AreaDto.fromJson(Map<String, dynamic> json) => _$AreaDtoFromJson(json);

@override@JsonKey() final  num kilometers;
@override@JsonKey() final  num miles;

/// Create a copy of AreaDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AreaDtoCopyWith<_AreaDto> get copyWith => __$AreaDtoCopyWithImpl<_AreaDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AreaDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AreaDto&&(identical(other.kilometers, kilometers) || other.kilometers == kilometers)&&(identical(other.miles, miles) || other.miles == miles));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kilometers,miles);
}

@override
String toString() {
    return 'AreaDto(kilometers: $kilometers, miles: $miles)';
}


}

/// @nodoc
abstract mixin class _$AreaDtoCopyWith<$Res> implements $AreaDtoCopyWith<$Res> {
  factory _$AreaDtoCopyWith(_AreaDto value, $Res Function(_AreaDto) _then) = __$AreaDtoCopyWithImpl;
@override @useResult
$Res call({
 num kilometers, num miles
});




}
/// @nodoc
class __$AreaDtoCopyWithImpl<$Res>
    implements _$AreaDtoCopyWith<$Res> {
  __$AreaDtoCopyWithImpl(this._self, this._then);

  final _AreaDto _self;
  final $Res Function(_AreaDto) _then;

/// Create a copy of AreaDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kilometers = null,Object? miles = null,}) {
  return _then(_AreaDto(
kilometers: null == kilometers ? _self.kilometers : kilometers // ignore: cast_nullable_to_non_nullable
as num,miles: null == miles ? _self.miles : miles // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}


/// @nodoc
mixin _$CarsDto {

 String get drivingSide; List<String> get signs;
/// Create a copy of CarsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CarsDtoCopyWith<CarsDto> get copyWith => _$CarsDtoCopyWithImpl<CarsDto>(this as CarsDto, _$identity);

  /// Serializes this CarsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CarsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CarsDto&&(identical(other.drivingSide, _this.drivingSide) || other.drivingSide == _this.drivingSide)&&const DeepCollectionEquality().equals(other.signs, _this.signs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CarsDto;
  return Object.hash(runtimeType,_this.drivingSide,const DeepCollectionEquality().hash(_this.signs));
}

@override
String toString() {
  final _this = this as CarsDto;
  return 'CarsDto(drivingSide: ${_this.drivingSide}, signs: ${_this.signs})';
}


}

/// @nodoc
abstract mixin class $CarsDtoCopyWith<$Res>  {
  factory $CarsDtoCopyWith(CarsDto value, $Res Function(CarsDto) _then) = _$CarsDtoCopyWithImpl;
@useResult
$Res call({
 String drivingSide, List<String> signs
});




}
/// @nodoc
class _$CarsDtoCopyWithImpl<$Res>
    implements $CarsDtoCopyWith<$Res> {
  _$CarsDtoCopyWithImpl(this._self, this._then);

  final CarsDto _self;
  final $Res Function(CarsDto) _then;

/// Create a copy of CarsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? drivingSide = null,Object? signs = null,}) {
  return _then(CarsDto(
drivingSide: null == drivingSide ? _self.drivingSide : drivingSide // ignore: cast_nullable_to_non_nullable
as String,signs: null == signs ? _self.signs : signs // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [CarsDto].
extension CarsDtoPatterns on CarsDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CarsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CarsDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CarsDto value)  $default,){
final _that = this;
switch (_that) {
case _CarsDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CarsDto value)?  $default,){
final _that = this;
switch (_that) {
case _CarsDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String drivingSide,  List<String> signs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CarsDto() when $default != null:
return $default(_that.drivingSide,_that.signs);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String drivingSide,  List<String> signs)  $default,) {final _that = this;
switch (_that) {
case _CarsDto():
return $default(_that.drivingSide,_that.signs);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String drivingSide,  List<String> signs)?  $default,) {final _that = this;
switch (_that) {
case _CarsDto() when $default != null:
return $default(_that.drivingSide,_that.signs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CarsDto implements CarsDto {
  const _CarsDto({this.drivingSide = '',  List<String> signs = const <String>[]}): _signs = signs;
  factory _CarsDto.fromJson(Map<String, dynamic> json) => _$CarsDtoFromJson(json);

@override@JsonKey() final  String drivingSide;
 final  List<String> _signs;
@override@JsonKey() List<String> get signs {
  if (_signs is EqualUnmodifiableListView) return _signs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_signs);
}


/// Create a copy of CarsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CarsDtoCopyWith<_CarsDto> get copyWith => __$CarsDtoCopyWithImpl<_CarsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CarsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CarsDto&&(identical(other.drivingSide, drivingSide) || other.drivingSide == drivingSide)&&const DeepCollectionEquality().equals(other.signs, _signs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,drivingSide,const DeepCollectionEquality().hash(_signs));
}

@override
String toString() {
    return 'CarsDto(drivingSide: $drivingSide, signs: $signs)';
}


}

/// @nodoc
abstract mixin class _$CarsDtoCopyWith<$Res> implements $CarsDtoCopyWith<$Res> {
  factory _$CarsDtoCopyWith(_CarsDto value, $Res Function(_CarsDto) _then) = __$CarsDtoCopyWithImpl;
@override @useResult
$Res call({
 String drivingSide, List<String> signs
});




}
/// @nodoc
class __$CarsDtoCopyWithImpl<$Res>
    implements _$CarsDtoCopyWith<$Res> {
  __$CarsDtoCopyWithImpl(this._self, this._then);

  final _CarsDto _self;
  final $Res Function(_CarsDto) _then;

/// Create a copy of CarsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? drivingSide = null,Object? signs = null,}) {
  return _then(_CarsDto(
drivingSide: null == drivingSide ? _self.drivingSide : drivingSide // ignore: cast_nullable_to_non_nullable
as String,signs: null == signs ? _self._signs : signs // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$ClassificationDto {

 bool get sovereign; bool get unMember; String get isoStatus;
/// Create a copy of ClassificationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClassificationDtoCopyWith<ClassificationDto> get copyWith => _$ClassificationDtoCopyWithImpl<ClassificationDto>(this as ClassificationDto, _$identity);

  /// Serializes this ClassificationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ClassificationDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClassificationDto&&(identical(other.sovereign, _this.sovereign) || other.sovereign == _this.sovereign)&&(identical(other.unMember, _this.unMember) || other.unMember == _this.unMember)&&(identical(other.isoStatus, _this.isoStatus) || other.isoStatus == _this.isoStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ClassificationDto;
  return Object.hash(runtimeType,_this.sovereign,_this.unMember,_this.isoStatus);
}

@override
String toString() {
  final _this = this as ClassificationDto;
  return 'ClassificationDto(sovereign: ${_this.sovereign}, unMember: ${_this.unMember}, isoStatus: ${_this.isoStatus})';
}


}

/// @nodoc
abstract mixin class $ClassificationDtoCopyWith<$Res>  {
  factory $ClassificationDtoCopyWith(ClassificationDto value, $Res Function(ClassificationDto) _then) = _$ClassificationDtoCopyWithImpl;
@useResult
$Res call({
 bool sovereign, bool unMember, String isoStatus
});




}
/// @nodoc
class _$ClassificationDtoCopyWithImpl<$Res>
    implements $ClassificationDtoCopyWith<$Res> {
  _$ClassificationDtoCopyWithImpl(this._self, this._then);

  final ClassificationDto _self;
  final $Res Function(ClassificationDto) _then;

/// Create a copy of ClassificationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sovereign = null,Object? unMember = null,Object? isoStatus = null,}) {
  return _then(ClassificationDto(
sovereign: null == sovereign ? _self.sovereign : sovereign // ignore: cast_nullable_to_non_nullable
as bool,unMember: null == unMember ? _self.unMember : unMember // ignore: cast_nullable_to_non_nullable
as bool,isoStatus: null == isoStatus ? _self.isoStatus : isoStatus // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ClassificationDto].
extension ClassificationDtoPatterns on ClassificationDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClassificationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClassificationDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClassificationDto value)  $default,){
final _that = this;
switch (_that) {
case _ClassificationDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClassificationDto value)?  $default,){
final _that = this;
switch (_that) {
case _ClassificationDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool sovereign,  bool unMember,  String isoStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClassificationDto() when $default != null:
return $default(_that.sovereign,_that.unMember,_that.isoStatus);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool sovereign,  bool unMember,  String isoStatus)  $default,) {final _that = this;
switch (_that) {
case _ClassificationDto():
return $default(_that.sovereign,_that.unMember,_that.isoStatus);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool sovereign,  bool unMember,  String isoStatus)?  $default,) {final _that = this;
switch (_that) {
case _ClassificationDto() when $default != null:
return $default(_that.sovereign,_that.unMember,_that.isoStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClassificationDto implements ClassificationDto {
  const _ClassificationDto({this.sovereign = false, this.unMember = false, this.isoStatus = ''});
  factory _ClassificationDto.fromJson(Map<String, dynamic> json) => _$ClassificationDtoFromJson(json);

@override@JsonKey() final  bool sovereign;
@override@JsonKey() final  bool unMember;
@override@JsonKey() final  String isoStatus;

/// Create a copy of ClassificationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClassificationDtoCopyWith<_ClassificationDto> get copyWith => __$ClassificationDtoCopyWithImpl<_ClassificationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClassificationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClassificationDto&&(identical(other.sovereign, sovereign) || other.sovereign == sovereign)&&(identical(other.unMember, unMember) || other.unMember == unMember)&&(identical(other.isoStatus, isoStatus) || other.isoStatus == isoStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sovereign,unMember,isoStatus);
}

@override
String toString() {
    return 'ClassificationDto(sovereign: $sovereign, unMember: $unMember, isoStatus: $isoStatus)';
}


}

/// @nodoc
abstract mixin class _$ClassificationDtoCopyWith<$Res> implements $ClassificationDtoCopyWith<$Res> {
  factory _$ClassificationDtoCopyWith(_ClassificationDto value, $Res Function(_ClassificationDto) _then) = __$ClassificationDtoCopyWithImpl;
@override @useResult
$Res call({
 bool sovereign, bool unMember, String isoStatus
});




}
/// @nodoc
class __$ClassificationDtoCopyWithImpl<$Res>
    implements _$ClassificationDtoCopyWith<$Res> {
  __$ClassificationDtoCopyWithImpl(this._self, this._then);

  final _ClassificationDto _self;
  final $Res Function(_ClassificationDto) _then;

/// Create a copy of ClassificationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sovereign = null,Object? unMember = null,Object? isoStatus = null,}) {
  return _then(_ClassificationDto(
sovereign: null == sovereign ? _self.sovereign : sovereign // ignore: cast_nullable_to_non_nullable
as bool,unMember: null == unMember ? _self.unMember : unMember // ignore: cast_nullable_to_non_nullable
as bool,isoStatus: null == isoStatus ? _self.isoStatus : isoStatus // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CurrencyDto {

 String get code; String get name; String get symbol;
/// Create a copy of CurrencyDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CurrencyDtoCopyWith<CurrencyDto> get copyWith => _$CurrencyDtoCopyWithImpl<CurrencyDto>(this as CurrencyDto, _$identity);

  /// Serializes this CurrencyDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CurrencyDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CurrencyDto&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.symbol, _this.symbol) || other.symbol == _this.symbol));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CurrencyDto;
  return Object.hash(runtimeType,_this.code,_this.name,_this.symbol);
}

@override
String toString() {
  final _this = this as CurrencyDto;
  return 'CurrencyDto(code: ${_this.code}, name: ${_this.name}, symbol: ${_this.symbol})';
}


}

/// @nodoc
abstract mixin class $CurrencyDtoCopyWith<$Res>  {
  factory $CurrencyDtoCopyWith(CurrencyDto value, $Res Function(CurrencyDto) _then) = _$CurrencyDtoCopyWithImpl;
@useResult
$Res call({
 String code, String name, String symbol
});




}
/// @nodoc
class _$CurrencyDtoCopyWithImpl<$Res>
    implements $CurrencyDtoCopyWith<$Res> {
  _$CurrencyDtoCopyWithImpl(this._self, this._then);

  final CurrencyDto _self;
  final $Res Function(CurrencyDto) _then;

/// Create a copy of CurrencyDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? name = null,Object? symbol = null,}) {
  return _then(CurrencyDto(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CurrencyDto].
extension CurrencyDtoPatterns on CurrencyDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CurrencyDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CurrencyDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CurrencyDto value)  $default,){
final _that = this;
switch (_that) {
case _CurrencyDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CurrencyDto value)?  $default,){
final _that = this;
switch (_that) {
case _CurrencyDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  String name,  String symbol)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CurrencyDto() when $default != null:
return $default(_that.code,_that.name,_that.symbol);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  String name,  String symbol)  $default,) {final _that = this;
switch (_that) {
case _CurrencyDto():
return $default(_that.code,_that.name,_that.symbol);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  String name,  String symbol)?  $default,) {final _that = this;
switch (_that) {
case _CurrencyDto() when $default != null:
return $default(_that.code,_that.name,_that.symbol);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CurrencyDto implements CurrencyDto {
  const _CurrencyDto({required this.code, this.name = '', this.symbol = ''});
  factory _CurrencyDto.fromJson(Map<String, dynamic> json) => _$CurrencyDtoFromJson(json);

@override final  String code;
@override@JsonKey() final  String name;
@override@JsonKey() final  String symbol;

/// Create a copy of CurrencyDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CurrencyDtoCopyWith<_CurrencyDto> get copyWith => __$CurrencyDtoCopyWithImpl<_CurrencyDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CurrencyDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CurrencyDto&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.symbol, symbol) || other.symbol == symbol));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,name,symbol);
}

@override
String toString() {
    return 'CurrencyDto(code: $code, name: $name, symbol: $symbol)';
}


}

/// @nodoc
abstract mixin class _$CurrencyDtoCopyWith<$Res> implements $CurrencyDtoCopyWith<$Res> {
  factory _$CurrencyDtoCopyWith(_CurrencyDto value, $Res Function(_CurrencyDto) _then) = __$CurrencyDtoCopyWithImpl;
@override @useResult
$Res call({
 String code, String name, String symbol
});




}
/// @nodoc
class __$CurrencyDtoCopyWithImpl<$Res>
    implements _$CurrencyDtoCopyWith<$Res> {
  __$CurrencyDtoCopyWithImpl(this._self, this._then);

  final _CurrencyDto _self;
  final $Res Function(_CurrencyDto) _then;

/// Create a copy of CurrencyDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? name = null,Object? symbol = null,}) {
  return _then(_CurrencyDto(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$DateInfoDto {

 String get startOfWeek;
/// Create a copy of DateInfoDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DateInfoDtoCopyWith<DateInfoDto> get copyWith => _$DateInfoDtoCopyWithImpl<DateInfoDto>(this as DateInfoDto, _$identity);

  /// Serializes this DateInfoDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DateInfoDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DateInfoDto&&(identical(other.startOfWeek, _this.startOfWeek) || other.startOfWeek == _this.startOfWeek));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DateInfoDto;
  return Object.hash(runtimeType,_this.startOfWeek);
}

@override
String toString() {
  final _this = this as DateInfoDto;
  return 'DateInfoDto(startOfWeek: ${_this.startOfWeek})';
}


}

/// @nodoc
abstract mixin class $DateInfoDtoCopyWith<$Res>  {
  factory $DateInfoDtoCopyWith(DateInfoDto value, $Res Function(DateInfoDto) _then) = _$DateInfoDtoCopyWithImpl;
@useResult
$Res call({
 String startOfWeek
});




}
/// @nodoc
class _$DateInfoDtoCopyWithImpl<$Res>
    implements $DateInfoDtoCopyWith<$Res> {
  _$DateInfoDtoCopyWithImpl(this._self, this._then);

  final DateInfoDto _self;
  final $Res Function(DateInfoDto) _then;

/// Create a copy of DateInfoDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? startOfWeek = null,}) {
  return _then(DateInfoDto(
startOfWeek: null == startOfWeek ? _self.startOfWeek : startOfWeek // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DateInfoDto].
extension DateInfoDtoPatterns on DateInfoDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DateInfoDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DateInfoDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DateInfoDto value)  $default,){
final _that = this;
switch (_that) {
case _DateInfoDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DateInfoDto value)?  $default,){
final _that = this;
switch (_that) {
case _DateInfoDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String startOfWeek)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DateInfoDto() when $default != null:
return $default(_that.startOfWeek);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String startOfWeek)  $default,) {final _that = this;
switch (_that) {
case _DateInfoDto():
return $default(_that.startOfWeek);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String startOfWeek)?  $default,) {final _that = this;
switch (_that) {
case _DateInfoDto() when $default != null:
return $default(_that.startOfWeek);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DateInfoDto implements DateInfoDto {
  const _DateInfoDto({this.startOfWeek = ''});
  factory _DateInfoDto.fromJson(Map<String, dynamic> json) => _$DateInfoDtoFromJson(json);

@override@JsonKey() final  String startOfWeek;

/// Create a copy of DateInfoDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DateInfoDtoCopyWith<_DateInfoDto> get copyWith => __$DateInfoDtoCopyWithImpl<_DateInfoDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DateInfoDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DateInfoDto&&(identical(other.startOfWeek, startOfWeek) || other.startOfWeek == startOfWeek));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,startOfWeek);
}

@override
String toString() {
    return 'DateInfoDto(startOfWeek: $startOfWeek)';
}


}

/// @nodoc
abstract mixin class _$DateInfoDtoCopyWith<$Res> implements $DateInfoDtoCopyWith<$Res> {
  factory _$DateInfoDtoCopyWith(_DateInfoDto value, $Res Function(_DateInfoDto) _then) = __$DateInfoDtoCopyWithImpl;
@override @useResult
$Res call({
 String startOfWeek
});




}
/// @nodoc
class __$DateInfoDtoCopyWithImpl<$Res>
    implements _$DateInfoDtoCopyWith<$Res> {
  __$DateInfoDtoCopyWithImpl(this._self, this._then);

  final _DateInfoDto _self;
  final $Res Function(_DateInfoDto) _then;

/// Create a copy of DateInfoDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? startOfWeek = null,}) {
  return _then(_DateInfoDto(
startOfWeek: null == startOfWeek ? _self.startOfWeek : startOfWeek // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$DemonymDto {

 String? get f; String? get m;
/// Create a copy of DemonymDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DemonymDtoCopyWith<DemonymDto> get copyWith => _$DemonymDtoCopyWithImpl<DemonymDto>(this as DemonymDto, _$identity);

  /// Serializes this DemonymDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DemonymDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DemonymDto&&(identical(other.f, _this.f) || other.f == _this.f)&&(identical(other.m, _this.m) || other.m == _this.m));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DemonymDto;
  return Object.hash(runtimeType,_this.f,_this.m);
}

@override
String toString() {
  final _this = this as DemonymDto;
  return 'DemonymDto(f: ${_this.f}, m: ${_this.m})';
}


}

/// @nodoc
abstract mixin class $DemonymDtoCopyWith<$Res>  {
  factory $DemonymDtoCopyWith(DemonymDto value, $Res Function(DemonymDto) _then) = _$DemonymDtoCopyWithImpl;
@useResult
$Res call({
 String? f, String? m
});




}
/// @nodoc
class _$DemonymDtoCopyWithImpl<$Res>
    implements $DemonymDtoCopyWith<$Res> {
  _$DemonymDtoCopyWithImpl(this._self, this._then);

  final DemonymDto _self;
  final $Res Function(DemonymDto) _then;

/// Create a copy of DemonymDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? f = freezed,Object? m = freezed,}) {
  return _then(DemonymDto(
f: freezed == f ? _self.f : f // ignore: cast_nullable_to_non_nullable
as String?,m: freezed == m ? _self.m : m // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DemonymDto].
extension DemonymDtoPatterns on DemonymDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DemonymDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DemonymDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DemonymDto value)  $default,){
final _that = this;
switch (_that) {
case _DemonymDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DemonymDto value)?  $default,){
final _that = this;
switch (_that) {
case _DemonymDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? f,  String? m)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DemonymDto() when $default != null:
return $default(_that.f,_that.m);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? f,  String? m)  $default,) {final _that = this;
switch (_that) {
case _DemonymDto():
return $default(_that.f,_that.m);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? f,  String? m)?  $default,) {final _that = this;
switch (_that) {
case _DemonymDto() when $default != null:
return $default(_that.f,_that.m);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DemonymDto implements DemonymDto {
  const _DemonymDto({this.f, this.m});
  factory _DemonymDto.fromJson(Map<String, dynamic> json) => _$DemonymDtoFromJson(json);

@override final  String? f;
@override final  String? m;

/// Create a copy of DemonymDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DemonymDtoCopyWith<_DemonymDto> get copyWith => __$DemonymDtoCopyWithImpl<_DemonymDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DemonymDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DemonymDto&&(identical(other.f, f) || other.f == f)&&(identical(other.m, m) || other.m == m));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,f,m);
}

@override
String toString() {
    return 'DemonymDto(f: $f, m: $m)';
}


}

/// @nodoc
abstract mixin class _$DemonymDtoCopyWith<$Res> implements $DemonymDtoCopyWith<$Res> {
  factory _$DemonymDtoCopyWith(_DemonymDto value, $Res Function(_DemonymDto) _then) = __$DemonymDtoCopyWithImpl;
@override @useResult
$Res call({
 String? f, String? m
});




}
/// @nodoc
class __$DemonymDtoCopyWithImpl<$Res>
    implements _$DemonymDtoCopyWith<$Res> {
  __$DemonymDtoCopyWithImpl(this._self, this._then);

  final _DemonymDto _self;
  final $Res Function(_DemonymDto) _then;

/// Create a copy of DemonymDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? f = freezed,Object? m = freezed,}) {
  return _then(_DemonymDto(
f: freezed == f ? _self.f : f // ignore: cast_nullable_to_non_nullable
as String?,m: freezed == m ? _self.m : m // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DescriptionsDto {

 String? get short; String? get long;
/// Create a copy of DescriptionsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DescriptionsDtoCopyWith<DescriptionsDto> get copyWith => _$DescriptionsDtoCopyWithImpl<DescriptionsDto>(this as DescriptionsDto, _$identity);

  /// Serializes this DescriptionsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DescriptionsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DescriptionsDto&&(identical(other.short, _this.short) || other.short == _this.short)&&(identical(other.long, _this.long) || other.long == _this.long));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DescriptionsDto;
  return Object.hash(runtimeType,_this.short,_this.long);
}

@override
String toString() {
  final _this = this as DescriptionsDto;
  return 'DescriptionsDto(short: ${_this.short}, long: ${_this.long})';
}


}

/// @nodoc
abstract mixin class $DescriptionsDtoCopyWith<$Res>  {
  factory $DescriptionsDtoCopyWith(DescriptionsDto value, $Res Function(DescriptionsDto) _then) = _$DescriptionsDtoCopyWithImpl;
@useResult
$Res call({
 String? short, String? long
});




}
/// @nodoc
class _$DescriptionsDtoCopyWithImpl<$Res>
    implements $DescriptionsDtoCopyWith<$Res> {
  _$DescriptionsDtoCopyWithImpl(this._self, this._then);

  final DescriptionsDto _self;
  final $Res Function(DescriptionsDto) _then;

/// Create a copy of DescriptionsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? short = freezed,Object? long = freezed,}) {
  return _then(DescriptionsDto(
short: freezed == short ? _self.short : short // ignore: cast_nullable_to_non_nullable
as String?,long: freezed == long ? _self.long : long // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DescriptionsDto].
extension DescriptionsDtoPatterns on DescriptionsDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DescriptionsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DescriptionsDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DescriptionsDto value)  $default,){
final _that = this;
switch (_that) {
case _DescriptionsDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DescriptionsDto value)?  $default,){
final _that = this;
switch (_that) {
case _DescriptionsDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? short,  String? long)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DescriptionsDto() when $default != null:
return $default(_that.short,_that.long);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? short,  String? long)  $default,) {final _that = this;
switch (_that) {
case _DescriptionsDto():
return $default(_that.short,_that.long);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? short,  String? long)?  $default,) {final _that = this;
switch (_that) {
case _DescriptionsDto() when $default != null:
return $default(_that.short,_that.long);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DescriptionsDto implements DescriptionsDto {
  const _DescriptionsDto({this.short, this.long});
  factory _DescriptionsDto.fromJson(Map<String, dynamic> json) => _$DescriptionsDtoFromJson(json);

@override final  String? short;
@override final  String? long;

/// Create a copy of DescriptionsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DescriptionsDtoCopyWith<_DescriptionsDto> get copyWith => __$DescriptionsDtoCopyWithImpl<_DescriptionsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DescriptionsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DescriptionsDto&&(identical(other.short, short) || other.short == short)&&(identical(other.long, long) || other.long == long));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,short,long);
}

@override
String toString() {
    return 'DescriptionsDto(short: $short, long: $long)';
}


}

/// @nodoc
abstract mixin class _$DescriptionsDtoCopyWith<$Res> implements $DescriptionsDtoCopyWith<$Res> {
  factory _$DescriptionsDtoCopyWith(_DescriptionsDto value, $Res Function(_DescriptionsDto) _then) = __$DescriptionsDtoCopyWithImpl;
@override @useResult
$Res call({
 String? short, String? long
});




}
/// @nodoc
class __$DescriptionsDtoCopyWithImpl<$Res>
    implements _$DescriptionsDtoCopyWith<$Res> {
  __$DescriptionsDtoCopyWithImpl(this._self, this._then);

  final _DescriptionsDto _self;
  final $Res Function(_DescriptionsDto) _then;

/// Create a copy of DescriptionsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? short = freezed,Object? long = freezed,}) {
  return _then(_DescriptionsDto(
short: freezed == short ? _self.short : short // ignore: cast_nullable_to_non_nullable
as String?,long: freezed == long ? _self.long : long // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$LanguageDto {

 String get name;@JsonKey(name: 'iso639_3') String? get iso6393;@JsonKey(name: 'iso639_1') String? get iso6391;
/// Create a copy of LanguageDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LanguageDtoCopyWith<LanguageDto> get copyWith => _$LanguageDtoCopyWithImpl<LanguageDto>(this as LanguageDto, _$identity);

  /// Serializes this LanguageDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LanguageDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LanguageDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.iso6393, _this.iso6393) || other.iso6393 == _this.iso6393)&&(identical(other.iso6391, _this.iso6391) || other.iso6391 == _this.iso6391));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LanguageDto;
  return Object.hash(runtimeType,_this.name,_this.iso6393,_this.iso6391);
}

@override
String toString() {
  final _this = this as LanguageDto;
  return 'LanguageDto(name: ${_this.name}, iso6393: ${_this.iso6393}, iso6391: ${_this.iso6391})';
}


}

/// @nodoc
abstract mixin class $LanguageDtoCopyWith<$Res>  {
  factory $LanguageDtoCopyWith(LanguageDto value, $Res Function(LanguageDto) _then) = _$LanguageDtoCopyWithImpl;
@useResult
$Res call({
 String name,@JsonKey(name: 'iso639_3') String? iso6393,@JsonKey(name: 'iso639_1') String? iso6391
});




}
/// @nodoc
class _$LanguageDtoCopyWithImpl<$Res>
    implements $LanguageDtoCopyWith<$Res> {
  _$LanguageDtoCopyWithImpl(this._self, this._then);

  final LanguageDto _self;
  final $Res Function(LanguageDto) _then;

/// Create a copy of LanguageDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? iso6393 = freezed,Object? iso6391 = freezed,}) {
  return _then(LanguageDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,iso6393: freezed == iso6393 ? _self.iso6393 : iso6393 // ignore: cast_nullable_to_non_nullable
as String?,iso6391: freezed == iso6391 ? _self.iso6391 : iso6391 // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LanguageDto].
extension LanguageDtoPatterns on LanguageDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LanguageDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LanguageDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LanguageDto value)  $default,){
final _that = this;
switch (_that) {
case _LanguageDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LanguageDto value)?  $default,){
final _that = this;
switch (_that) {
case _LanguageDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'iso639_3')  String? iso6393, @JsonKey(name: 'iso639_1')  String? iso6391)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LanguageDto() when $default != null:
return $default(_that.name,_that.iso6393,_that.iso6391);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'iso639_3')  String? iso6393, @JsonKey(name: 'iso639_1')  String? iso6391)  $default,) {final _that = this;
switch (_that) {
case _LanguageDto():
return $default(_that.name,_that.iso6393,_that.iso6391);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @JsonKey(name: 'iso639_3')  String? iso6393, @JsonKey(name: 'iso639_1')  String? iso6391)?  $default,) {final _that = this;
switch (_that) {
case _LanguageDto() when $default != null:
return $default(_that.name,_that.iso6393,_that.iso6391);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LanguageDto implements LanguageDto {
  const _LanguageDto({required this.name, @JsonKey(name: 'iso639_3') this.iso6393, @JsonKey(name: 'iso639_1') this.iso6391});
  factory _LanguageDto.fromJson(Map<String, dynamic> json) => _$LanguageDtoFromJson(json);

@override final  String name;
@override@JsonKey(name: 'iso639_3') final  String? iso6393;
@override@JsonKey(name: 'iso639_1') final  String? iso6391;

/// Create a copy of LanguageDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LanguageDtoCopyWith<_LanguageDto> get copyWith => __$LanguageDtoCopyWithImpl<_LanguageDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LanguageDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LanguageDto&&(identical(other.name, name) || other.name == name)&&(identical(other.iso6393, iso6393) || other.iso6393 == iso6393)&&(identical(other.iso6391, iso6391) || other.iso6391 == iso6391));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,iso6393,iso6391);
}

@override
String toString() {
    return 'LanguageDto(name: $name, iso6393: $iso6393, iso6391: $iso6391)';
}


}

/// @nodoc
abstract mixin class _$LanguageDtoCopyWith<$Res> implements $LanguageDtoCopyWith<$Res> {
  factory _$LanguageDtoCopyWith(_LanguageDto value, $Res Function(_LanguageDto) _then) = __$LanguageDtoCopyWithImpl;
@override @useResult
$Res call({
 String name,@JsonKey(name: 'iso639_3') String? iso6393,@JsonKey(name: 'iso639_1') String? iso6391
});




}
/// @nodoc
class __$LanguageDtoCopyWithImpl<$Res>
    implements _$LanguageDtoCopyWith<$Res> {
  __$LanguageDtoCopyWithImpl(this._self, this._then);

  final _LanguageDto _self;
  final $Res Function(_LanguageDto) _then;

/// Create a copy of LanguageDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? iso6393 = freezed,Object? iso6391 = freezed,}) {
  return _then(_LanguageDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,iso6393: freezed == iso6393 ? _self.iso6393 : iso6393 // ignore: cast_nullable_to_non_nullable
as String?,iso6391: freezed == iso6391 ? _self.iso6391 : iso6391 // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$LinksDto {

 String? get googleMaps; String? get openStreetMaps; String? get wikipedia; String? get official;
/// Create a copy of LinksDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LinksDtoCopyWith<LinksDto> get copyWith => _$LinksDtoCopyWithImpl<LinksDto>(this as LinksDto, _$identity);

  /// Serializes this LinksDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LinksDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LinksDto&&(identical(other.googleMaps, _this.googleMaps) || other.googleMaps == _this.googleMaps)&&(identical(other.openStreetMaps, _this.openStreetMaps) || other.openStreetMaps == _this.openStreetMaps)&&(identical(other.wikipedia, _this.wikipedia) || other.wikipedia == _this.wikipedia)&&(identical(other.official, _this.official) || other.official == _this.official));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LinksDto;
  return Object.hash(runtimeType,_this.googleMaps,_this.openStreetMaps,_this.wikipedia,_this.official);
}

@override
String toString() {
  final _this = this as LinksDto;
  return 'LinksDto(googleMaps: ${_this.googleMaps}, openStreetMaps: ${_this.openStreetMaps}, wikipedia: ${_this.wikipedia}, official: ${_this.official})';
}


}

/// @nodoc
abstract mixin class $LinksDtoCopyWith<$Res>  {
  factory $LinksDtoCopyWith(LinksDto value, $Res Function(LinksDto) _then) = _$LinksDtoCopyWithImpl;
@useResult
$Res call({
 String? googleMaps, String? openStreetMaps, String? wikipedia, String? official
});




}
/// @nodoc
class _$LinksDtoCopyWithImpl<$Res>
    implements $LinksDtoCopyWith<$Res> {
  _$LinksDtoCopyWithImpl(this._self, this._then);

  final LinksDto _self;
  final $Res Function(LinksDto) _then;

/// Create a copy of LinksDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? googleMaps = freezed,Object? openStreetMaps = freezed,Object? wikipedia = freezed,Object? official = freezed,}) {
  return _then(LinksDto(
googleMaps: freezed == googleMaps ? _self.googleMaps : googleMaps // ignore: cast_nullable_to_non_nullable
as String?,openStreetMaps: freezed == openStreetMaps ? _self.openStreetMaps : openStreetMaps // ignore: cast_nullable_to_non_nullable
as String?,wikipedia: freezed == wikipedia ? _self.wikipedia : wikipedia // ignore: cast_nullable_to_non_nullable
as String?,official: freezed == official ? _self.official : official // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LinksDto].
extension LinksDtoPatterns on LinksDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LinksDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LinksDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LinksDto value)  $default,){
final _that = this;
switch (_that) {
case _LinksDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LinksDto value)?  $default,){
final _that = this;
switch (_that) {
case _LinksDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? googleMaps,  String? openStreetMaps,  String? wikipedia,  String? official)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LinksDto() when $default != null:
return $default(_that.googleMaps,_that.openStreetMaps,_that.wikipedia,_that.official);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? googleMaps,  String? openStreetMaps,  String? wikipedia,  String? official)  $default,) {final _that = this;
switch (_that) {
case _LinksDto():
return $default(_that.googleMaps,_that.openStreetMaps,_that.wikipedia,_that.official);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? googleMaps,  String? openStreetMaps,  String? wikipedia,  String? official)?  $default,) {final _that = this;
switch (_that) {
case _LinksDto() when $default != null:
return $default(_that.googleMaps,_that.openStreetMaps,_that.wikipedia,_that.official);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LinksDto implements LinksDto {
  const _LinksDto({this.googleMaps, this.openStreetMaps, this.wikipedia, this.official});
  factory _LinksDto.fromJson(Map<String, dynamic> json) => _$LinksDtoFromJson(json);

@override final  String? googleMaps;
@override final  String? openStreetMaps;
@override final  String? wikipedia;
@override final  String? official;

/// Create a copy of LinksDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LinksDtoCopyWith<_LinksDto> get copyWith => __$LinksDtoCopyWithImpl<_LinksDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LinksDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LinksDto&&(identical(other.googleMaps, googleMaps) || other.googleMaps == googleMaps)&&(identical(other.openStreetMaps, openStreetMaps) || other.openStreetMaps == openStreetMaps)&&(identical(other.wikipedia, wikipedia) || other.wikipedia == wikipedia)&&(identical(other.official, official) || other.official == official));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,googleMaps,openStreetMaps,wikipedia,official);
}

@override
String toString() {
    return 'LinksDto(googleMaps: $googleMaps, openStreetMaps: $openStreetMaps, wikipedia: $wikipedia, official: $official)';
}


}

/// @nodoc
abstract mixin class _$LinksDtoCopyWith<$Res> implements $LinksDtoCopyWith<$Res> {
  factory _$LinksDtoCopyWith(_LinksDto value, $Res Function(_LinksDto) _then) = __$LinksDtoCopyWithImpl;
@override @useResult
$Res call({
 String? googleMaps, String? openStreetMaps, String? wikipedia, String? official
});




}
/// @nodoc
class __$LinksDtoCopyWithImpl<$Res>
    implements _$LinksDtoCopyWith<$Res> {
  __$LinksDtoCopyWithImpl(this._self, this._then);

  final _LinksDto _self;
  final $Res Function(_LinksDto) _then;

/// Create a copy of LinksDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? googleMaps = freezed,Object? openStreetMaps = freezed,Object? wikipedia = freezed,Object? official = freezed,}) {
  return _then(_LinksDto(
googleMaps: freezed == googleMaps ? _self.googleMaps : googleMaps // ignore: cast_nullable_to_non_nullable
as String?,openStreetMaps: freezed == openStreetMaps ? _self.openStreetMaps : openStreetMaps // ignore: cast_nullable_to_non_nullable
as String?,wikipedia: freezed == wikipedia ? _self.wikipedia : wikipedia // ignore: cast_nullable_to_non_nullable
as String?,official: freezed == official ? _self.official : official // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
