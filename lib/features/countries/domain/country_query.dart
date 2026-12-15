import 'package:country_details/features/countries/domain/country.dart';
import 'package:country_details/features/countries/domain/membership.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'country_query.freezed.dart';

enum CountrySort { name, population, area, density }

enum CountryFilter {
  landlocked,
  island,
  sovereign,
  unMember,
  eu,
  g20,
  nato,
  commonwealth;

  bool matches(Country c) => switch (this) {
    CountryFilter.landlocked => c.landlocked,
    CountryFilter.island => c.isIsland,
    CountryFilter.sovereign => c.sovereign,
    CountryFilter.unMember => c.unMember,
    CountryFilter.eu => c.memberships.contains(Membership.eu),
    CountryFilter.g20 => c.memberships.contains(Membership.g20),
    CountryFilter.nato => c.memberships.contains(Membership.nato),
    CountryFilter.commonwealth => c.memberships.contains(
      Membership.commonwealth,
    ),
  };
}

@freezed
abstract class CountryQuery with _$CountryQuery {
  const factory CountryQuery({
    @Default('') String text,
    @Default(CountrySort.name) CountrySort sort,
    @Default(true) bool ascending,
    @Default(<CountryFilter>{}) Set<CountryFilter> filters,
  }) = _CountryQuery;

  const CountryQuery._();

  /// Changes when the *shape* of the result changes (sort/filters), not on
  /// every keystroke. Used to replay list entrance animations.
  String get layoutSignature =>
      '${sort.name}-$ascending-${(filters.map((f) => f.name).toList()..sort()).join(',')}';

  bool get hasFilters => filters.isNotEmpty;
}
