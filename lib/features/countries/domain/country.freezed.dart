// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'country.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Country {

/// ISO 3166-1 alpha-3, the app-wide identifier (routes, favorites…).
 String get code; String get alpha2; String get name; String get officialName; List<String> get nativeNames; List<String> get alternateNames; String get flagEmoji; String get flagDescription; FlagPalette? get flagPalette; String get region; String get subregion; List<String> get continents; List<Capital> get capitals; int get population; double get areaKm2; GeoPoint? get center; List<String> get borders; List<Language> get languages; List<Currency> get currencies; List<String> get callingCodes; List<String> get tlds; List<String> get timezones; String? get demonym; String get drivingSide; String get startOfWeek; bool get landlocked; bool get sovereign; bool get unMember; Set<Membership> get memberships; CountryLinks get links; String? get shortDescription; String? get longDescription; String? get governmentType;
/// Create a copy of Country
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CountryCopyWith<Country> get copyWith => _$CountryCopyWithImpl<Country>(this as Country, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Country;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Country&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.alpha2, _this.alpha2) || other.alpha2 == _this.alpha2)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.officialName, _this.officialName) || other.officialName == _this.officialName)&&const DeepCollectionEquality().equals(other.nativeNames, _this.nativeNames)&&const DeepCollectionEquality().equals(other.alternateNames, _this.alternateNames)&&(identical(other.flagEmoji, _this.flagEmoji) || other.flagEmoji == _this.flagEmoji)&&(identical(other.flagDescription, _this.flagDescription) || other.flagDescription == _this.flagDescription)&&(identical(other.flagPalette, _this.flagPalette) || other.flagPalette == _this.flagPalette)&&(identical(other.region, _this.region) || other.region == _this.region)&&(identical(other.subregion, _this.subregion) || other.subregion == _this.subregion)&&const DeepCollectionEquality().equals(other.continents, _this.continents)&&const DeepCollectionEquality().equals(other.capitals, _this.capitals)&&(identical(other.population, _this.population) || other.population == _this.population)&&(identical(other.areaKm2, _this.areaKm2) || other.areaKm2 == _this.areaKm2)&&(identical(other.center, _this.center) || other.center == _this.center)&&const DeepCollectionEquality().equals(other.borders, _this.borders)&&const DeepCollectionEquality().equals(other.languages, _this.languages)&&const DeepCollectionEquality().equals(other.currencies, _this.currencies)&&const DeepCollectionEquality().equals(other.callingCodes, _this.callingCodes)&&const DeepCollectionEquality().equals(other.tlds, _this.tlds)&&const DeepCollectionEquality().equals(other.timezones, _this.timezones)&&(identical(other.demonym, _this.demonym) || other.demonym == _this.demonym)&&(identical(other.drivingSide, _this.drivingSide) || other.drivingSide == _this.drivingSide)&&(identical(other.startOfWeek, _this.startOfWeek) || other.startOfWeek == _this.startOfWeek)&&(identical(other.landlocked, _this.landlocked) || other.landlocked == _this.landlocked)&&(identical(other.sovereign, _this.sovereign) || other.sovereign == _this.sovereign)&&(identical(other.unMember, _this.unMember) || other.unMember == _this.unMember)&&const DeepCollectionEquality().equals(other.memberships, _this.memberships)&&(identical(other.links, _this.links) || other.links == _this.links)&&(identical(other.shortDescription, _this.shortDescription) || other.shortDescription == _this.shortDescription)&&(identical(other.longDescription, _this.longDescription) || other.longDescription == _this.longDescription)&&(identical(other.governmentType, _this.governmentType) || other.governmentType == _this.governmentType));
}


@override
int get hashCode {
  final _this = this as Country;
  return Object.hashAll([runtimeType,_this.code,_this.alpha2,_this.name,_this.officialName,const DeepCollectionEquality().hash(_this.nativeNames),const DeepCollectionEquality().hash(_this.alternateNames),_this.flagEmoji,_this.flagDescription,_this.flagPalette,_this.region,_this.subregion,const DeepCollectionEquality().hash(_this.continents),const DeepCollectionEquality().hash(_this.capitals),_this.population,_this.areaKm2,_this.center,const DeepCollectionEquality().hash(_this.borders),const DeepCollectionEquality().hash(_this.languages),const DeepCollectionEquality().hash(_this.currencies),const DeepCollectionEquality().hash(_this.callingCodes),const DeepCollectionEquality().hash(_this.tlds),const DeepCollectionEquality().hash(_this.timezones),_this.demonym,_this.drivingSide,_this.startOfWeek,_this.landlocked,_this.sovereign,_this.unMember,const DeepCollectionEquality().hash(_this.memberships),_this.links,_this.shortDescription,_this.longDescription,_this.governmentType]);
}

@override
String toString() {
  final _this = this as Country;
  return 'Country(code: ${_this.code}, alpha2: ${_this.alpha2}, name: ${_this.name}, officialName: ${_this.officialName}, nativeNames: ${_this.nativeNames}, alternateNames: ${_this.alternateNames}, flagEmoji: ${_this.flagEmoji}, flagDescription: ${_this.flagDescription}, flagPalette: ${_this.flagPalette}, region: ${_this.region}, subregion: ${_this.subregion}, continents: ${_this.continents}, capitals: ${_this.capitals}, population: ${_this.population}, areaKm2: ${_this.areaKm2}, center: ${_this.center}, borders: ${_this.borders}, languages: ${_this.languages}, currencies: ${_this.currencies}, callingCodes: ${_this.callingCodes}, tlds: ${_this.tlds}, timezones: ${_this.timezones}, demonym: ${_this.demonym}, drivingSide: ${_this.drivingSide}, startOfWeek: ${_this.startOfWeek}, landlocked: ${_this.landlocked}, sovereign: ${_this.sovereign}, unMember: ${_this.unMember}, memberships: ${_this.memberships}, links: ${_this.links}, shortDescription: ${_this.shortDescription}, longDescription: ${_this.longDescription}, governmentType: ${_this.governmentType})';
}


}

/// @nodoc
abstract mixin class $CountryCopyWith<$Res>  {
  factory $CountryCopyWith(Country value, $Res Function(Country) _then) = _$CountryCopyWithImpl;
@useResult
$Res call({
 String code, String alpha2, String name, String officialName, List<String> nativeNames, List<String> alternateNames, String flagEmoji, String flagDescription, FlagPalette? flagPalette, String region, String subregion, List<String> continents, List<Capital> capitals, int population, double areaKm2, GeoPoint? center, List<String> borders, List<Language> languages, List<Currency> currencies, List<String> callingCodes, List<String> tlds, List<String> timezones, String? demonym, String drivingSide, String startOfWeek, bool landlocked, bool sovereign, bool unMember, Set<Membership> memberships, CountryLinks links, String? shortDescription, String? longDescription, String? governmentType
});


$FlagPaletteCopyWith<$Res>? get flagPalette;$GeoPointCopyWith<$Res>? get center;$CountryLinksCopyWith<$Res> get links;

}
/// @nodoc
class _$CountryCopyWithImpl<$Res>
    implements $CountryCopyWith<$Res> {
  _$CountryCopyWithImpl(this._self, this._then);

  final Country _self;
  final $Res Function(Country) _then;

/// Create a copy of Country
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? alpha2 = null,Object? name = null,Object? officialName = null,Object? nativeNames = null,Object? alternateNames = null,Object? flagEmoji = null,Object? flagDescription = null,Object? flagPalette = freezed,Object? region = null,Object? subregion = null,Object? continents = null,Object? capitals = null,Object? population = null,Object? areaKm2 = null,Object? center = freezed,Object? borders = null,Object? languages = null,Object? currencies = null,Object? callingCodes = null,Object? tlds = null,Object? timezones = null,Object? demonym = freezed,Object? drivingSide = null,Object? startOfWeek = null,Object? landlocked = null,Object? sovereign = null,Object? unMember = null,Object? memberships = null,Object? links = null,Object? shortDescription = freezed,Object? longDescription = freezed,Object? governmentType = freezed,}) {
  return _then(Country(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,alpha2: null == alpha2 ? _self.alpha2 : alpha2 // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,officialName: null == officialName ? _self.officialName : officialName // ignore: cast_nullable_to_non_nullable
as String,nativeNames: null == nativeNames ? _self.nativeNames : nativeNames // ignore: cast_nullable_to_non_nullable
as List<String>,alternateNames: null == alternateNames ? _self.alternateNames : alternateNames // ignore: cast_nullable_to_non_nullable
as List<String>,flagEmoji: null == flagEmoji ? _self.flagEmoji : flagEmoji // ignore: cast_nullable_to_non_nullable
as String,flagDescription: null == flagDescription ? _self.flagDescription : flagDescription // ignore: cast_nullable_to_non_nullable
as String,flagPalette: freezed == flagPalette ? _self.flagPalette : flagPalette // ignore: cast_nullable_to_non_nullable
as FlagPalette?,region: null == region ? _self.region : region // ignore: cast_nullable_to_non_nullable
as String,subregion: null == subregion ? _self.subregion : subregion // ignore: cast_nullable_to_non_nullable
as String,continents: null == continents ? _self.continents : continents // ignore: cast_nullable_to_non_nullable
as List<String>,capitals: null == capitals ? _self.capitals : capitals // ignore: cast_nullable_to_non_nullable
as List<Capital>,population: null == population ? _self.population : population // ignore: cast_nullable_to_non_nullable
as int,areaKm2: null == areaKm2 ? _self.areaKm2 : areaKm2 // ignore: cast_nullable_to_non_nullable
as double,center: freezed == center ? _self.center : center // ignore: cast_nullable_to_non_nullable
as GeoPoint?,borders: null == borders ? _self.borders : borders // ignore: cast_nullable_to_non_nullable
as List<String>,languages: null == languages ? _self.languages : languages // ignore: cast_nullable_to_non_nullable
as List<Language>,currencies: null == currencies ? _self.currencies : currencies // ignore: cast_nullable_to_non_nullable
as List<Currency>,callingCodes: null == callingCodes ? _self.callingCodes : callingCodes // ignore: cast_nullable_to_non_nullable
as List<String>,tlds: null == tlds ? _self.tlds : tlds // ignore: cast_nullable_to_non_nullable
as List<String>,timezones: null == timezones ? _self.timezones : timezones // ignore: cast_nullable_to_non_nullable
as List<String>,demonym: freezed == demonym ? _self.demonym : demonym // ignore: cast_nullable_to_non_nullable
as String?,drivingSide: null == drivingSide ? _self.drivingSide : drivingSide // ignore: cast_nullable_to_non_nullable
as String,startOfWeek: null == startOfWeek ? _self.startOfWeek : startOfWeek // ignore: cast_nullable_to_non_nullable
as String,landlocked: null == landlocked ? _self.landlocked : landlocked // ignore: cast_nullable_to_non_nullable
as bool,sovereign: null == sovereign ? _self.sovereign : sovereign // ignore: cast_nullable_to_non_nullable
as bool,unMember: null == unMember ? _self.unMember : unMember // ignore: cast_nullable_to_non_nullable
as bool,memberships: null == memberships ? _self.memberships : memberships // ignore: cast_nullable_to_non_nullable
as Set<Membership>,links: null == links ? _self.links : links // ignore: cast_nullable_to_non_nullable
as CountryLinks,shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,longDescription: freezed == longDescription ? _self.longDescription : longDescription // ignore: cast_nullable_to_non_nullable
as String?,governmentType: freezed == governmentType ? _self.governmentType : governmentType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of Country
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FlagPaletteCopyWith<$Res>? get flagPalette {
    if (_self.flagPalette == null) {
    return null;
  }

  return $FlagPaletteCopyWith<$Res>(_self.flagPalette!, (value) {
    return _then(_self.copyWith(flagPalette: value));
  });
}/// Create a copy of Country
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GeoPointCopyWith<$Res>? get center {
    if (_self.center == null) {
    return null;
  }

  return $GeoPointCopyWith<$Res>(_self.center!, (value) {
    return _then(_self.copyWith(center: value));
  });
}/// Create a copy of Country
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CountryLinksCopyWith<$Res> get links {
  
  return $CountryLinksCopyWith<$Res>(_self.links, (value) {
    return _then(_self.copyWith(links: value));
  });
}
}


/// Adds pattern-matching-related methods to [Country].
extension CountryPatterns on Country {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Country value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Country() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Country value)  $default,){
final _that = this;
switch (_that) {
case _Country():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Country value)?  $default,){
final _that = this;
switch (_that) {
case _Country() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  String alpha2,  String name,  String officialName,  List<String> nativeNames,  List<String> alternateNames,  String flagEmoji,  String flagDescription,  FlagPalette? flagPalette,  String region,  String subregion,  List<String> continents,  List<Capital> capitals,  int population,  double areaKm2,  GeoPoint? center,  List<String> borders,  List<Language> languages,  List<Currency> currencies,  List<String> callingCodes,  List<String> tlds,  List<String> timezones,  String? demonym,  String drivingSide,  String startOfWeek,  bool landlocked,  bool sovereign,  bool unMember,  Set<Membership> memberships,  CountryLinks links,  String? shortDescription,  String? longDescription,  String? governmentType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Country() when $default != null:
return $default(_that.code,_that.alpha2,_that.name,_that.officialName,_that.nativeNames,_that.alternateNames,_that.flagEmoji,_that.flagDescription,_that.flagPalette,_that.region,_that.subregion,_that.continents,_that.capitals,_that.population,_that.areaKm2,_that.center,_that.borders,_that.languages,_that.currencies,_that.callingCodes,_that.tlds,_that.timezones,_that.demonym,_that.drivingSide,_that.startOfWeek,_that.landlocked,_that.sovereign,_that.unMember,_that.memberships,_that.links,_that.shortDescription,_that.longDescription,_that.governmentType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  String alpha2,  String name,  String officialName,  List<String> nativeNames,  List<String> alternateNames,  String flagEmoji,  String flagDescription,  FlagPalette? flagPalette,  String region,  String subregion,  List<String> continents,  List<Capital> capitals,  int population,  double areaKm2,  GeoPoint? center,  List<String> borders,  List<Language> languages,  List<Currency> currencies,  List<String> callingCodes,  List<String> tlds,  List<String> timezones,  String? demonym,  String drivingSide,  String startOfWeek,  bool landlocked,  bool sovereign,  bool unMember,  Set<Membership> memberships,  CountryLinks links,  String? shortDescription,  String? longDescription,  String? governmentType)  $default,) {final _that = this;
switch (_that) {
case _Country():
return $default(_that.code,_that.alpha2,_that.name,_that.officialName,_that.nativeNames,_that.alternateNames,_that.flagEmoji,_that.flagDescription,_that.flagPalette,_that.region,_that.subregion,_that.continents,_that.capitals,_that.population,_that.areaKm2,_that.center,_that.borders,_that.languages,_that.currencies,_that.callingCodes,_that.tlds,_that.timezones,_that.demonym,_that.drivingSide,_that.startOfWeek,_that.landlocked,_that.sovereign,_that.unMember,_that.memberships,_that.links,_that.shortDescription,_that.longDescription,_that.governmentType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  String alpha2,  String name,  String officialName,  List<String> nativeNames,  List<String> alternateNames,  String flagEmoji,  String flagDescription,  FlagPalette? flagPalette,  String region,  String subregion,  List<String> continents,  List<Capital> capitals,  int population,  double areaKm2,  GeoPoint? center,  List<String> borders,  List<Language> languages,  List<Currency> currencies,  List<String> callingCodes,  List<String> tlds,  List<String> timezones,  String? demonym,  String drivingSide,  String startOfWeek,  bool landlocked,  bool sovereign,  bool unMember,  Set<Membership> memberships,  CountryLinks links,  String? shortDescription,  String? longDescription,  String? governmentType)?  $default,) {final _that = this;
switch (_that) {
case _Country() when $default != null:
return $default(_that.code,_that.alpha2,_that.name,_that.officialName,_that.nativeNames,_that.alternateNames,_that.flagEmoji,_that.flagDescription,_that.flagPalette,_that.region,_that.subregion,_that.continents,_that.capitals,_that.population,_that.areaKm2,_that.center,_that.borders,_that.languages,_that.currencies,_that.callingCodes,_that.tlds,_that.timezones,_that.demonym,_that.drivingSide,_that.startOfWeek,_that.landlocked,_that.sovereign,_that.unMember,_that.memberships,_that.links,_that.shortDescription,_that.longDescription,_that.governmentType);case _:
  return null;

}
}

}

/// @nodoc


class _Country extends Country {
  const _Country({required this.code, required this.alpha2, required this.name, required this.officialName,  List<String> nativeNames = const <String>[],  List<String> alternateNames = const <String>[], this.flagEmoji = '', this.flagDescription = '', this.flagPalette, this.region = '', this.subregion = '',  List<String> continents = const <String>[],  List<Capital> capitals = const <Capital>[], this.population = 0, this.areaKm2 = 0, this.center,  List<String> borders = const <String>[],  List<Language> languages = const <Language>[],  List<Currency> currencies = const <Currency>[],  List<String> callingCodes = const <String>[],  List<String> tlds = const <String>[],  List<String> timezones = const <String>[], this.demonym, this.drivingSide = '', this.startOfWeek = '', this.landlocked = false, this.sovereign = false, this.unMember = false,  Set<Membership> memberships = const <Membership>{}, this.links = const CountryLinks(), this.shortDescription, this.longDescription, this.governmentType}): _nativeNames = nativeNames,_alternateNames = alternateNames,_continents = continents,_capitals = capitals,_borders = borders,_languages = languages,_currencies = currencies,_callingCodes = callingCodes,_tlds = tlds,_timezones = timezones,_memberships = memberships,super._();
  

/// ISO 3166-1 alpha-3, the app-wide identifier (routes, favorites…).
@override final  String code;
@override final  String alpha2;
@override final  String name;
@override final  String officialName;
 final  List<String> _nativeNames;
@override@JsonKey() List<String> get nativeNames {
  if (_nativeNames is EqualUnmodifiableListView) return _nativeNames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_nativeNames);
}

 final  List<String> _alternateNames;
@override@JsonKey() List<String> get alternateNames {
  if (_alternateNames is EqualUnmodifiableListView) return _alternateNames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_alternateNames);
}

@override@JsonKey() final  String flagEmoji;
@override@JsonKey() final  String flagDescription;
@override final  FlagPalette? flagPalette;
@override@JsonKey() final  String region;
@override@JsonKey() final  String subregion;
 final  List<String> _continents;
@override@JsonKey() List<String> get continents {
  if (_continents is EqualUnmodifiableListView) return _continents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_continents);
}

 final  List<Capital> _capitals;
@override@JsonKey() List<Capital> get capitals {
  if (_capitals is EqualUnmodifiableListView) return _capitals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_capitals);
}

@override@JsonKey() final  int population;
@override@JsonKey() final  double areaKm2;
@override final  GeoPoint? center;
 final  List<String> _borders;
@override@JsonKey() List<String> get borders {
  if (_borders is EqualUnmodifiableListView) return _borders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_borders);
}

 final  List<Language> _languages;
@override@JsonKey() List<Language> get languages {
  if (_languages is EqualUnmodifiableListView) return _languages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_languages);
}

 final  List<Currency> _currencies;
@override@JsonKey() List<Currency> get currencies {
  if (_currencies is EqualUnmodifiableListView) return _currencies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_currencies);
}

 final  List<String> _callingCodes;
@override@JsonKey() List<String> get callingCodes {
  if (_callingCodes is EqualUnmodifiableListView) return _callingCodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_callingCodes);
}

 final  List<String> _tlds;
@override@JsonKey() List<String> get tlds {
  if (_tlds is EqualUnmodifiableListView) return _tlds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tlds);
}

 final  List<String> _timezones;
@override@JsonKey() List<String> get timezones {
  if (_timezones is EqualUnmodifiableListView) return _timezones;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_timezones);
}

@override final  String? demonym;
@override@JsonKey() final  String drivingSide;
@override@JsonKey() final  String startOfWeek;
@override@JsonKey() final  bool landlocked;
@override@JsonKey() final  bool sovereign;
@override@JsonKey() final  bool unMember;
 final  Set<Membership> _memberships;
@override@JsonKey() Set<Membership> get memberships {
  if (_memberships is EqualUnmodifiableSetView) return _memberships;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_memberships);
}

@override@JsonKey() final  CountryLinks links;
@override final  String? shortDescription;
@override final  String? longDescription;
@override final  String? governmentType;

/// Create a copy of Country
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CountryCopyWith<_Country> get copyWith => __$CountryCopyWithImpl<_Country>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Country&&(identical(other.code, code) || other.code == code)&&(identical(other.alpha2, alpha2) || other.alpha2 == alpha2)&&(identical(other.name, name) || other.name == name)&&(identical(other.officialName, officialName) || other.officialName == officialName)&&const DeepCollectionEquality().equals(other.nativeNames, _nativeNames)&&const DeepCollectionEquality().equals(other.alternateNames, _alternateNames)&&(identical(other.flagEmoji, flagEmoji) || other.flagEmoji == flagEmoji)&&(identical(other.flagDescription, flagDescription) || other.flagDescription == flagDescription)&&(identical(other.flagPalette, flagPalette) || other.flagPalette == flagPalette)&&(identical(other.region, region) || other.region == region)&&(identical(other.subregion, subregion) || other.subregion == subregion)&&const DeepCollectionEquality().equals(other.continents, _continents)&&const DeepCollectionEquality().equals(other.capitals, _capitals)&&(identical(other.population, population) || other.population == population)&&(identical(other.areaKm2, areaKm2) || other.areaKm2 == areaKm2)&&(identical(other.center, center) || other.center == center)&&const DeepCollectionEquality().equals(other.borders, _borders)&&const DeepCollectionEquality().equals(other.languages, _languages)&&const DeepCollectionEquality().equals(other.currencies, _currencies)&&const DeepCollectionEquality().equals(other.callingCodes, _callingCodes)&&const DeepCollectionEquality().equals(other.tlds, _tlds)&&const DeepCollectionEquality().equals(other.timezones, _timezones)&&(identical(other.demonym, demonym) || other.demonym == demonym)&&(identical(other.drivingSide, drivingSide) || other.drivingSide == drivingSide)&&(identical(other.startOfWeek, startOfWeek) || other.startOfWeek == startOfWeek)&&(identical(other.landlocked, landlocked) || other.landlocked == landlocked)&&(identical(other.sovereign, sovereign) || other.sovereign == sovereign)&&(identical(other.unMember, unMember) || other.unMember == unMember)&&const DeepCollectionEquality().equals(other.memberships, _memberships)&&(identical(other.links, links) || other.links == links)&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&(identical(other.longDescription, longDescription) || other.longDescription == longDescription)&&(identical(other.governmentType, governmentType) || other.governmentType == governmentType));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,code,alpha2,name,officialName,const DeepCollectionEquality().hash(_nativeNames),const DeepCollectionEquality().hash(_alternateNames),flagEmoji,flagDescription,flagPalette,region,subregion,const DeepCollectionEquality().hash(_continents),const DeepCollectionEquality().hash(_capitals),population,areaKm2,center,const DeepCollectionEquality().hash(_borders),const DeepCollectionEquality().hash(_languages),const DeepCollectionEquality().hash(_currencies),const DeepCollectionEquality().hash(_callingCodes),const DeepCollectionEquality().hash(_tlds),const DeepCollectionEquality().hash(_timezones),demonym,drivingSide,startOfWeek,landlocked,sovereign,unMember,const DeepCollectionEquality().hash(_memberships),links,shortDescription,longDescription,governmentType]);
}

@override
String toString() {
    return 'Country(code: $code, alpha2: $alpha2, name: $name, officialName: $officialName, nativeNames: $nativeNames, alternateNames: $alternateNames, flagEmoji: $flagEmoji, flagDescription: $flagDescription, flagPalette: $flagPalette, region: $region, subregion: $subregion, continents: $continents, capitals: $capitals, population: $population, areaKm2: $areaKm2, center: $center, borders: $borders, languages: $languages, currencies: $currencies, callingCodes: $callingCodes, tlds: $tlds, timezones: $timezones, demonym: $demonym, drivingSide: $drivingSide, startOfWeek: $startOfWeek, landlocked: $landlocked, sovereign: $sovereign, unMember: $unMember, memberships: $memberships, links: $links, shortDescription: $shortDescription, longDescription: $longDescription, governmentType: $governmentType)';
}


}

/// @nodoc
abstract mixin class _$CountryCopyWith<$Res> implements $CountryCopyWith<$Res> {
  factory _$CountryCopyWith(_Country value, $Res Function(_Country) _then) = __$CountryCopyWithImpl;
@override @useResult
$Res call({
 String code, String alpha2, String name, String officialName, List<String> nativeNames, List<String> alternateNames, String flagEmoji, String flagDescription, FlagPalette? flagPalette, String region, String subregion, List<String> continents, List<Capital> capitals, int population, double areaKm2, GeoPoint? center, List<String> borders, List<Language> languages, List<Currency> currencies, List<String> callingCodes, List<String> tlds, List<String> timezones, String? demonym, String drivingSide, String startOfWeek, bool landlocked, bool sovereign, bool unMember, Set<Membership> memberships, CountryLinks links, String? shortDescription, String? longDescription, String? governmentType
});


@override $FlagPaletteCopyWith<$Res>? get flagPalette;@override $GeoPointCopyWith<$Res>? get center;@override $CountryLinksCopyWith<$Res> get links;

}
/// @nodoc
class __$CountryCopyWithImpl<$Res>
    implements _$CountryCopyWith<$Res> {
  __$CountryCopyWithImpl(this._self, this._then);

  final _Country _self;
  final $Res Function(_Country) _then;

/// Create a copy of Country
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? alpha2 = null,Object? name = null,Object? officialName = null,Object? nativeNames = null,Object? alternateNames = null,Object? flagEmoji = null,Object? flagDescription = null,Object? flagPalette = freezed,Object? region = null,Object? subregion = null,Object? continents = null,Object? capitals = null,Object? population = null,Object? areaKm2 = null,Object? center = freezed,Object? borders = null,Object? languages = null,Object? currencies = null,Object? callingCodes = null,Object? tlds = null,Object? timezones = null,Object? demonym = freezed,Object? drivingSide = null,Object? startOfWeek = null,Object? landlocked = null,Object? sovereign = null,Object? unMember = null,Object? memberships = null,Object? links = null,Object? shortDescription = freezed,Object? longDescription = freezed,Object? governmentType = freezed,}) {
  return _then(_Country(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,alpha2: null == alpha2 ? _self.alpha2 : alpha2 // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,officialName: null == officialName ? _self.officialName : officialName // ignore: cast_nullable_to_non_nullable
as String,nativeNames: null == nativeNames ? _self._nativeNames : nativeNames // ignore: cast_nullable_to_non_nullable
as List<String>,alternateNames: null == alternateNames ? _self._alternateNames : alternateNames // ignore: cast_nullable_to_non_nullable
as List<String>,flagEmoji: null == flagEmoji ? _self.flagEmoji : flagEmoji // ignore: cast_nullable_to_non_nullable
as String,flagDescription: null == flagDescription ? _self.flagDescription : flagDescription // ignore: cast_nullable_to_non_nullable
as String,flagPalette: freezed == flagPalette ? _self.flagPalette : flagPalette // ignore: cast_nullable_to_non_nullable
as FlagPalette?,region: null == region ? _self.region : region // ignore: cast_nullable_to_non_nullable
as String,subregion: null == subregion ? _self.subregion : subregion // ignore: cast_nullable_to_non_nullable
as String,continents: null == continents ? _self._continents : continents // ignore: cast_nullable_to_non_nullable
as List<String>,capitals: null == capitals ? _self._capitals : capitals // ignore: cast_nullable_to_non_nullable
as List<Capital>,population: null == population ? _self.population : population // ignore: cast_nullable_to_non_nullable
as int,areaKm2: null == areaKm2 ? _self.areaKm2 : areaKm2 // ignore: cast_nullable_to_non_nullable
as double,center: freezed == center ? _self.center : center // ignore: cast_nullable_to_non_nullable
as GeoPoint?,borders: null == borders ? _self._borders : borders // ignore: cast_nullable_to_non_nullable
as List<String>,languages: null == languages ? _self._languages : languages // ignore: cast_nullable_to_non_nullable
as List<Language>,currencies: null == currencies ? _self._currencies : currencies // ignore: cast_nullable_to_non_nullable
as List<Currency>,callingCodes: null == callingCodes ? _self._callingCodes : callingCodes // ignore: cast_nullable_to_non_nullable
as List<String>,tlds: null == tlds ? _self._tlds : tlds // ignore: cast_nullable_to_non_nullable
as List<String>,timezones: null == timezones ? _self._timezones : timezones // ignore: cast_nullable_to_non_nullable
as List<String>,demonym: freezed == demonym ? _self.demonym : demonym // ignore: cast_nullable_to_non_nullable
as String?,drivingSide: null == drivingSide ? _self.drivingSide : drivingSide // ignore: cast_nullable_to_non_nullable
as String,startOfWeek: null == startOfWeek ? _self.startOfWeek : startOfWeek // ignore: cast_nullable_to_non_nullable
as String,landlocked: null == landlocked ? _self.landlocked : landlocked // ignore: cast_nullable_to_non_nullable
as bool,sovereign: null == sovereign ? _self.sovereign : sovereign // ignore: cast_nullable_to_non_nullable
as bool,unMember: null == unMember ? _self.unMember : unMember // ignore: cast_nullable_to_non_nullable
as bool,memberships: null == memberships ? _self._memberships : memberships // ignore: cast_nullable_to_non_nullable
as Set<Membership>,links: null == links ? _self.links : links // ignore: cast_nullable_to_non_nullable
as CountryLinks,shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,longDescription: freezed == longDescription ? _self.longDescription : longDescription // ignore: cast_nullable_to_non_nullable
as String?,governmentType: freezed == governmentType ? _self.governmentType : governmentType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of Country
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FlagPaletteCopyWith<$Res>? get flagPalette {
    if (_self.flagPalette == null) {
    return null;
  }

  return $FlagPaletteCopyWith<$Res>(_self.flagPalette!, (value) {
    return _then(_self.copyWith(flagPalette: value));
  });
}/// Create a copy of Country
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GeoPointCopyWith<$Res>? get center {
    if (_self.center == null) {
    return null;
  }

  return $GeoPointCopyWith<$Res>(_self.center!, (value) {
    return _then(_self.copyWith(center: value));
  });
}/// Create a copy of Country
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CountryLinksCopyWith<$Res> get links {
  
  return $CountryLinksCopyWith<$Res>(_self.links, (value) {
    return _then(_self.copyWith(links: value));
  });
}
}

/// @nodoc
mixin _$GeoPoint {

 double get lat; double get lng;
/// Create a copy of GeoPoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GeoPointCopyWith<GeoPoint> get copyWith => _$GeoPointCopyWithImpl<GeoPoint>(this as GeoPoint, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GeoPoint;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GeoPoint&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lng, _this.lng) || other.lng == _this.lng));
}


@override
int get hashCode {
  final _this = this as GeoPoint;
  return Object.hash(runtimeType,_this.lat,_this.lng);
}

@override
String toString() {
  final _this = this as GeoPoint;
  return 'GeoPoint(lat: ${_this.lat}, lng: ${_this.lng})';
}


}

/// @nodoc
abstract mixin class $GeoPointCopyWith<$Res>  {
  factory $GeoPointCopyWith(GeoPoint value, $Res Function(GeoPoint) _then) = _$GeoPointCopyWithImpl;
@useResult
$Res call({
 double lat, double lng
});




}
/// @nodoc
class _$GeoPointCopyWithImpl<$Res>
    implements $GeoPointCopyWith<$Res> {
  _$GeoPointCopyWithImpl(this._self, this._then);

  final GeoPoint _self;
  final $Res Function(GeoPoint) _then;

/// Create a copy of GeoPoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lat = null,Object? lng = null,}) {
  return _then(GeoPoint(
lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [GeoPoint].
extension GeoPointPatterns on GeoPoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GeoPoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GeoPoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GeoPoint value)  $default,){
final _that = this;
switch (_that) {
case _GeoPoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GeoPoint value)?  $default,){
final _that = this;
switch (_that) {
case _GeoPoint() when $default != null:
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
case _GeoPoint() when $default != null:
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
case _GeoPoint():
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
case _GeoPoint() when $default != null:
return $default(_that.lat,_that.lng);case _:
  return null;

}
}

}

/// @nodoc


class _GeoPoint implements GeoPoint {
  const _GeoPoint({required this.lat, required this.lng});
  

@override final  double lat;
@override final  double lng;

/// Create a copy of GeoPoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GeoPointCopyWith<_GeoPoint> get copyWith => __$GeoPointCopyWithImpl<_GeoPoint>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GeoPoint&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng));
}


@override
int get hashCode {
    return Object.hash(runtimeType,lat,lng);
}

@override
String toString() {
    return 'GeoPoint(lat: $lat, lng: $lng)';
}


}

/// @nodoc
abstract mixin class _$GeoPointCopyWith<$Res> implements $GeoPointCopyWith<$Res> {
  factory _$GeoPointCopyWith(_GeoPoint value, $Res Function(_GeoPoint) _then) = __$GeoPointCopyWithImpl;
@override @useResult
$Res call({
 double lat, double lng
});




}
/// @nodoc
class __$GeoPointCopyWithImpl<$Res>
    implements _$GeoPointCopyWith<$Res> {
  __$GeoPointCopyWithImpl(this._self, this._then);

  final _GeoPoint _self;
  final $Res Function(_GeoPoint) _then;

/// Create a copy of GeoPoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lat = null,Object? lng = null,}) {
  return _then(_GeoPoint(
lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$Capital {

 String get name; GeoPoint? get location;
/// Create a copy of Capital
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CapitalCopyWith<Capital> get copyWith => _$CapitalCopyWithImpl<Capital>(this as Capital, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Capital;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Capital&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.location, _this.location) || other.location == _this.location));
}


@override
int get hashCode {
  final _this = this as Capital;
  return Object.hash(runtimeType,_this.name,_this.location);
}

@override
String toString() {
  final _this = this as Capital;
  return 'Capital(name: ${_this.name}, location: ${_this.location})';
}


}

/// @nodoc
abstract mixin class $CapitalCopyWith<$Res>  {
  factory $CapitalCopyWith(Capital value, $Res Function(Capital) _then) = _$CapitalCopyWithImpl;
@useResult
$Res call({
 String name, GeoPoint? location
});


$GeoPointCopyWith<$Res>? get location;

}
/// @nodoc
class _$CapitalCopyWithImpl<$Res>
    implements $CapitalCopyWith<$Res> {
  _$CapitalCopyWithImpl(this._self, this._then);

  final Capital _self;
  final $Res Function(Capital) _then;

/// Create a copy of Capital
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? location = freezed,}) {
  return _then(Capital(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as GeoPoint?,
  ));
}
/// Create a copy of Capital
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GeoPointCopyWith<$Res>? get location {
    if (_self.location == null) {
    return null;
  }

  return $GeoPointCopyWith<$Res>(_self.location!, (value) {
    return _then(_self.copyWith(location: value));
  });
}
}


/// Adds pattern-matching-related methods to [Capital].
extension CapitalPatterns on Capital {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Capital value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Capital() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Capital value)  $default,){
final _that = this;
switch (_that) {
case _Capital():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Capital value)?  $default,){
final _that = this;
switch (_that) {
case _Capital() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  GeoPoint? location)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Capital() when $default != null:
return $default(_that.name,_that.location);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  GeoPoint? location)  $default,) {final _that = this;
switch (_that) {
case _Capital():
return $default(_that.name,_that.location);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  GeoPoint? location)?  $default,) {final _that = this;
switch (_that) {
case _Capital() when $default != null:
return $default(_that.name,_that.location);case _:
  return null;

}
}

}

/// @nodoc


class _Capital implements Capital {
  const _Capital({required this.name, this.location});
  

@override final  String name;
@override final  GeoPoint? location;

/// Create a copy of Capital
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CapitalCopyWith<_Capital> get copyWith => __$CapitalCopyWithImpl<_Capital>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Capital&&(identical(other.name, name) || other.name == name)&&(identical(other.location, location) || other.location == location));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,location);
}

@override
String toString() {
    return 'Capital(name: $name, location: $location)';
}


}

/// @nodoc
abstract mixin class _$CapitalCopyWith<$Res> implements $CapitalCopyWith<$Res> {
  factory _$CapitalCopyWith(_Capital value, $Res Function(_Capital) _then) = __$CapitalCopyWithImpl;
@override @useResult
$Res call({
 String name, GeoPoint? location
});


@override $GeoPointCopyWith<$Res>? get location;

}
/// @nodoc
class __$CapitalCopyWithImpl<$Res>
    implements _$CapitalCopyWith<$Res> {
  __$CapitalCopyWithImpl(this._self, this._then);

  final _Capital _self;
  final $Res Function(_Capital) _then;

/// Create a copy of Capital
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? location = freezed,}) {
  return _then(_Capital(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as GeoPoint?,
  ));
}

/// Create a copy of Capital
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GeoPointCopyWith<$Res>? get location {
    if (_self.location == null) {
    return null;
  }

  return $GeoPointCopyWith<$Res>(_self.location!, (value) {
    return _then(_self.copyWith(location: value));
  });
}
}

/// @nodoc
mixin _$Language {

 String get name; String get code;
/// Create a copy of Language
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LanguageCopyWith<Language> get copyWith => _$LanguageCopyWithImpl<Language>(this as Language, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Language;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Language&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.code, _this.code) || other.code == _this.code));
}


@override
int get hashCode {
  final _this = this as Language;
  return Object.hash(runtimeType,_this.name,_this.code);
}

@override
String toString() {
  final _this = this as Language;
  return 'Language(name: ${_this.name}, code: ${_this.code})';
}


}

/// @nodoc
abstract mixin class $LanguageCopyWith<$Res>  {
  factory $LanguageCopyWith(Language value, $Res Function(Language) _then) = _$LanguageCopyWithImpl;
@useResult
$Res call({
 String name, String code
});




}
/// @nodoc
class _$LanguageCopyWithImpl<$Res>
    implements $LanguageCopyWith<$Res> {
  _$LanguageCopyWithImpl(this._self, this._then);

  final Language _self;
  final $Res Function(Language) _then;

/// Create a copy of Language
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? code = null,}) {
  return _then(Language(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Language].
extension LanguagePatterns on Language {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Language value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Language() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Language value)  $default,){
final _that = this;
switch (_that) {
case _Language():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Language value)?  $default,){
final _that = this;
switch (_that) {
case _Language() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String code)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Language() when $default != null:
return $default(_that.name,_that.code);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String code)  $default,) {final _that = this;
switch (_that) {
case _Language():
return $default(_that.name,_that.code);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String code)?  $default,) {final _that = this;
switch (_that) {
case _Language() when $default != null:
return $default(_that.name,_that.code);case _:
  return null;

}
}

}

/// @nodoc


class _Language implements Language {
  const _Language({required this.name, this.code = ''});
  

@override final  String name;
@override@JsonKey() final  String code;

/// Create a copy of Language
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LanguageCopyWith<_Language> get copyWith => __$LanguageCopyWithImpl<_Language>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Language&&(identical(other.name, name) || other.name == name)&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,code);
}

@override
String toString() {
    return 'Language(name: $name, code: $code)';
}


}

/// @nodoc
abstract mixin class _$LanguageCopyWith<$Res> implements $LanguageCopyWith<$Res> {
  factory _$LanguageCopyWith(_Language value, $Res Function(_Language) _then) = __$LanguageCopyWithImpl;
@override @useResult
$Res call({
 String name, String code
});




}
/// @nodoc
class __$LanguageCopyWithImpl<$Res>
    implements _$LanguageCopyWith<$Res> {
  __$LanguageCopyWithImpl(this._self, this._then);

  final _Language _self;
  final $Res Function(_Language) _then;

/// Create a copy of Language
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? code = null,}) {
  return _then(_Language(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$Currency {

 String get code; String get name; String get symbol;
/// Create a copy of Currency
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CurrencyCopyWith<Currency> get copyWith => _$CurrencyCopyWithImpl<Currency>(this as Currency, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Currency;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Currency&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.symbol, _this.symbol) || other.symbol == _this.symbol));
}


@override
int get hashCode {
  final _this = this as Currency;
  return Object.hash(runtimeType,_this.code,_this.name,_this.symbol);
}

@override
String toString() {
  final _this = this as Currency;
  return 'Currency(code: ${_this.code}, name: ${_this.name}, symbol: ${_this.symbol})';
}


}

/// @nodoc
abstract mixin class $CurrencyCopyWith<$Res>  {
  factory $CurrencyCopyWith(Currency value, $Res Function(Currency) _then) = _$CurrencyCopyWithImpl;
@useResult
$Res call({
 String code, String name, String symbol
});




}
/// @nodoc
class _$CurrencyCopyWithImpl<$Res>
    implements $CurrencyCopyWith<$Res> {
  _$CurrencyCopyWithImpl(this._self, this._then);

  final Currency _self;
  final $Res Function(Currency) _then;

/// Create a copy of Currency
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? name = null,Object? symbol = null,}) {
  return _then(Currency(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Currency].
extension CurrencyPatterns on Currency {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Currency value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Currency() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Currency value)  $default,){
final _that = this;
switch (_that) {
case _Currency():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Currency value)?  $default,){
final _that = this;
switch (_that) {
case _Currency() when $default != null:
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
case _Currency() when $default != null:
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
case _Currency():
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
case _Currency() when $default != null:
return $default(_that.code,_that.name,_that.symbol);case _:
  return null;

}
}

}

/// @nodoc


class _Currency implements Currency {
  const _Currency({required this.code, required this.name, this.symbol = ''});
  

@override final  String code;
@override final  String name;
@override@JsonKey() final  String symbol;

/// Create a copy of Currency
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CurrencyCopyWith<_Currency> get copyWith => __$CurrencyCopyWithImpl<_Currency>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Currency&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.symbol, symbol) || other.symbol == symbol));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code,name,symbol);
}

@override
String toString() {
    return 'Currency(code: $code, name: $name, symbol: $symbol)';
}


}

/// @nodoc
abstract mixin class _$CurrencyCopyWith<$Res> implements $CurrencyCopyWith<$Res> {
  factory _$CurrencyCopyWith(_Currency value, $Res Function(_Currency) _then) = __$CurrencyCopyWithImpl;
@override @useResult
$Res call({
 String code, String name, String symbol
});




}
/// @nodoc
class __$CurrencyCopyWithImpl<$Res>
    implements _$CurrencyCopyWith<$Res> {
  __$CurrencyCopyWithImpl(this._self, this._then);

  final _Currency _self;
  final $Res Function(_Currency) _then;

/// Create a copy of Currency
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? name = null,Object? symbol = null,}) {
  return _then(_Currency(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$CountryLinks {

 String? get googleMaps; String? get openStreetMaps; String? get wikipedia; String? get official;
/// Create a copy of CountryLinks
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CountryLinksCopyWith<CountryLinks> get copyWith => _$CountryLinksCopyWithImpl<CountryLinks>(this as CountryLinks, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CountryLinks;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CountryLinks&&(identical(other.googleMaps, _this.googleMaps) || other.googleMaps == _this.googleMaps)&&(identical(other.openStreetMaps, _this.openStreetMaps) || other.openStreetMaps == _this.openStreetMaps)&&(identical(other.wikipedia, _this.wikipedia) || other.wikipedia == _this.wikipedia)&&(identical(other.official, _this.official) || other.official == _this.official));
}


@override
int get hashCode {
  final _this = this as CountryLinks;
  return Object.hash(runtimeType,_this.googleMaps,_this.openStreetMaps,_this.wikipedia,_this.official);
}

@override
String toString() {
  final _this = this as CountryLinks;
  return 'CountryLinks(googleMaps: ${_this.googleMaps}, openStreetMaps: ${_this.openStreetMaps}, wikipedia: ${_this.wikipedia}, official: ${_this.official})';
}


}

/// @nodoc
abstract mixin class $CountryLinksCopyWith<$Res>  {
  factory $CountryLinksCopyWith(CountryLinks value, $Res Function(CountryLinks) _then) = _$CountryLinksCopyWithImpl;
@useResult
$Res call({
 String? googleMaps, String? openStreetMaps, String? wikipedia, String? official
});




}
/// @nodoc
class _$CountryLinksCopyWithImpl<$Res>
    implements $CountryLinksCopyWith<$Res> {
  _$CountryLinksCopyWithImpl(this._self, this._then);

  final CountryLinks _self;
  final $Res Function(CountryLinks) _then;

/// Create a copy of CountryLinks
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? googleMaps = freezed,Object? openStreetMaps = freezed,Object? wikipedia = freezed,Object? official = freezed,}) {
  return _then(CountryLinks(
googleMaps: freezed == googleMaps ? _self.googleMaps : googleMaps // ignore: cast_nullable_to_non_nullable
as String?,openStreetMaps: freezed == openStreetMaps ? _self.openStreetMaps : openStreetMaps // ignore: cast_nullable_to_non_nullable
as String?,wikipedia: freezed == wikipedia ? _self.wikipedia : wikipedia // ignore: cast_nullable_to_non_nullable
as String?,official: freezed == official ? _self.official : official // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CountryLinks].
extension CountryLinksPatterns on CountryLinks {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CountryLinks value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CountryLinks() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CountryLinks value)  $default,){
final _that = this;
switch (_that) {
case _CountryLinks():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CountryLinks value)?  $default,){
final _that = this;
switch (_that) {
case _CountryLinks() when $default != null:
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
case _CountryLinks() when $default != null:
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
case _CountryLinks():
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
case _CountryLinks() when $default != null:
return $default(_that.googleMaps,_that.openStreetMaps,_that.wikipedia,_that.official);case _:
  return null;

}
}

}

/// @nodoc


class _CountryLinks implements CountryLinks {
  const _CountryLinks({this.googleMaps, this.openStreetMaps, this.wikipedia, this.official});
  

@override final  String? googleMaps;
@override final  String? openStreetMaps;
@override final  String? wikipedia;
@override final  String? official;

/// Create a copy of CountryLinks
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CountryLinksCopyWith<_CountryLinks> get copyWith => __$CountryLinksCopyWithImpl<_CountryLinks>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CountryLinks&&(identical(other.googleMaps, googleMaps) || other.googleMaps == googleMaps)&&(identical(other.openStreetMaps, openStreetMaps) || other.openStreetMaps == openStreetMaps)&&(identical(other.wikipedia, wikipedia) || other.wikipedia == wikipedia)&&(identical(other.official, official) || other.official == official));
}


@override
int get hashCode {
    return Object.hash(runtimeType,googleMaps,openStreetMaps,wikipedia,official);
}

@override
String toString() {
    return 'CountryLinks(googleMaps: $googleMaps, openStreetMaps: $openStreetMaps, wikipedia: $wikipedia, official: $official)';
}


}

/// @nodoc
abstract mixin class _$CountryLinksCopyWith<$Res> implements $CountryLinksCopyWith<$Res> {
  factory _$CountryLinksCopyWith(_CountryLinks value, $Res Function(_CountryLinks) _then) = __$CountryLinksCopyWithImpl;
@override @useResult
$Res call({
 String? googleMaps, String? openStreetMaps, String? wikipedia, String? official
});




}
/// @nodoc
class __$CountryLinksCopyWithImpl<$Res>
    implements _$CountryLinksCopyWith<$Res> {
  __$CountryLinksCopyWithImpl(this._self, this._then);

  final _CountryLinks _self;
  final $Res Function(_CountryLinks) _then;

/// Create a copy of CountryLinks
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? googleMaps = freezed,Object? openStreetMaps = freezed,Object? wikipedia = freezed,Object? official = freezed,}) {
  return _then(_CountryLinks(
googleMaps: freezed == googleMaps ? _self.googleMaps : googleMaps // ignore: cast_nullable_to_non_nullable
as String?,openStreetMaps: freezed == openStreetMaps ? _self.openStreetMaps : openStreetMaps // ignore: cast_nullable_to_non_nullable
as String?,wikipedia: freezed == wikipedia ? _self.wikipedia : wikipedia // ignore: cast_nullable_to_non_nullable
as String?,official: freezed == official ? _self.official : official // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$FlagPalette {

 int? get dominant; int? get prominent; List<int> get colors;
/// Create a copy of FlagPalette
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlagPaletteCopyWith<FlagPalette> get copyWith => _$FlagPaletteCopyWithImpl<FlagPalette>(this as FlagPalette, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as FlagPalette;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlagPalette&&(identical(other.dominant, _this.dominant) || other.dominant == _this.dominant)&&(identical(other.prominent, _this.prominent) || other.prominent == _this.prominent)&&const DeepCollectionEquality().equals(other.colors, _this.colors));
}


@override
int get hashCode {
  final _this = this as FlagPalette;
  return Object.hash(runtimeType,_this.dominant,_this.prominent,const DeepCollectionEquality().hash(_this.colors));
}

@override
String toString() {
  final _this = this as FlagPalette;
  return 'FlagPalette(dominant: ${_this.dominant}, prominent: ${_this.prominent}, colors: ${_this.colors})';
}


}

/// @nodoc
abstract mixin class $FlagPaletteCopyWith<$Res>  {
  factory $FlagPaletteCopyWith(FlagPalette value, $Res Function(FlagPalette) _then) = _$FlagPaletteCopyWithImpl;
@useResult
$Res call({
 int? dominant, int? prominent, List<int> colors
});




}
/// @nodoc
class _$FlagPaletteCopyWithImpl<$Res>
    implements $FlagPaletteCopyWith<$Res> {
  _$FlagPaletteCopyWithImpl(this._self, this._then);

  final FlagPalette _self;
  final $Res Function(FlagPalette) _then;

/// Create a copy of FlagPalette
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dominant = freezed,Object? prominent = freezed,Object? colors = null,}) {
  return _then(FlagPalette(
dominant: freezed == dominant ? _self.dominant : dominant // ignore: cast_nullable_to_non_nullable
as int?,prominent: freezed == prominent ? _self.prominent : prominent // ignore: cast_nullable_to_non_nullable
as int?,colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [FlagPalette].
extension FlagPalettePatterns on FlagPalette {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlagPalette value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlagPalette() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlagPalette value)  $default,){
final _that = this;
switch (_that) {
case _FlagPalette():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlagPalette value)?  $default,){
final _that = this;
switch (_that) {
case _FlagPalette() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? dominant,  int? prominent,  List<int> colors)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlagPalette() when $default != null:
return $default(_that.dominant,_that.prominent,_that.colors);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? dominant,  int? prominent,  List<int> colors)  $default,) {final _that = this;
switch (_that) {
case _FlagPalette():
return $default(_that.dominant,_that.prominent,_that.colors);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? dominant,  int? prominent,  List<int> colors)?  $default,) {final _that = this;
switch (_that) {
case _FlagPalette() when $default != null:
return $default(_that.dominant,_that.prominent,_that.colors);case _:
  return null;

}
}

}

/// @nodoc


class _FlagPalette implements FlagPalette {
  const _FlagPalette({this.dominant, this.prominent,  List<int> colors = const <int>[]}): _colors = colors;
  

@override final  int? dominant;
@override final  int? prominent;
 final  List<int> _colors;
@override@JsonKey() List<int> get colors {
  if (_colors is EqualUnmodifiableListView) return _colors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_colors);
}


/// Create a copy of FlagPalette
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlagPaletteCopyWith<_FlagPalette> get copyWith => __$FlagPaletteCopyWithImpl<_FlagPalette>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlagPalette&&(identical(other.dominant, dominant) || other.dominant == dominant)&&(identical(other.prominent, prominent) || other.prominent == prominent)&&const DeepCollectionEquality().equals(other.colors, _colors));
}


@override
int get hashCode {
    return Object.hash(runtimeType,dominant,prominent,const DeepCollectionEquality().hash(_colors));
}

@override
String toString() {
    return 'FlagPalette(dominant: $dominant, prominent: $prominent, colors: $colors)';
}


}

/// @nodoc
abstract mixin class _$FlagPaletteCopyWith<$Res> implements $FlagPaletteCopyWith<$Res> {
  factory _$FlagPaletteCopyWith(_FlagPalette value, $Res Function(_FlagPalette) _then) = __$FlagPaletteCopyWithImpl;
@override @useResult
$Res call({
 int? dominant, int? prominent, List<int> colors
});




}
/// @nodoc
class __$FlagPaletteCopyWithImpl<$Res>
    implements _$FlagPaletteCopyWith<$Res> {
  __$FlagPaletteCopyWithImpl(this._self, this._then);

  final _FlagPalette _self;
  final $Res Function(_FlagPalette) _then;

/// Create a copy of FlagPalette
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dominant = freezed,Object? prominent = freezed,Object? colors = null,}) {
  return _then(_FlagPalette(
dominant: freezed == dominant ? _self.dominant : dominant // ignore: cast_nullable_to_non_nullable
as int?,prominent: freezed == prominent ? _self.prominent : prominent // ignore: cast_nullable_to_non_nullable
as int?,colors: null == colors ? _self._colors : colors // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

// dart format on
