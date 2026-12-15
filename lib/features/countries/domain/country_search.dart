import 'package:country_details/core/utils/text_normalize.dart';
import 'package:country_details/features/countries/domain/country.dart';
import 'package:country_details/features/countries/domain/country_query.dart';

/// Applies search text, filters and sorting.
///
/// Matching ignores case and accents and looks at common/official/native
/// names, alternate spellings, capitals and ISO codes. With search text the
/// best matches come first: exact name, then name prefix, then other
/// matches; ties fall back to the selected sort.
List<Country> applyQuery(List<Country> countries, CountryQuery query) {
  final needle = normalizeForSearch(query.text);
  final filtered = <({Country country, int rank})>[];

  for (final country in countries) {
    if (!query.filters.every((f) => f.matches(country))) continue;
    final rank = needle.isEmpty ? 0 : _rank(country, needle);
    if (rank < 0) continue;
    filtered.add((country: country, rank: rank));
  }

  final direction = query.ascending ? 1 : -1;
  filtered.sort((a, b) {
    if (a.rank != b.rank) return a.rank.compareTo(b.rank);
    final bySort = direction * _compare(a.country, b.country, query.sort);
    return bySort != 0 ? bySort : a.country.name.compareTo(b.country.name);
  });
  return [for (final e in filtered) e.country];
}

int _compare(Country a, Country b, CountrySort sort) => switch (sort) {
  CountrySort.name => normalizeForSearch(
    a.name,
  ).compareTo(normalizeForSearch(b.name)),
  CountrySort.population => a.population.compareTo(b.population),
  CountrySort.area => a.areaKm2.compareTo(b.areaKm2),
  CountrySort.density => a.density.compareTo(b.density),
};

/// 0 = exact name, 1 = name prefix, 2 = word prefix, 3 = other match,
/// -1 = no match.
int _rank(Country c, String needle) {
  final name = normalizeForSearch(c.name);
  if (name == needle || c.code.toLowerCase() == needle) return 0;
  if (name.startsWith(needle)) return 1;
  if (name.split(' ').any((w) => w.startsWith(needle))) return 2;

  final haystack = [
    c.officialName,
    ...c.nativeNames,
    ...c.alternateNames,
    ...c.capitals.map((e) => e.name),
    c.alpha2,
    c.code,
  ].map(normalizeForSearch);
  return haystack.any((h) => h.contains(needle)) ? 3 : -1;
}
