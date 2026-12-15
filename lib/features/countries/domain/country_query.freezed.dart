// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'country_query.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CountryQuery {

 String get text; CountrySort get sort; bool get ascending; Set<CountryFilter> get filters;
/// Create a copy of CountryQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CountryQueryCopyWith<CountryQuery> get copyWith => _$CountryQueryCopyWithImpl<CountryQuery>(this as CountryQuery, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CountryQuery;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CountryQuery&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.sort, _this.sort) || other.sort == _this.sort)&&(identical(other.ascending, _this.ascending) || other.ascending == _this.ascending)&&const DeepCollectionEquality().equals(other.filters, _this.filters));
}


@override
int get hashCode {
  final _this = this as CountryQuery;
  return Object.hash(runtimeType,_this.text,_this.sort,_this.ascending,const DeepCollectionEquality().hash(_this.filters));
}

@override
String toString() {
  final _this = this as CountryQuery;
  return 'CountryQuery(text: ${_this.text}, sort: ${_this.sort}, ascending: ${_this.ascending}, filters: ${_this.filters})';
}


}

/// @nodoc
abstract mixin class $CountryQueryCopyWith<$Res>  {
  factory $CountryQueryCopyWith(CountryQuery value, $Res Function(CountryQuery) _then) = _$CountryQueryCopyWithImpl;
@useResult
$Res call({
 String text, CountrySort sort, bool ascending, Set<CountryFilter> filters
});




}
/// @nodoc
class _$CountryQueryCopyWithImpl<$Res>
    implements $CountryQueryCopyWith<$Res> {
  _$CountryQueryCopyWithImpl(this._self, this._then);

  final CountryQuery _self;
  final $Res Function(CountryQuery) _then;

/// Create a copy of CountryQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? sort = null,Object? ascending = null,Object? filters = null,}) {
  return _then(CountryQuery(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as CountrySort,ascending: null == ascending ? _self.ascending : ascending // ignore: cast_nullable_to_non_nullable
as bool,filters: null == filters ? _self.filters : filters // ignore: cast_nullable_to_non_nullable
as Set<CountryFilter>,
  ));
}

}


/// Adds pattern-matching-related methods to [CountryQuery].
extension CountryQueryPatterns on CountryQuery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CountryQuery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CountryQuery() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CountryQuery value)  $default,){
final _that = this;
switch (_that) {
case _CountryQuery():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CountryQuery value)?  $default,){
final _that = this;
switch (_that) {
case _CountryQuery() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String text,  CountrySort sort,  bool ascending,  Set<CountryFilter> filters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CountryQuery() when $default != null:
return $default(_that.text,_that.sort,_that.ascending,_that.filters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String text,  CountrySort sort,  bool ascending,  Set<CountryFilter> filters)  $default,) {final _that = this;
switch (_that) {
case _CountryQuery():
return $default(_that.text,_that.sort,_that.ascending,_that.filters);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String text,  CountrySort sort,  bool ascending,  Set<CountryFilter> filters)?  $default,) {final _that = this;
switch (_that) {
case _CountryQuery() when $default != null:
return $default(_that.text,_that.sort,_that.ascending,_that.filters);case _:
  return null;

}
}

}

/// @nodoc


class _CountryQuery extends CountryQuery {
  const _CountryQuery({this.text = '', this.sort = CountrySort.name, this.ascending = true,  Set<CountryFilter> filters = const <CountryFilter>{}}): _filters = filters,super._();
  

@override@JsonKey() final  String text;
@override@JsonKey() final  CountrySort sort;
@override@JsonKey() final  bool ascending;
 final  Set<CountryFilter> _filters;
@override@JsonKey() Set<CountryFilter> get filters {
  if (_filters is EqualUnmodifiableSetView) return _filters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_filters);
}


/// Create a copy of CountryQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CountryQueryCopyWith<_CountryQuery> get copyWith => __$CountryQueryCopyWithImpl<_CountryQuery>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CountryQuery&&(identical(other.text, text) || other.text == text)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.ascending, ascending) || other.ascending == ascending)&&const DeepCollectionEquality().equals(other.filters, _filters));
}


@override
int get hashCode {
    return Object.hash(runtimeType,text,sort,ascending,const DeepCollectionEquality().hash(_filters));
}

@override
String toString() {
    return 'CountryQuery(text: $text, sort: $sort, ascending: $ascending, filters: $filters)';
}


}

/// @nodoc
abstract mixin class _$CountryQueryCopyWith<$Res> implements $CountryQueryCopyWith<$Res> {
  factory _$CountryQueryCopyWith(_CountryQuery value, $Res Function(_CountryQuery) _then) = __$CountryQueryCopyWithImpl;
@override @useResult
$Res call({
 String text, CountrySort sort, bool ascending, Set<CountryFilter> filters
});




}
/// @nodoc
class __$CountryQueryCopyWithImpl<$Res>
    implements _$CountryQueryCopyWith<$Res> {
  __$CountryQueryCopyWithImpl(this._self, this._then);

  final _CountryQuery _self;
  final $Res Function(_CountryQuery) _then;

/// Create a copy of CountryQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,Object? sort = null,Object? ascending = null,Object? filters = null,}) {
  return _then(_CountryQuery(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as CountrySort,ascending: null == ascending ? _self.ascending : ascending // ignore: cast_nullable_to_non_nullable
as bool,filters: null == filters ? _self._filters : filters // ignore: cast_nullable_to_non_nullable
as Set<CountryFilter>,
  ));
}


}

// dart format on
