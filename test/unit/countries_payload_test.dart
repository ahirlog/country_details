import 'dart:io';

import 'package:country_details/core/error/app_failure.dart';
import 'package:country_details/features/countries/data/sources/countries_payload.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('bundled seed parses into ~250 valid countries', () {
    final payload = parseCountriesPayload(
      File('assets/data/countries.v5.json').readAsStringSync(),
    );
    expect(payload.countries.length, greaterThanOrEqualTo(245));
    expect(payload.skipped, 0);
    expect(payload.schema, countriesSchemaVersion);
    final codes = payload.countries.map((c) => c.code).toSet();
    expect(codes, containsAll(['DEU', 'USA', 'IND', 'BRA', 'CIV']));
    expect(codes.length, payload.countries.length, reason: 'codes are unique');
  });

  test('every continent in the seed is populated', () {
    final payload = parseCountriesPayload(
      File('assets/data/countries.v5.json').readAsStringSync(),
    );
    final continents = payload.countries.expand((c) => c.continents).toSet();
    expect(
      continents,
      containsAll([
        'Africa',
        'Antarctica',
        'Asia',
        'Europe',
        'North America',
        'Oceania',
        'South America',
      ]),
    );
  });

  test('skips malformed records instead of failing', () {
    const raw =
        '{"meta":{"schema":1},"objects":['
        '{"names":{"common":"Ok"},"codes":{"alpha_2":"OK","alpha_3":"OKK"}},'
        '{"names":42}'
        ']}';
    final payload = parseCountriesPayload(raw);
    expect(payload.countries.single.name, 'Ok');
    expect(payload.skipped, 1);
  });

  test('throws ParseFailure on garbage', () {
    expect(
      () => parseCountriesPayload('not json'),
      throwsA(isA<ParseFailure>()),
    );
    expect(
      () => parseCountriesPayload('{"x":1}'),
      throwsA(isA<ParseFailure>()),
    );
    expect(
      () => parseCountriesPayload('{"objects":[]}'),
      throwsA(isA<ParseFailure>()),
    );
  });

  test('encode → parse round trip keeps meta', () {
    final at = DateTime.utc(2026, 1, 2, 3, 4);
    final raw = encodeCountriesPayload(
      [
        {
          'names': {'common': 'A'},
          'codes': {'alpha_2': 'AA', 'alpha_3': 'AAA'},
        },
      ],
      source: 'v5',
      generatedAt: at,
    );
    final payload = parseCountriesPayload(raw);
    expect(payload.generatedAt, at);
    expect(payload.schema, countriesSchemaVersion);
  });
}
