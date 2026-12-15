import 'dart:convert';
import 'dart:io';

import 'package:country_details/features/countries/data/dto/country_dto.dart';
import 'package:country_details/features/countries/data/mappers/country_mapper.dart';
import 'package:country_details/features/countries/domain/membership.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late Map<String, dynamic> canadaJson;

  setUpAll(() {
    final body =
        jsonDecode(
              File('test/fixtures/country_v5_canada.json').readAsStringSync(),
            )
            as Map<String, dynamic>;
    final data = body['data'] as Map<String, dynamic>;
    canadaJson =
        (data['objects'] as List<dynamic>).first as Map<String, dynamic>;
  });

  group('CountryMapper with a real v5 record', () {
    test('maps identity, names and codes', () {
      final c = CountryMapper.toDomain(CountryDto.fromJson(canadaJson));
      expect(c.code, 'CAN');
      expect(c.alpha2, 'CA');
      expect(c.name, 'Canada');
      expect(c.region, 'Americas');
      expect(c.continents, ['North America']);
    });

    test('maps capital with coordinates', () {
      final c = CountryMapper.toDomain(CountryDto.fromJson(canadaJson));
      expect(c.primaryCapital, 'Ottawa');
      expect(c.capitals.first.location?.lat, closeTo(45.42, 0.01));
    });

    test('maps flag palette, languages, currencies and memberships', () {
      final c = CountryMapper.toDomain(CountryDto.fromJson(canadaJson));
      expect(c.flagPalette?.prominent, isNotNull);
      expect(
        c.languages.map((l) => l.name),
        containsAll(['English', 'French']),
      );
      expect(c.currencies.single.code, 'CAD');
      expect(c.callingCodes, ['+1']);
      expect(c.demonym, 'Canadian');
      expect(c.memberships, containsAll([Membership.g7, Membership.nato]));
      expect(c.memberships, isNot(contains(Membership.eu)));
      expect(c.drivingSide, 'right');
      expect(c.links.wikipedia, contains('wikipedia.org'));
      expect(c.shortDescription, isNotEmpty);
    });
  });

  group('CountryMapper with sparse data', () {
    test('survives missing optional fields', () {
      final dto = CountryDto.fromJson({
        'names': {'common': 'Nowhere'},
        'codes': {'alpha_2': 'nw', 'alpha_3': 'nwh'},
        'capitals': null,
        'demonyms': {
          'eng': {'f': null, 'm': null},
        },
      });
      final c = CountryMapper.toDomain(dto);
      expect(c.code, 'NWH');
      expect(c.officialName, 'Nowhere');
      expect(c.capitals, isEmpty);
      expect(c.demonym, isNull);
      expect(c.center, isNull);
      expect(c.flagPalette, isNull);
      expect(c.density, 0);
    });

    test('parses hex colours', () {
      expect(CountryMapper.parseHexColor('#ff0000'), 0xFFFF0000);
      expect(CountryMapper.parseHexColor('nope'), isNull);
      expect(CountryMapper.parseHexColor(null), isNull);
    });
  });
}
