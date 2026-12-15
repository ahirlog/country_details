import 'package:country_details/core/utils/text_normalize.dart';
import 'package:country_details/features/countries/domain/country_query.dart';
import 'package:country_details/features/countries/domain/country_search.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fixtures.dart';

void main() {
  List<String> names(CountryQuery q) =>
      applyQuery(testCountries, q).map((c) => c.name).toList();

  test('normalizeForSearch strips accents and punctuation', () {
    expect(normalizeForSearch("Côte d'Ivoire"), 'cote d ivoire');
    expect(normalizeForSearch('  São   Tomé '), 'sao tome');
  });

  test('default query sorts by name', () {
    expect(names(const CountryQuery()), [
      'Austria',
      "Côte d'Ivoire",
      'France',
      'Germany',
      'Japan',
    ]);
  });

  test('search ignores accents', () {
    expect(names(const CountryQuery(text: 'cote')), ["Côte d'Ivoire"]);
  });

  test('search matches capitals, official names and codes', () {
    expect(names(const CountryQuery(text: 'berlin')), ['Germany']);
    expect(names(const CountryQuery(text: 'federal republic')), ['Germany']);
    expect(names(const CountryQuery(text: 'jpn')), ['Japan']);
  });

  test('name prefix matches rank above other matches', () {
    // "fra" is a prefix of France and appears inside nothing else.
    expect(names(const CountryQuery(text: 'fra')).first, 'France');
  });

  test('numeric sorts respect direction', () {
    expect(
      names(const CountryQuery(sort: CountrySort.population, ascending: false))
          .first,
      'Japan',
    );
    expect(
      names(const CountryQuery(sort: CountrySort.area)).first,
      'Austria',
    );
  });

  test('filters combine with AND', () {
    expect(
      names(const CountryQuery(filters: {CountryFilter.landlocked})),
      ['Austria'],
    );
    expect(
      names(const CountryQuery(filters: {CountryFilter.eu, CountryFilter.g20})),
      ['France', 'Germany'],
    );
    expect(
      names(const CountryQuery(filters: {CountryFilter.island})),
      ["Côte d'Ivoire", 'Japan'],
    );
  });

  test('layoutSignature ignores text but not sort or filters', () {
    const a = CountryQuery(text: 'a');
    const b = CountryQuery(text: 'b');
    expect(a.layoutSignature, b.layoutSignature);
    expect(
      a.layoutSignature,
      isNot(const CountryQuery(sort: CountrySort.area).layoutSignature),
    );
  });
}
