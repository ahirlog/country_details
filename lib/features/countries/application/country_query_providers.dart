import 'package:country_details/features/countries/application/countries_providers.dart';
import 'package:country_details/features/countries/domain/continent.dart';
import 'package:country_details/features/countries/domain/country.dart';
import 'package:country_details/features/countries/domain/country_query.dart';
import 'package:country_details/features/countries/domain/country_search.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'country_query_providers.g.dart';

/// Scope for a searchable list: a continent slug, or [allScope].
const allScope = 'all';

/// Search/sort/filter state for one list. Auto-disposed and keyed by scope,
/// so each screen starts clean and screens never leak state into each other.
@riverpod
class CountryQueryController extends _$CountryQueryController {
  @override
  CountryQuery build(String scope) => const CountryQuery();

  void setText(String text) => state = state.copyWith(text: text);

  void setSort(CountrySort sort) {
    // Re-selecting the active sort flips the direction; numeric sorts
    // default to "largest first".
    state = state.sort == sort
        ? state.copyWith(ascending: !state.ascending)
        : state.copyWith(sort: sort, ascending: sort == CountrySort.name);
  }

  void setAscending({required bool ascending}) =>
      state = state.copyWith(ascending: ascending);

  void toggleFilter(CountryFilter filter) {
    final next = {...state.filters};
    if (!next.remove(filter)) next.add(filter);
    state = state.copyWith(filters: next);
  }

  void clearFilters() => state = state.copyWith(filters: const {});

  void reset() => state = const CountryQuery();
}

@riverpod
Future<List<Country>> visibleCountries(Ref ref, String scope) async {
  final continent = Continent.fromSlug(scope);
  final base = continent == null
      ? await ref.watch(countriesProvider.future)
      : await ref.watch(continentCountriesProvider(continent).future);
  return applyQuery(base, ref.watch(countryQueryControllerProvider(scope)));
}
