// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'countries_repository.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CountriesSnapshot {

 List<Country> get countries; DataOrigin get origin; DateTime? get updatedAt;
/// Create a copy of CountriesSnapshot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CountriesSnapshotCopyWith<CountriesSnapshot> get copyWith => _$CountriesSnapshotCopyWithImpl<CountriesSnapshot>(this as CountriesSnapshot, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CountriesSnapshot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CountriesSnapshot&&const DeepCollectionEquality().equals(other.countries, _this.countries)&&(identical(other.origin, _this.origin) || other.origin == _this.origin)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as CountriesSnapshot;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.countries),_this.origin,_this.updatedAt);
}

@override
String toString() {
  final _this = this as CountriesSnapshot;
  return 'CountriesSnapshot(countries: ${_this.countries}, origin: ${_this.origin}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $CountriesSnapshotCopyWith<$Res>  {
  factory $CountriesSnapshotCopyWith(CountriesSnapshot value, $Res Function(CountriesSnapshot) _then) = _$CountriesSnapshotCopyWithImpl;
@useResult
$Res call({
 List<Country> countries, DataOrigin origin, DateTime? updatedAt
});




}
/// @nodoc
class _$CountriesSnapshotCopyWithImpl<$Res>
    implements $CountriesSnapshotCopyWith<$Res> {
  _$CountriesSnapshotCopyWithImpl(this._self, this._then);

  final CountriesSnapshot _self;
  final $Res Function(CountriesSnapshot) _then;

/// Create a copy of CountriesSnapshot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? countries = null,Object? origin = null,Object? updatedAt = freezed,}) {
  return _then(CountriesSnapshot(
countries: null == countries ? _self.countries : countries // ignore: cast_nullable_to_non_nullable
as List<Country>,origin: null == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as DataOrigin,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [CountriesSnapshot].
extension CountriesSnapshotPatterns on CountriesSnapshot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CountriesSnapshot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CountriesSnapshot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CountriesSnapshot value)  $default,){
final _that = this;
switch (_that) {
case _CountriesSnapshot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CountriesSnapshot value)?  $default,){
final _that = this;
switch (_that) {
case _CountriesSnapshot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Country> countries,  DataOrigin origin,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CountriesSnapshot() when $default != null:
return $default(_that.countries,_that.origin,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Country> countries,  DataOrigin origin,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _CountriesSnapshot():
return $default(_that.countries,_that.origin,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Country> countries,  DataOrigin origin,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _CountriesSnapshot() when $default != null:
return $default(_that.countries,_that.origin,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _CountriesSnapshot implements CountriesSnapshot {
  const _CountriesSnapshot({required  List<Country> countries, required this.origin, this.updatedAt}): _countries = countries;
  

 final  List<Country> _countries;
@override List<Country> get countries {
  if (_countries is EqualUnmodifiableListView) return _countries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_countries);
}

@override final  DataOrigin origin;
@override final  DateTime? updatedAt;

/// Create a copy of CountriesSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CountriesSnapshotCopyWith<_CountriesSnapshot> get copyWith => __$CountriesSnapshotCopyWithImpl<_CountriesSnapshot>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CountriesSnapshot&&const DeepCollectionEquality().equals(other.countries, _countries)&&(identical(other.origin, origin) || other.origin == origin)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_countries),origin,updatedAt);
}

@override
String toString() {
    return 'CountriesSnapshot(countries: $countries, origin: $origin, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$CountriesSnapshotCopyWith<$Res> implements $CountriesSnapshotCopyWith<$Res> {
  factory _$CountriesSnapshotCopyWith(_CountriesSnapshot value, $Res Function(_CountriesSnapshot) _then) = __$CountriesSnapshotCopyWithImpl;
@override @useResult
$Res call({
 List<Country> countries, DataOrigin origin, DateTime? updatedAt
});




}
/// @nodoc
class __$CountriesSnapshotCopyWithImpl<$Res>
    implements _$CountriesSnapshotCopyWith<$Res> {
  __$CountriesSnapshotCopyWithImpl(this._self, this._then);

  final _CountriesSnapshot _self;
  final $Res Function(_CountriesSnapshot) _then;

/// Create a copy of CountriesSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? countries = null,Object? origin = null,Object? updatedAt = freezed,}) {
  return _then(_CountriesSnapshot(
countries: null == countries ? _self._countries : countries // ignore: cast_nullable_to_non_nullable
as List<Country>,origin: null == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as DataOrigin,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
